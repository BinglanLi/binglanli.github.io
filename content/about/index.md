---
title: "About Me"
description: "From life sciences to clinical AI — my journey building computational tools that make medicines work for everyone."
date: 2026-04-10
aliases: ["/about"]
author: "Binglan Li"
tags: []
---

## From Molecules to Models

I didn't start out as a computational biologist. At Fudan University in Shanghai, I studied life sciences — the kind where you spend more time at a lab bench than at a keyboard. But somewhere in those four years, I became fascinated by a question that kept showing up at the edges of biology: *how do you make sense of data at a scale that humans can't process manually?*

That question brought me to the University of Pennsylvania, where I spent five years earning a Ph.D. in Genomics & Computational Biology under the mentorship of [Dr. Marylyn D. Ritchie](https://ritchielab.org/). Penn was where I learned to think about biology as a data problem — and to build computational methods that could handle the complexity.

My PhD research focused on identifying complex trait-related genes through regulation-informed approaches. The key insight was that gene regulation is tissue-specific: a gene that drives disease in the liver might be silent in the brain. I developed the **TSA-TWAS (Tissue Specificity-Aware TWAS) framework**, which distinguishes when to use cross-tissue vs. single-tissue transcriptome-wide association methods. Applied to HIV-positive adults, the framework identified novel associations with metabolic, immunologic, and virologic traits that previous methods had missed ([PLoS Genetics, 2021](https://doi.org/10.1371/journal.pgen.1009464)).

During my PhD, I also built a multi-ancestry gene-disease landscape across three major biobanks — the UK Biobank, Penn Medicine Biobank, and the eMERGE network — covering 3 ancestral populations, 308 diseases, over 20,000 genes, and 49 tissues. That project taught me to think at population scale and instilled a deep respect for the diversity of human genetics.

## From Discovery to Delivery

When I moved to Stanford to join the [Klein Lab](https://med.stanford.edu/dbds.html) in the Department of Biomedical Data Science, my focus shifted. I was no longer just asking *"what genes cause disease?"* — I was asking *"how do we use that knowledge to treat patients?"*

The answer, for me, has been building tools that work in the real world.

### PharmCAT — Clinical Software for Precision Prescribing

My flagship project is **[PharmCAT](https://pharmcat.clinpgx.org/)** (Pharmacogenomics Clinical Annotation Tool) — an open-source, end-to-end clinical software pipeline that takes a patient's genetic data and generates drug-prescribing recommendations based on [CPIC](https://cpicpgx.org/) and [DPWG](https://www.knmp.nl/dossiers/farmacogenetica) guidelines.

PharmCAT has a modular architecture — VCF Preprocessor, Named Allele Matcher, Phenotyper, and Reporter — and I've contributed across the full stack. I built the Python-based data preprocessor that reduced the tool's runtime by ~95%, and a validation tool that cut computing time from ~3,000 hours to ~1 hour. I also developed a Nextflow pipeline to automate 500K whole-genome sequencing analysis of the UK Biobank, improving efficiency by over 80%.

PharmCAT is now the reference tool for pharmacogenomic annotation, cited in CPIC clinical guidelines and used by researchers worldwide. I wrote the [official tutorial](https://doi.org/10.1002/cpt.2790) in *Clinical Pharmacology & Therapeutics* (2023).

### Pharmacogenomics Across Populations

One of the questions that drives me is whether genomic medicine works equitably across populations. To investigate this, I applied PharmCAT to 200,044 UK Biobank participants and mapped the frequencies of pharmacogenomic alleles across 17 pharmacogenes in five biogeographic groups: European, Central/South Asian, East Asian, Afro-Caribbean, and Sub-Saharan African.

The key finding was striking: even biogeographic groups with similar proportions of drug-response phenotypes were driven by entirely different sets of underlying alleles. This matters because it means that a one-size-fits-all approach to pharmacogenomics will fail — different populations need different alleles on their testing panels. This work was published in the [*American Journal of Human Genetics* (2023)](https://doi.org/10.1016/j.ajhg.2023.09.012), and the data are now available on [PharmGKB](https://www.pharmgkb.org/) and feeding into CPIC guideline updates.

### Evaluating AI for Clinical Medicine

I'm deeply interested in the promise — and the risks — of large language models in medicine. As part of the [PGxQA project](https://pubmed.ncbi.nlm.nih.gov/39670373/), I co-developed a benchmark resource for evaluating LLM performance on pharmacogenomic question-answering tasks. We tested GPT-4o, GPT-4-turbo, Gemini Pro 1.5, and Llama 3, and conducted red-teaming and stress-testing to understand where these models fail in clinical scenarios.

I believe AI will transform drug prescribing — but only if we evaluate it with the same rigor we apply to any other clinical tool. That means testing on edge cases, understanding failure modes, and being transparent about limitations.

### ML for Drug Repurposing

I also contributed to **PhenoPLIER**, a computational framework that maps gene-trait associations and pharmacological perturbation data into a common latent space based on gene expression patterns ([*Nature Communications*, 2023](https://doi.org/10.1038/s41467-023-41057-4)). The method demonstrates that diseases cluster with gene modules expressed in relevant cell types — and that these modules connect directly to drug mechanisms, opening doors for computational drug repurposing.

## What Drives Me Now

I'm a computational biologist who ships clinical software, not just papers.

What makes my work different is the combination: deep expertise in statistical genetics and population genomics, hands-on experience building production tools that clinicians actually use, and a critical perspective on AI in medicine shaped by benchmarking and red-teaming LLMs for clinical pharmacogenomics.

I'm currently a Research Data Scientist at **Cedars-Sinai Medical Center**, where I'm developing Graph Neural Networks for Alzheimer's disease drug discovery and building agentic AI systems to automate biomedical knowledge graph construction. My research spans computational genomics, pharmacogenomics, COVID-19 host genetics, and clinical AI — across journals including *Nature*, *Nature Communications*, *AJHG*, and *PLoS Genetics*.

I care about making genomic medicine work for everyone — not just the populations that are easiest to study. My pharmacogenomics research explicitly addresses biogeographic disparities, and that equity-aware perspective shapes everything I build.

I'm currently exploring opportunities in the biotech and pharmaceutical industry, where I can apply ML/AI to accelerate drug discovery and ensure the right drug reaches the right patient. If you're working in this space, I'd love to [connect](mailto:binglan@alumni.upenn.edu).