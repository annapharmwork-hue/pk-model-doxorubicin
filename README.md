# PK Model of Doxorubicin

## Overview
This project demonstrates a basic one-compartment pharmacokinetic (PK) model of doxorubicin following intravenous administration.

## Model Description
The model assumes:
- Instantaneous distribution
- First-order elimination
- One-compartment system

The concentration-time profile is described by:

C(t) = C0 * exp(-k * t)

## Parameters
- Dose: 50 mg
- Volume of distribution (Vd): 25 L
- Elimination rate constant (k): 0.15 1/h

## Results
The model provides:
- Concentration-time profile
- Maximum concentration (Cmax)
- Area under the curve (AUC)

## Tools
- R
- ggplot2

## Author
Anna Kalashnikova
