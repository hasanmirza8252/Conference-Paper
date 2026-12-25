# Nonlinear Oscillations of the Current-Carrying String in a Non-uniform Magnetic Field: Equations of motion and a case study

This repository contains the MATLAB codes used for the numerical analysis presented in the following published book chapter:

**E. Kurmyshev and H. R. Mirza, “Nonlinear Oscillations of a Current-Carrying String in a Non-uniform Magnetic Field: Equations of Motion and a Case Study,” in *Complex Systems and Their Applications*, EDIESCA 2024, Springer, Cham, 2025, pp. 195–215.**

**DOI:** [10.1007/978-3-031-92314-2_10](https://doi.org/10.1007/978-3-031-92314-2_10)

## Overview

A stretched string is a known source of a variety of linear and non-linear mathematical models. Vibrations of thin stretched string carrying an alternating electric current in a non-uniform magnetic field are described by nonlinear equations that have been considered partially in a few previous works, but not presented in a general form. In this work, for the first time, we present the complete mathematical model of oscillations of a current-carrying string in a magnetic field as a set of non-linear coupled integral-differential equations. This model includes three dominating physical effects governing string oscillations, adding to these a viscous damping. Parametric modulation of the natural frequency of the string caused by the thermic effect of an alternating current is responsible for the unlimited growth of the amplitude of oscillation. The increase of tension due to the elongation of string while oscillating causes the opposite effect suppressing the unlimited growth of amplitude of string oscillation, this is represented in equations of the model as the cubic non-linearity. The interaction of the electric current in a string with the magnetic field gives rise to the alternating distributed nonuniform Lorentz force that causes resonances in the string and non-linear coupling between the modes of different polarizations. In the frame of simplified model resulted in the Mathieu-Duffing driven oscillator, we illustrate numerically the complexity of string oscillations caused by the combination of these effects.
The numerical calculations presented in the article are used to investigate the oscillatory response through time-series analysis, phase-space analysis, and bifurcation diagrams.
## Numerical Analysis

The MATLAB codes in this repository are organized into two main groups:

### 1. Time Series and Phase Portrait Code

This directory contains the codes used to generate representative numerical solutions and corresponding phase-space representations.

The calculations include:

- time-series generation;
- phase-space trajectories;
- comparison of different temperature conditions;
- numerical integration using the fourth-order Runge–Kutta method; and
- analysis of the resulting nonlinear oscillatory behavior.

### 2. Bifurcation Diagram Calculation

This directory contains the codes used to calculate and analyze the bifurcation structure of the nonlinear dynamical system.

The calculations include:

- numerical integration of the governing dynamical system;
- extraction of local maxima;
- construction of bifurcation diagrams; and
- parameter-dependent analysis of the nonlinear response.

## Numerical Method

The numerical simulations are performed using a fourth-order Runge–Kutta integration scheme implemented in `rks4.m`. The governing dynamical system is defined in `mensys.m`, while the remaining MATLAB scripts perform the parameter sweeps, local-maximum extraction, time-series calculations, phase-space analysis, and bifurcation-diagram construction.

## Repository Structure
```text
Mathematical-model-of-the-current-carrying-string-in-non-uniform-magnetic-field/
├── time series and phase portrait code/
│   ├── fixedIC_fixedTem.m
│   ├── mensys.m
│   ├── phase_Space.m
│   └── rks4.m
│
├── bifurcation diagram calculation/
│   ├── time_series_with_uniform_IC_two_loop.m
│   ├── bifurcation_two_loop.m
│   ├── final_BD_version.m
│   ├── locmax.m
│   ├── mensys.m
│   └── rks4.m
│
└── README.md

