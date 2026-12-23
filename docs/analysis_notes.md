# Analysis notes

## Project

scRNAseq-system-immunology-demo-2026161580

## Research field

Medical omics and systems immunology

## Data type

Single-cell RNA-seq

## Main software

- R
- Seurat
- dplyr
- ggplot2
- patchwork

## Input data

The input data should be stored locally in:

```text
data/raw/filtered_feature_bc_matrix/
```

## QC parameters

```text
min.cells = 3
min.features = 200
nFeature_RNA > 200
nFeature_RNA < 6000
percent.mt < 15
```

## Dimensional reduction and clustering parameters

```text
Variable genes = 3000
PCA dimensions = 1:30
Resolution = 0.8 (revision 1; 0.5 in the submitted version)
UMAP dimensions = 1:30
```

## Revision 1 changes

```text
Clustering resolution: 0.5 -> 0.8, to separate myeloid sub-clusters.
Marker panel: added CD14, CD68 and HLA-DRA for antigen-presenting myeloid cells.
Reason: reviewer asked to resolve the monocyte / macrophage heterogeneity.
```

## Marker gene analysis

```text
only.pos = TRUE
min.pct = 0.25
logfc.threshold = 0.25
```

## Notes

These parameters should be adjusted according to species, tissue source, sequencing depth and biological question.

For human data, mitochondrial genes usually start with MT-.

For mouse data, mitochondrial genes usually start with mt-.