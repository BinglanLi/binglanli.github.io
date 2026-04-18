---
title: "PhenoPLIER — ML Framework for Drug Repurposing"
date: 2026-04-08
description: "Connecting disease genetics to drug mechanisms through gene expression pattern analysis"
tags: ["drug repurposing", "machine learning", "multi-omics", "gene expression", "drug discovery"]
image: "/images/projects/phenoplier.png"
draft: true
---

## The Problem

Genome-wide association studies (GWAS) identify genes associated with diseases. Drug perturbation experiments show how drugs affect gene expression. But these two worlds have been studied in isolation — there was no shared computational framework to project genetic associations and pharmacological data into the same space and ask: *which existing drugs might treat which diseases?*

## The Approach

**PhenoPLIER** is a computational framework that maps both gene-trait associations (from GWAS/TWAS) and pharmacological perturbation data (from LINCS L1000) into a common latent representation based on **modules of genes with similar expression patterns** across conditions.

The key insight: diseases are significantly associated with gene modules that are expressed in relevant cell types — and these same modules connect to drug mechanisms. This creates a principled bridge from genetic signal to drug hypothesis.

### How It Works

1. **Decompose gene expression** into latent factors (gene modules) using matrix factorization across thousands of conditions
2. **Project TWAS results** into this latent space to identify which gene modules drive disease associations
3. **Project drug perturbation data** into the same space to connect drug mechanisms to disease-relevant modules
4. **Identify drug repurposing candidates** where drug modules overlap with disease modules

## Impact

The framework demonstrated that:

- Gene modules associated with diseases are expressed in biologically relevant cell types
- Drug perturbation signatures map onto disease-relevant gene expression patterns
- The latent space approach identifies novel gene-trait-drug connections not visible in traditional analyses

This work provides a concrete, published example of **ML enabling drug discovery** — going from genetic signal to actionable drug hypotheses.

## My Contribution

I contributed to the computational analysis, method development, and validation of the PhenoPLIER framework, particularly the integration of genetic association data with the latent factor approach.

## Publication

Pividori M, Lu S, **Li B**, Su C, Johnson ME, Wei W-Q, Feng Q, Namjou B, Kiryluk K, Kullo IJ, Luo Y, Sullivan BD, Voight BF, Skarke C, Ritchie MD, Grant SFA, Greene CS. "Projecting genetic associations through gene expression patterns highlights disease etiology and drug mechanisms." *Nature Communications*, 14: 5562, 2023. [DOI](https://doi.org/10.1038/s41467-023-41057-4)

## Tech Stack

`Python` · `scikit-learn` · `Matrix Factorization` · `Multi-omics Integration` · `GWAS/TWAS` · `LINCS L1000`
