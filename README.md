# Molecular Center of Mass Calculator (Fortran 90)

##  Overview
This repository contains Fortran 90 tools for analyzing molecular geometries. It calculates the **Center of Mass (CoM)** of any molecule provided in standard `.xyz` format.

This project was developed as part of a Master's degree in **Theoretical Chemistry and Computational Modelling**.

##  Repository Structure
The project is divided into two stages of development:

1.  **`one_center_mass`**: A standalone prototype designed specifically for the Water molecule ($H_2O$). It demonstrates basic file reading and array allocation.
2.  **`global_center_mass`**: The final, generalized tool. It uses a custom module to handle different elements, reads any `.xyz` file dynamically, and includes error handling.

##  Features
* **Dynamic Memory Allocation:** Handles molecules of any size.
* **Atomic Database:** Includes a module (`data_base.f90`) with atomic masses for common organic elements (H, C, N, O, P, S, F, Cl).
* **Robust Input:** Checks if the file exists and validates the `.xyz` extension.
* **Physical Calculation:** Computes the weighted Center of Mass vector.

##  Theory
The Center of Mass $\vec{R}_{CM}$ is calculated using the weighted sum of atomic positions:

$$
\vec{R}_{CM} = \frac{\sum_{i=1}^{N} m_i \vec{r}_i}{\sum_{i=1}^{N} m_i}
$$

Where:
* $m_i$ is the mass of atom $i$.
* $\vec{r}_i$ is the coordinate vector $(x, y, z)$ of atom $i$.

##  Compilation & Usage

### Prerequisites
* A Fortran compiler (e.g., `gfortran`, `ifort`).

### How to Compile (Global Version)
Since the main program depends on the module, compile them together:

```bash
gfortran data_base.f90 main_com.f90 -o com_calculator

