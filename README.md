# Digital Literacy Education System

**A software analysis and design project for a gamified digital-literacy learning platform.**

This repository documents the analysis, domain model, and proposed software
architecture of an intelligent learning system. The project focuses on
scenario-based learning, assessment, feedback, and game mechanics—not on a
currently deployable application.

> **Project type:** Academic software analysis and design  
> **Course:** Systems Analysis and Design  
> **Institution:** Shahrekord University, Department of Computer Engineering  
> **Documentation language:** Persian (Farsi), with English technical terms

## Project overview

The proposed platform helps learners build practical digital-literacy skills
through short learning activities and scenario-based missions. Its documented
scope includes topics such as:

- Account and credential protection
- Privacy and personal-data protection
- Recognizing suspicious messages and potentially harmful content

The design describes learner, instructor, and system-administration
responsibilities, along with learning progress, assessment, remedial practice,
and gamification.

## Documentation

The repository contains three main design deliverables. Each is provided as
both an editable LaTeX source and a compiled PDF.

| Deliverable | LaTeX source | PDF |
| --- | --- | --- |
| Software Requirements Specification (SRS) | [`srs.tex`](srs.tex) | [`srs.pdf`](srs.pdf) |
| Domain Model — Chapter 5 | [`model.tex`](model.tex) | [`model.pdf`](model.pdf) |
| Software Architecture — Chapter 6 | [`architecture.tex`](architecture.tex) | [`architecture.pdf`](architecture.pdf) |

The SRS follows the structure of IEEE Std 830-1998. The domain-model
deliverable records the path from domain information and brainstorming to
classification and a UML class model. The architecture deliverable describes
the proposed system structure, subsystem responsibilities, interfaces,
dependencies, and key interaction flows.

## Repository layout

```text
.
├── chapter5_domain/   # Chapter 5 supporting material
├── chapter6/          # Chapter 6 supporting material
├── diagrams/          # Architecture and other diagram assets
├── fonts/             # Fonts used by the Persian LaTeX documents
├── plantuml/          # PlantUML diagram sources
├── architecture.pdf   # Compiled architecture document
├── architecture.tex   # Architecture document source
├── model.pdf          # Compiled domain-model document
├── model.tex          # Domain-model document source
├── srs.pdf            # Compiled requirements specification
├── srs.tex            # Requirements specification source
└── llm_appendix.md    # Supporting record of LLM-assisted work
```

The PDFs are convenient for reading; the `.tex` files are the editable
authoring sources. Diagram and font paths are referenced by the LaTeX sources,
so keep the repository's directory structure intact when compiling.

## Viewing the documents

You can read the compiled PDFs directly on GitHub:

- [Requirements specification](srs.pdf)
- [Domain model](model.pdf)
- [Software architecture](architecture.pdf)

The reports are primarily written in Persian. English names are used for many
technical concepts, standards, identifiers, and UML elements.

## Building the PDFs

The documents use **XeLaTeX** and the `xepersian` package. A TeX distribution
with XeLaTeX and the packages used by the sources is required. The repository
also includes font files used by the reports.

From the repository root, compile a document with:

```bash
xelatex -interaction=nonstopmode -halt-on-error srs.tex
xelatex -interaction=nonstopmode -halt-on-error srs.tex
```

Replace `srs.tex` with `model.tex` or `architecture.tex` to build the other
reports. Running XeLaTeX twice refreshes cross-references and the table of
contents. Keep the working directory at the repository root so relative
references to `fonts/` and diagram assets resolve.

Generated files such as `.aux`, `.log`, `.out`, and `.toc` are build
artifacts; they do not need to be committed.

## Diagrams

Diagram assets are organized under `diagrams/` and the chapter-specific
directories. PlantUML source files are kept under `plantuml/`. When changing
a diagram, update its source and exported image together, and check that the
corresponding LaTeX document still references the correct image path.

## Project status
