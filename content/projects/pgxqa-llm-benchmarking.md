---
title: "PGxQA — Benchmarking LLMs for Clinical Pharmacogenomics"
date: 2026-04-09
description: "Evaluating GPT-4o, Gemini, and Llama 3 for pharmacogenomic question-answering and clinical safety"
tags: ["LLM", "AI evaluation", "pharmacogenomics", "clinical AI", "red-teaming"]
image: "/images/projects/cover_PGxQA.png"
draft: false
---

## The Problem

Large language models are increasingly proposed for clinical decision support — including drug prescribing. But in pharmacogenomics, a wrong answer doesn't just mean bad advice — it could mean prescribing the wrong drug based on a patient's genetic profile. Before deploying LLMs in this space, someone needed to rigorously evaluate whether they can actually handle PGx reasoning.

## What We Did

We developed **PGxQA**, a benchmark resource specifically designed to evaluate LLM performance on pharmacogenomic question-answering tasks. This included:

- **Benchmarking state-of-the-art LLMs:** GPT-4o, GPT-4-turbo, Gemini Pro 1.5, and Llama 3
- **Red-teaming and stress-testing:** Probing LLM behavior under adversarial and edge-case clinical pharmacogenomics scenarios
- **Systematic evaluation:** Assessing accuracy, consistency, and failure modes across different PGx question types

## Why This Matters

This is exactly the kind of AI evaluation that the pharmaceutical industry needs. Rather than building hype around LLMs in medicine, this work builds **trust** — or appropriately flags **risk**.

Key insights:

- LLMs vary significantly in their ability to handle pharmacogenomic reasoning
- Performance degrades on nuanced questions involving population-specific allele frequencies and multi-gene interactions
- Red-teaming reveals failure modes that standard benchmarks miss

## My Contribution

I co-developed the evaluation framework, contributed to the benchmarking of multiple LLMs, and led the red-teaming/stress-testing efforts for real-world clinical pharmacogenomics scenarios.

## Publication

Keat K, Venkatesh R, Huang Y, Kumar R, Tuteja S, Sangkuhl K, **Li B**, et al. "PGxQA: A Resource for Evaluating LLM Performance for Pharmacogenomic QA Tasks." 2024. [PubMed](https://pubmed.ncbi.nlm.nih.gov/39670373/)

## Tech Stack

`Python` · `LLM APIs (OpenAI, Google, Meta)` · `Prompt Engineering` · `Evaluation Frameworks` · `Clinical Pharmacogenomics`
