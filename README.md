# CompTools for BioE FA26 HW2: Stickleback RNA-seq Reproducible Analysis

This HW analyzes `Stickle_RNAseq.tsv` across 80 stickleback fish, 2 host genotypes × 2 microbiota treatments, 600 genes

## Data Source

Copied `Stickle_RNAseq.tsv` from `/Users/katiezobus/Library/CloudStorage/OneDrive-UniversityOfOregon/FA26 Coursework/CompTools/CompTool_L03/Stickle_RNAseq.tsv` into `data/Stickle_RNAseq.tsv`. Raw data is excluded from version control through `.gitignore,` as documented in this README

## Repository Layout of hw2 - based on HW instructions

* `README.md` - Project overview, data source, layout, and reproduction steps
* `.gitignore` - Excludes raw data files, system files, caches, and Quarto build folders
* `environment.yml` - Environment specification for reproducing the analysis
* `scripts/analyze_stickleback.R` Reshapes counts to long format, computes requested summary tables, and saves SVG/PNG figures
* `report.qmd` - Quarto report source with inline numbers, cross-referenced figures, a LaTeX equation, and methods paragraph
* `report.html` - Rendered HTML report from qmd
* `results/` - Output tables and figures from scripts/

## Reproducibility

1. Copy `Stickle_RNAseq.tsv` to `data/Stickle_RNAseq.tsv`
2. Run `python3 scripts/analyze_stickleback.py` from the root (`~/hw2`)
3. Render `report.qmd` cleanly with `quarto render report.qmd`
