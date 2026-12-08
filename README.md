# Computational Drug Discovery & Virtual Screening Portfolio

**Author:** Munther Hamid Qaid Ahmed Al-Kamali (BPharm)  
**Focus:** Virtual Screening, Molecular Docking (Schrödinger Glide), and Prime MM-GBSA Analysis

## Overview
This repository contains lightweight bioinformatics and cheminformatics scripts developed to automate file preparation, filter hit compounds, and visualize binding free energy outputs from computational drug repurposing workflows.

## Repository Contents
* **`analyze_docking.py` (Python):** Filters top-scoring ligands based on Prime MM-GBSA binding affinity thresholds and generates ranked horizontal bar charts using `pandas` and `matplotlib`.
* **`statistical_summary.R` (R):** Evaluates linear correlation between Schrödinger Glide GScores and Prime MM-GBSA binding energies using `ggplot2`.
* **`prepare_ligands.sh` (Bash):** Automates batch organization and counting of `.sdf` ligand structures prior to virtual screening.
* **`docking_results.csv`:** Sample dataset demonstrating input structure for Glide and MM-GBSA outputs.
