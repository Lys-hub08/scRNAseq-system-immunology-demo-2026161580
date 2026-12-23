# scRNAseq-system-immunology-demo-2026161580

## Project overview

This repository contains R scripts for a basic scRNA-seq analysis workflow using Seurat.

The project is designed for medical omics and systems immunology research, especially for immune cell heterogeneity analysis, quality control, clustering and marker gene visualization.

## Research field

Medical omics and systems immunology.

## Analysis workflow

This demo contains two R scripts:

1. `01_create_seurat_object.R`
   Load 10X Genomics scRNA-seq data and create a Seurat object.

2. `02_qc_cluster_marker.R`
   Perform quality control, normalization, dimensional reduction, clustering, UMAP visualization, marker gene analysis and immune marker visualization.

## Directory structure

```text
scRNAseq-system-immunology-demo-2026161580/
│
├── README.md
├── .gitignore
├── .gitattributes
│
├── scripts/
│   ├── 00_setup_environment.R
│   ├── 01_create_seurat_object.R
│   └── 02_qc_cluster_marker.R
│
├── data/
│   ├── raw/
│   └── metadata/
│
├── results/
│   ├── objects/
│   └── tables/
│
├── figures/
│   └── figure1/
│
└── docs/
    ├── analysis_notes.md
    └── CHANGELOG.md
```

## Input data

The expected input data are 10X Genomics formatted files stored locally in:

```text
data/raw/filtered_feature_bc_matrix/
```

This folder usually contains:

```text
barcodes.tsv.gz
features.tsv.gz
matrix.mtx.gz
```

These files are ignored by `.gitignore` and are **not** uploaded to GitHub.

## Running order

```bash
Rscript scripts/00_setup_environment.R   # once, installs/checks R packages
Rscript scripts/01_create_seurat_object.R
Rscript scripts/02_qc_cluster_marker.R
```

## Output files

Main output files include:

```text
results/objects/01_raw_seurat_object.rds
results/objects/02_processed_seurat_object.rds
results/tables/cluster_markers.csv
figures/figure1/QC_violin_before_filtering.pdf
figures/figure1/UMAP_clusters.pdf
figures/figure1/marker_dotplot.pdf
figures/figure1/featureplot_marker_genes.pdf
```

## Notes

Large sequencing data and large Seurat objects are not uploaded to GitHub.

This repository is used to store code, documentation and small result files only.

## Branch strategy

| Branch        | Purpose                                                  |
| ------------- | -------------------------------------------------------- |
| `main`        | Stable, reproducible version of the analysis             |
| `dev`         | Work-in-progress parameter tuning and new modules        |
| `revision_1`  | Analysis version prepared for the first revision round   |

Workflow used in this project:

```bash
git checkout -b dev                   # start a development branch
# ... edit scripts ...
git add .
git commit -m "Tune clustering resolution"
git push -u origin dev
```

## Commit message convention

Commit messages follow the `<type>: <summary>` pattern, e.g.

```text
feat: add Seurat object creation script
feat: add QC clustering and marker analysis script
docs: add analysis notes and parameter record
chore: add gitignore rules for large single-cell files
```

## Reproducibility checklist

- [x] Analysis parameters recorded in `docs/analysis_notes.md`
- [x] Running order documented
- [x] Large data and `.rds` objects excluded via `.gitignore`
- [x] Line endings normalised via `.gitattributes`

## Contact

Course assignment for GitHub + VS Code practice, Jinan University.