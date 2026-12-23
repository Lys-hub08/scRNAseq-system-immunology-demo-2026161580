# Changelog

All notable changes to this analysis project are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- `top10_markers_per_cluster.csv` output for quick marker inspection.

## [1.0.0] - 2026-12-23

### Added

- `scripts/01_create_seurat_object.R`: read 10X matrix and create a Seurat object.
- `scripts/02_qc_cluster_marker.R`: QC, normalization, PCA, clustering, UMAP and marker analysis.
- `docs/analysis_notes.md`: parameter record for reproducibility.
- `.gitignore` and `.gitattributes`: keep large files out of Git and normalise line endings.
- `revision_1` branch prepared for the first revision round of the manuscript.