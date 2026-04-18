---
title: "Building Clinical Software That Actually Gets Used: Lessons from PharmCAT"
date: 2026-04-10
description: "What I've learned co-developing a pharmacogenomics tool that went from research prototype to clinical reference standard"
tags: ["pharmacogenomics", "clinical software", "open source", "software engineering", "lessons learned"]
image: "/images/projects/pharmcat.png"
draft: false
toc: true
---

Most academic software papers end the same way: the method works on the benchmark, the paper gets published, and the software quietly disappears into a forgotten GitHub repository. PharmCAT has followed a very different trajectory. It started as a research tool and became the reference standard for pharmacogenomic annotation — cited in CPIC clinical guidelines and used by researchers and clinicians worldwide.

I've spent several years co-developing and maintaining PharmCAT, and along the way I've learned a few things about what makes clinical software succeed where most academic tools fail.

## Lesson 1: Optimize for the User, Not the Reviewer

Academic incentives reward novelty. Clinical software rewards reliability. These are often in tension.

When I built the PharmCAT data preprocessor, the goal wasn't to publish a paper about a clever algorithm — it was to make PharmCAT work reliably on the messy, inconsistent VCF files that real users produce. The preprocessor reduced runtime by ~95%, but the more important contribution was handling the dozens of edge cases in VCF formatting that would silently produce wrong results.

The same applies to the validation tool I built. Cutting compute from ~3,000 hours to ~1 hour was great for efficiency, but the real value was creating a systematic way to ensure PharmCAT gives the right answer across thousands of test cases. In clinical software, a 99% accuracy rate means 1 in 100 patients gets a wrong drug recommendation. That's not acceptable.

## Lesson 2: Scale Changes Everything

There's a qualitative difference between analyzing 100 genomes and analyzing 500,000. When I developed the Nextflow pipeline for UK Biobank WGS analysis, the challenge wasn't the bioinformatics — it was the engineering. Error handling, checkpointing, resource management, parallelization, and containerization became as important as the science.

This is something I think academic training underemphasizes. In pharma, the ability to take an analysis that works on a laptop and make it work on 500K genomes in a production environment is arguably more valuable than designing a new statistical method.

## Lesson 3: Population Diversity Isn't Optional

When we applied PharmCAT to 200K UK Biobank participants across five biogeographic groups, we found something that should give everyone pause: groups with similar proportions of drug-response phenotypes were driven by entirely different underlying alleles.

This means a pharmacogenomic testing panel designed for European populations will miss critical alleles in other groups — not because the test is "wrong," but because the allele architecture is genuinely different. Building clinical tools that work for everyone requires designing for diversity from the start, not treating it as an afterthought.

## Lesson 4: Documentation Is a Feature

I authored the [official PharmCAT tutorial](https://doi.org/10.1002/cpt.2790) in *Clinical Pharmacology & Therapeutics* because I believe documentation is not a chore — it's a feature. A tool that clinicians can't figure out how to run is a tool that doesn't exist.

We also created YouTube tutorials and step-by-step guides. Every hour spent on documentation probably saves hundreds of hours of confused user emails and incorrectly generated reports.

## What This Means for AI in Medicine

These lessons directly inform how I think about LLMs in clinical settings. When our team built PGxQA to benchmark LLMs for pharmacogenomic QA, we applied the same principles: optimize for reliability over novelty, test at scale, ensure diverse populations are represented in the evaluation, and document everything.

The hype around AI in medicine is enormous. The discipline of clinical software engineering — where the measure of success is whether patients get the right treatment — is what keeps that hype grounded.

---

*I'm a computational biologist exploring opportunities in biotech and pharma. If you're working on ML/AI for drug discovery or precision medicine, I'd love to [connect](mailto:binglan@alumni.upenn.edu).*
