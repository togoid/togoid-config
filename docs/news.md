Datasets last updated: 2026-12-20

# 2026-12-15
- New pairs have been added.
  - `assembly_insdc-pubmed`
  - `assembly_refseq-pubmed`

# 2026-11-04
- New pairs have been added.
  - `assembly_insdc-taxonomy`
  - `assembly_refseq-bioproject`
  - `assembly_refseq-biosample`
  - `assembly_refseq-insdc_master`
  - `assembly_refseq-taxonomy`

# 2026-09-25
The default behavior of the API's `convert` endpoint, has been changed.  
Previously, IDs such as `GO` and `MONDO`, which are normally used with prefixes such as `GO:` or `MONDO:`, were returned without prefixes in the API output.  
With the change, IDs in output now include these prefixes ([example](https://api.togoid.dbcls.jp/convert?route=ncbigene,go&ids=9&report=full)).  
To retain the previous behavior, specify `prefix=no` ([example](https://api.togoid.dbcls.jp/convert?route=ncbigene,go&ids=9&report=full&prefix=no)).

# 2026-09-15
- New pairs have been added.
  - `cellosaurus-cl`
  - `cellosaurus-uberon`
  - `mondo-cl`
  - `mondo-uberon`
  - `cl-uberon`
  - `uberon-cl`

# 2026-07-07
- New pairs have been added.
  - `uniprot-insdc_cds`

# 2026-06-30
- New pairs have been added.
  - `cellosaurus-clo`

# 2026-06-25
- New pairs have been added.
  - `cellosaurus-taxonomy`
  - `mondo-ncit_disease`

# 2026-02-13
- New pairs have been added.
  - `nando-ncbigene`
  - `nando-hp_phenotype`
  - `nando-nbdc_human_db`

# 2025-12-31
- A new pair `refseq_protein-taxonomy` has been added.  

# 2025-11-20
- New datasets `uniprot_isoform` and `uniparc` have been added.

# 2025-09-01
- A new pair `biosample-taxonomy` has been added.  

# 2025-07-23
- A new dataset [EFO disease](https://togoid.dbcls.jp/?route=efo_disease&ids=EFO%3A0009491%2CEFO%3A0009549%2CEFO%3A0001365%2CEFO%3A0002427%2CEFO%3A0005531%2CEFO%3A0005539%2CEFO%3A0005583%2CEFO%3A0007308%2CEFO%3A0008560%2CEFO%3A0000779) has been added.

# 2025-07-17
*New features released!*
- Various annotations associated with database records are now retrievable from the results table. Some annotations, such as transcript flags, are available for filtering the results. The available annotations can be found in the ANNOTATIONS section under the DATASETS tab and will be expanded in future.
- The destination URL format for converted IDs is now selectable.
- The process for converting gene symbols to NCBI Gene IDs in the LABEL2ID tab has been significantly improved in speed.
- Several minor improvements and bug fixes have also been implemented.

# 2025-06-10
- A new dataset [miRBase mature](https://togoid.dbcls.jp/?route=mirbase_mature&ids=MIMAT0000001%2CMIMAT0015091%2CMIMAT0000002%2CMIMAT0015092%2CMIMAT0000003%2CMIMAT0000004%2CMIMAT0000005%2CMIMAT0015093%2CMIMAT0000006%2CMIMAT0000007) has been added.

# 2025-04-14
- 6 datasets have been added.
  - [RNAcentral](https://togoid.dbcls.jp/?route=rnacentral&ids=URS00000004BF_6239%2CURS0000000A43_6239%2CURS0000001328_3702%2CURS000000B038_7227%2CURS00000121A3_3702%2CURS0000014B59_559292%2CURS00000561D6_10090%2CURS0000060CC3_10116%2CURS0000118C49_9606%2CURS0000001E80_9606), [LncBook](https://togoid.dbcls.jp/?route=lncbook_gene&ids=HSALNG0044971%2CHSALNG0063621%2CHSALNG0088821%2CHSALNG0028312%2CHSALNG0083434%2CHSALNG0115829%2CHSALNG0072678%2CHSALNG0031034%2CHSALNG0038414%2CHSALNG0011632), [Rfam](https://togoid.dbcls.jp/?route=rfam&ids=RF00001%2CRF01502%2CRF00017%2CRF00906%2CRF00013%2CRF00163%2CRF00005%2CRF01787%2CRF00100%2CRF04272), [FlyBase transcript](https://togoid.dbcls.jp/?route=flybase_transcript&ids=FBtr0304393%2CFBtr0479711%2CFBtr0309770%2CFBtr0475069%2CFBtr0085087%2CFBtr0346482%2CFBtr0332795%2CFBtr0309611%2CFBtr0309739%2CFBtr0308921), [FlyBase protein](https://togoid.dbcls.jp/?route=flybase_protein&ids=FBpp0071677%2CFBpp0071678%2CFBpp0099961%2CFBpp0309745%2CFBpp0082828%2CFBpp0082829%2CFBpp0289712%2CFBpp0297433%2CFBpp0082823%2CFBpp0082824), [ZFIN transcript](https://togoid.dbcls.jp/?route=zfin_transcript&ids=ZDB-TSCRIPT-090929-12612%2CZDB-TSCRIPT-121213-534%2CZDB-TSCRIPT-131113-1447%2CZDB-TSCRIPT-131113-2944%2CZDB-TSCRIPT-131113-3950%2CZDB-TSCRIPT-130528-437%2CZDB-TSCRIPT-141209-570%2CZDB-TSCRIPT-131113-1539%2CZDB-TSCRIPT-131113-984%2CZDB-TSCRIPT-131113-1525)

# 2025-01-13
- [Our new publication](https://link.springer.com/article/10.1186/s13326-024-00322-1) has been published.

# 2024-12-05
- The dataset `uniprot_reference_proteome` has been renamed to `uniprot_proteome`, because this dataset includes proteomes other than the reference proteomes. We apologize for any inconvenience caused.

# 2024-10-28
- The documentation has been updated. Please see the DOCUMENTS tab to learn about TogoID's features including recent developments.

# 2024-09-30
- A new pair `chebi-glytoucan` has been added.  
- For the `chembl_target-uniprot` pair, new relations "protein family has member of protein" and "protein complex includes protein" have been added.

# 2024-09-06
*New features released!*  
- You can now display labels for IDs by toggling the "Show labels" switch in the results table.  
- In the LABEL2ID tab, you can convert labels into IDs (e.g., gene symbols to NCBI Gene IDs or disease names to MONDO IDs).  
- TogoID now supports handling multiple semantic relations between the same dataset pair (e.g., try converting between GlyTouCan and UniProt).  

# 2024-08-11
- A new pair `uniprot-taxonomy` has been added.

# 2024-07-09
- A new dataset "PMC" has been added.

# 2024-06-25
- Some new pairs related with ClinVar have been added.

# 2024-06-13
- A new dataset "GlycoMotif" has been added.

# 2024-05-01
- New feature:  
  The URL parameters "ids" and "route" are now available to specify IDs to be converted and a route for a conversion path, respectively.

# 2024-02-19
- A new dataset GEO sample has been added.

# 2023-10-23
- 3 datasets have been added.
  - MGI allele, MGI phenotype, Mammalian Phenotype ontology
- The previous dataset name "MGI" has been renamed to "MGI Gene".
