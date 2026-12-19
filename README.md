# Nonlinear Oscillations of a Current-Carrying String in a Non-uniform Magnetic Field

This repository contains the MATLAB codes used for the numerical analysis presented in the following published book chapter:

**E. Kurmyshev and H. R. Mirza, “Nonlinear Oscillations of a Current-Carrying String in a Non-uniform Magnetic Field: Equations of Motion and a Case Study,” in *Complex Systems and Their Applications*, EDIESCA 2024, Springer, Cham, 2025, pp. 195–215.**

**DOI:** [10.1007/978-3-031-92314-2_10](https://doi.org/10.1007/978-3-031-92314-2_10)

## Overview

The chapter develops a mathematical model for the nonlinear oscillations of a stretched string carrying an alternating electric current in a non-uniform magnetic field. The model incorporates the principal effects governing the string dynamics, including viscous damping, thermally induced parametric modulation, geometric cubic nonlinearity, and the distributed Lorentz force.

A simplified **Mathieu–Duffing-type driven oscillator** is considered to illustrate the resulting nonlinear dynamical behavior. The numerical calculations presented in the chapter are used to investigate the oscillatory response through time-series analysis, phase-space analysis, and bifurcation diagrams.

## Numerical Analysis

The MATLAB codes in this repository are organized into two main groups:

### 1. Bifurcation Diagram Calculation

This directory contains the codes used to calculate and analyze the bifurcation structure of the nonlinear dynamical system.

The calculations include:

- numerical integration of the governing dynamical system;
- extraction of local maxima;
- construction of bifurcation diagrams; and
- parameter-dependent analysis of the nonlinear response.

### 2. Time Series and Phase Portrait Code

This directory contains the codes used to generate representative numerical solutions and corresponding phase-space representations.

The calculations include:

- time-series generation;
- phase-space trajectories;
- comparison of different temperature conditions;
- numerical integration using the fourth-order Runge–Kutta method; and
- analysis of the resulting nonlinear oscillatory behavior.

## Numerical Method

The numerical simulations are performed using a fourth-order Runge–Kutta integration scheme implemented in `rks4.m`. The governing dynamical system is defined in `mensys.m`, while the remaining MATLAB scripts perform the parameter sweeps, local-maximum extraction, time-series calculations, phase-space analysis, and bifurcation-diagram construction.

## Repository Structure

```text
paper-1/
│
├── bifurcation diagram calculation/
│   ├── bifurcation_two_loop.m
│   ├── final_BD_version.m
│   ├── locmax.m
│   ├── mensys.m
│   ├── rks4.m
│   └── time_series_with_uniform_IC_two_loop.m
│
├── time series and phase portrait code/
│   ├── TimeSeries_T0_5.m
│   ├── fixedIC_fixedTem.m
│   ├── mensys.m
│   ├── phase_Space.m
│   └── rks4.m
│
└── README.md
```

## Reference

Kurmyshev, E., & Mirza, H. R. (2025). Nonlinear Oscillations of a Current-Carrying String in a Non-uniform Magnetic Field: Equations of Motion and a Case Study. In E. Tlelo-Cuautle, E. Campos-Canton, H. E. Gilardi-Velazquez, & G. Huerta-Cuellar (Eds.), *Complex Systems and Their Applications*. EDIESCA 2024. Springer, Cham, 195–215.

**DOI:** 10.1007/978-3-031-92314-2_10
