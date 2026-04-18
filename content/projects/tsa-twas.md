---
title: "TSA-TWAS — Tissue-Aware Statistical Genetics Framework"
date: 2026-04-06
description: "A framework that accounts for tissue specificity in transcriptome-wide association studies"
tags: ["TWAS", "statistical genetics", "tissue specificity", "HIV", "gene expression"]
image: "/images/projects/cover_TSA-TWAS.png"
draft: false
---

## The Problem

Transcriptome-wide association studies (TWAS) identify genes whose predicted expression associates with disease traits. But different TWAS methods make fundamentally different assumptions about whether gene regulation is tissue-specific or shared across tissues. **Which approach should you use when?** The field lacked guidance, and using the wrong method could miss real associations or introduce false ones.

## What I Built

The **TSA-TWAS (Tissue Specificity-Aware TWAS) framework** — a principled approach that matches the TWAS method to the biology of each gene:

- For genes expressed in **multiple tissues**: use cross-tissue methods (UTMOST) that leverage shared regulatory signals
- For genes expressed in **one tissue**: use single-tissue methods (PrediXcan) that capture tissue-specific regulation

This is not a new statistical tool — it's a **decision framework** that makes existing tools work better by accounting for the biological reality of tissue-specific gene regulation.

## Results

Applied to HIV-positive adults, TSA-TWAS identified **novel gene-trait associations** with metabolic, immunologic, and virologic traits that neither single-tissue nor cross-tissue methods alone could detect. The framework demonstrated that ignoring tissue specificity leads to missed discoveries.

## Why This Matters

This project shows methodological depth — I don't just run analyses, I build frameworks that make analyses better. The tissue-specificity insight generalizes beyond HIV to any TWAS application, and the decision framework has influenced how researchers choose TWAS methods.

## Publication

**Li B**, Veturi Y, Verma A, Bradford Y, Daar ES, Gulick RM, Riddler SA, Robbins GK, Lennox JL, Haas DW, Ritchie MD. "Tissue specificity-aware TWAS (TSA-TWAS) framework identifies novel associations with metabolic, immunologic, and virologic traits in HIV-positive adults." *PLoS Genetics*, 17(4): e1009464, 2021. [DOI](https://doi.org/10.1371/journal.pgen.1009464)

## Tech Stack

`R` · `Python` · `PrediXcan` · `UTMOST` · `GTEx` · `GWAS Summary Statistics` · `Statistical Modeling`
