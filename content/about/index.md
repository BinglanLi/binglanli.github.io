---
title: "About Me"
description: "ML/AI engineer at the intersection of genomics and drug discovery — building production systems that translate biological complexity into clinical decisions."
date: 2026-04-10
aliases: ["/about"]
author: "Binglan Li"
tags: []
---

## Building ML Systems at the Edge of Biology

I'm an ML/AI engineer and computational biologist who builds solution systems for drug discovery and precision medicine. My work sits at a rare intersection: deep probabilistic modeling and statistical inference from a genomics PhD, combined with 4+ years hands-on engineering of clinical software, graph neural networks, and multi-agent AI systems.

I spent a decade learning what biological problems actually look like at scale — millions of genetic variants, hundreds of thousands of patients, heterogeneous data across populations — and building the computational infrastructure to tackle them. That background shapes how I think about ML/AI: not as a set of off-the-shelf tools, but as a discipline that requires innovation to extract insights from complex, high-dimensional data.

---

## The PhD: Where I Learned to Think Probabilistically at Scale

My journey started off with a simple question: "why do we get sick?" I had always been curious what determines a person's trajectory of diseases, especially as a person coming from a family with a history of cancers. I worked as an undergraduate bioinformatics researcher for 3+ years at Fudan University in Shanghai. The opportunity expoosed me to various cancer projects that applied supervised and unsupervised ML models on next-generation sequencing data (TCGA, GEO) to derive cancer mechanistic insights and drug targets. 

The training taught me how real-world data is fundamentally noisy, heterogeneous, and resistant to simple models. Beyond the probablistic nature of cancers, I became intensively curious in understanding the deterministic contributor to a person's health--- genetics. 

My Ph.D. in Genomics & Computational Biology at the University of Pennsylvania was, at its core, five years of applied probabilistic modeling and statistical learning. Working under [Dr. Marylyn D. Ritchie](https://ritchielab.org/), I modeled complex human genetics using multivariate normal distributions, built regularized predictive models linking genes to diseases, and designed Monte Carlo simulation frameworks to stress-test statistical power and type I error rates at scale. These genomics models share the same mathematical foundations of Bayesian inference, latent variable modeling, and robust model validation that underpin modern ML.

One of my dissertation projects was the **TSA-TWAS (Tissue Specificity-Aware TWAS) framework** — a two-stage prediction architecture that learns gene expression representations from genotype data and uses them to identify disease-associated genes. The key insight was that tissue context matters: a gene that drives disease in the liver might happen to be expressed in the brain, and pooling across tissues destroys signal. By taking tissue specificity into consideration, TSA-TWAS identified novel genetic associations with metabolic, immunologic, and virologic traits in HIV-positive adults with improved power and accuracy([PLoS Genetics, 2021](https://doi.org/10.1371/journal.pgen.1009464)).

I also built a multi-ancestry gene-disease map across three biobanks — UK Biobank, Penn Medicine Biobank, and eMERGE — spanning 3 ancestral populations, 308 diseases, 20,000+ genes, and 49 tissues. The work was later adopted to unearth latent variables behind high-dimensional multi-omics data for drug repurposing ([Nature Communications, 2023](https://www.nature.com/articles/s41467-023-41057-4)).Running that kind of analysis required thinking about distributed computation, numerical stability, and pipeline reliability long before I had those words for it.

---

## Stanford: From Discovery to Production Engineering

At Stanford's [Department of Biomedical Data Science](https://med.stanford.edu/dbds.html), my focus shifted from building models to shipping systems. The question I was trying to answer changed from *"what genes cause disease?"* to *"how do you build software that translates genetic discoveries to clinical actions?"*

### Engineering PharmCAT

My main project was **[PharmCAT](https://pharmcat.clinpgx.org/)** (Pharmacogenomics Clinical Annotation Tool) — an open-source, end-to-end clinical pipeline that takes a patient's sequencing data and outputs drug-prescribing recommendations aligned with [CPIC](https://cpicpgx.org/) and [DPWG](https://www.knmp.nl/dossiers/farmacogenetica) guidelines. PharmCAT is not a prototype or a research artifact — it is the clinical decision-making tool actively used by researchers and clinicians worldwide.

I contributed across the full stack. My most impactful engineering work was the **Python-based VCF Preprocessor** — a data normalization and quality-filtering engine that reduced PharmCAT's end-to-end runtime by approximately 95%. I also built a haplotype **validation** tool that cut a 3,000-hour compute job to under one hour, and developed a **Nextflow pipeline** to automate sequencing data analysis of 500,000 UK Biobank participants, improving pipeline efficiency by over 80%. These weren't algorithmic contributions — they were production engineering decisions about parallelism, I/O optimization, and pipeline architecture that made biobank-scale pharmacogenomics tractable for healthcare systems.

PharmCAT's UK Biobank analysis directly feed into CPIC guideline updates, meaning the software I engineered shapes prescribing decisions for clinicians globally. I documented the technical guidelines in the [official PharmCAT tutorial](https://doi.org/10.1002/cpt.2790), published in *Clinical Pharmacology & Therapeutics* (2023).

### Benchmarking LLMs for Clinical Use

As part of the [PGxQA project](https://pubmed.ncbi.nlm.nih.gov/39670373/), I co-developed one of the first rigorous evaluation benchmarks for LLMs in clinical pharmacogenomics. We tested GPT-4o, GPT-4-turbo, Gemini Pro 1.5, and Llama 3 on structured pharmacogenomics Q&A tasks, then red-teamed them on edge cases and adversarial inputs to surface failure modes before deployment in clinical settings.

The work gave me a practical, ground-level perspective on where frontier models actually break in high-stakes domains — and why evaluation methodology matters as much as model architecture.

### Pharmacogenomics Across Populations

I applied PharmCAT at scale to 200,044 UK Biobank participants, mapping pharmacogenomic allele frequencies across 17 pharmacogenes in five biogeographic groups. The central finding — that populations with similar drug-response phenotype rates are often driven by completely different underlying alleles — has direct implications for how genomic medicine must be designed differently for different populations. The results are published in [*AJHG* (2023)](https://doi.org/10.1016/j.ajhg.2023.09.012) and are now incorporated into PharmGKB and CPIC guideline updates.

### ML for Drug Repurposing

I also contributed to **PhenoPLIER**, a framework that embeds gene-trait associations and pharmacological perturbation data into a shared latent space derived from gene expression patterns ([*Nature Communications*, 2023](https://doi.org/10.1038/s41467-023-41057-4)). The method shows that diseases cluster with gene modules expressed in relevant cell types — and that those modules connect directly to drug mechanisms. It's representation learning applied to drug repurposing, before much of the field started calling it that.

---

## Cedars-Sinai: Graph Neural Networks and Agentic AI

I'm currently a Research Data Scientist at **Cedars-Sinai Medical Center**, where my work has moved fully into deep learning and autonomous AI systems.

I'm designing and training **Graph Neural Networks (GNNs)** for Alzheimer's disease drug repurposing — modeling the molecular interaction landscape as a heterogeneous graph and learning representations that support candidate prioritization across biological scales.

In parallel, I'm architecting **multi-agent AI systems** for autonomous biomedical knowledge graph construction. These systems coordinate LLM-based agents to extract, validate, and integrate structured knowledge from unstructured biomedical literature — replacing months of manual curation with a pipeline that scales. Building these systems has required thinking carefully about orchestration, error handling, memory management, and output reliability in a domain where hallucinations have real consequences.

My 2025 paper in [*Nature Biotechnology*](https://www.nature.com/nbt/) on agentic AI in biomedical research reflects both where the field is heading and where I'm already operating.

---

## What I Bring to ML Engineering Roles in Biotech

Most ML engineers I meet either have the production engineering depth without the biological intuition, or the domain expertise without the systems-building experience. I've spent a decade deliberately developing both.

Concretely, that means:

- **Probabilistic foundations**: MVN modeling, Bayesian inference, sparse feature selection, simulation-based validation — the statistical rigor that separates robust ML from curve-fitting
- **Production engineering**: Python, Nextflow, Docker/Singularity, HPC/AWS/Google Cloud/DNAnexus — pipelines that run at biobank scale, not just on toy datasets
- **Deep learning**: PyTorch, GNNs, LLM evaluation and red-teaming, multi-agent system architecture
- **Domain depth**: 9+ years working with WGS/NGS data, EHR-linked biobanks, pharmacogenomics, and multi-omics integration — enough to recognize which biological problems are actually worth solving

I'm exploring **ML Engineer, Research Engineer, and Senior ML Scientist** roles at biotech and pharma companies focused on drug discovery, clinical AI, and precision medicine. If that's your space, I'd love to [connect](mailto:binglan@alumni.upenn.edu).