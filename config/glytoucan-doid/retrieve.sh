#!/usr/bin/bash
set -euo pipefail

# GlyTouCan IDとDOIDのペアを取得する。
# 構成としては、Genome AllianceとDisGeNetからのデータを取得するSPARQLクエリをそれぞれquery1.rq、query2.rqでエンドポイントに発行して、それを元にペアを生成する。
# 両者をUNIONで結ぶと180秒の時間制限によるタイムアウトが生じる。

ENDPOINT=https://ts.glycosmos.org/sparql
WORKDIR=glytoucan_doid
#LIMIT=1000000 # SPARQLエンドポイントにおける取得可能データ件数の最大値
CURL=/usr/bin/curl

for i in $(seq 1 3); do
  if [ ! -e query${i}.rq ]; then echo "必要なファイルが不足しています。:query${i}.rq" >&2; exit 1; fi
done

if [ ! -e $WORKDIR ]; then
  mkdir $WORKDIR
else
  rm -f ${WORKDIR}/*
fi

for i in $(seq 1 3); do
  $CURL -o ${WORKDIR}/query${i}.txt -sSH "Accept: text/tab-separated-values" --data-urlencode query@query${i}.rq $ENDPOINT
done

# エラー終了しているファイルを検索し、改めて検索、をエラーがなくなるまで行う(最大 MAX_RETRY 回)。
# ファイル冒頭に "?do" が書かれていない場合に、エラーと判断する。
MAX_RETRY=10
check_errors() {
  for f in "$@"; do
    head -1 "${WORKDIR}/${f}.txt" 2>/dev/null | grep -q '^?do' || echo "$f"
  done
}

ERROR_FILES=$(check_errors query1 query2 query3)
retry=0
while [ -n "$ERROR_FILES" ]; do
  if [ "$retry" -ge "$MAX_RETRY" ]; then
    echo "Retry limit exceeded: $ERROR_FILES" >&2
    exit 1
  fi
  retry=$((retry + 1))
  sleep 5
  for i in $ERROR_FILES; do
    $CURL -o ${WORKDIR}/${i}.txt -sSH "Accept: text/tab-separated-values" --data-urlencode query@${i}.rq $ENDPOINT
  done
  ERROR_FILES=$(check_errors $ERROR_FILES)
done

./gen_pairs.pl ${WORKDIR}/query*.txt | sort -u
