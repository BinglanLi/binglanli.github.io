---
title: "PharmCAT — Clinical Software for Precision Prescribing"
date: 2026-04-10
description: "Open-source pharmacogenomics tool translating patient genotypes into drug-prescribing recommendations"
tags: ["pharmacogenomics", "clinical software", "precision medicine", "open source"]
image: "/images/projects/cover_PharmCAT_200K.png"
draft: false
---

## The Problem

Pharmacogenomics (PGx) has the potential to personalize drug prescribing based on a patient's genetic profile — but there was no scalable, standardized way to go from raw genetic data to actionable clinical recommendations. Clinicians had guidelines from [CPIC](https://cpicpgx.org/) and [DPWG](https://www.knmp.nl/dossiers/farmacogenetica), but translating a VCF file into prescribing advice required manual, error-prone work.

## What I Built

**[PharmCAT](https://pharmcat.clinpgx.org/)** (Pharmacogenomics Clinical Annotation Tool) is an open-source, end-to-end annotation pipeline that automates this process:

1. **VCF Preprocessor** — Cleans and standardizes input genetic data
2. **Named Allele Matcher** — Identifies pharmacogenomic haplotypes (star alleles)
3. **Phenotyper** — Predicts drug-response phenotypes from diplotypes
4. **Reporter** — Generates guideline-based drug-prescribing recommendations from CPIC, DPWG, and FDA-approved drug labels

### My Contributions

- **Data Preprocessor:** Built the Python-based preprocessor that reduced PharmCAT's runtime by **~95%**
- **Validation Tool:** Developed a validation framework that cut testing compute from **~3,000 hours to ~1 hour**
- **UK Biobank Pipeline:** Created a Nextflow pipeline automating 500K WGS UK Biobank analysis end-to-end, improving efficiency by **>80%**
- **Tutorial & Documentation:** Authored the official PharmCAT tutorial paper and designed YouTube tutorial materials
- **Population-Scale Analysis:** Applied PharmCAT to 200,044 UK Biobank participants across 17 pharmacogenes and 5 biogeographic groups

## Impact

PharmCAT is the **reference tool for pharmacogenomic annotation worldwide**. It is:

- Cited in **CPIC clinical pharmacogenomics guidelines**
- Used by researchers across institutions globally
- Managed at Stanford University & University of Pennsylvania (NHGRI U24HG013077)
- Licensed under Mozilla Public License 2.0 (open source)

The PGx allele frequency data from my UK Biobank analysis are published on [PharmGKB](https://www.pharmgkb.org/) and incorporated into CPIC guideline updates.

## Key Publications

- **Li B**, Sangkuhl K, Keat K, Whaley RM, Woon M, et al. "How to Run the Pharmacogenomics Clinical Annotation Tool (PharmCAT)." *Clinical Pharmacology & Therapeutics*, 113(5): 1036-1047, 2023. [DOI](https://doi.org/10.1002/cpt.2790)
- **Li B**, Sangkuhl K, Whaley R, Woon M, Keat K, et al. "Frequencies of pharmacogenomic alleles across biogeographic groups in a large-scale biobank." *American Journal of Human Genetics*, 2023. [DOI](https://doi.org/10.1016/j.ajhg.2023.09.012)

## Tech Stack

`Java` · `Python` · `Nextflow` · `WDL` · `Docker` · `VCF processing` · `HPC/Cloud` · `UK Biobank`

## Links

- [PharmCAT Website](https://pharmcat.clinpgx.org/)
- [GitHub Repository](https://github.com/PharmGKB/PharmCAT)
- [Tutorial Materials](https://github.com/PharmGKB/PharmCAT-tutorial)
