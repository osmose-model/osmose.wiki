# Package Install

To run the calibration, the following packages need to be installed manually.

## Free-Knot Splines

The `fks` package provides algorithms for fitting free-knot splines for data with one independent variable and one dependent variable. Four free-knot spline algorithms are provided for the case where the number of knots is known in advance. A knot-search algorithm is provided for the case where the number of knots is not known in advance. In addition, methods are available to compute the fitted values, the residuals and the coefficients of the splines, and to plot the results, along with a method to summarise the results. This package is used to estimate a flexible selectivity by the `empirical.selectivity` package described in the next section.

This package must be installed from [Ricardo Oliveros-Ramos's fork](https://github.com/roliveros-ramos/fks):

```r
library("devtools")
install_github("roliveros-ramos/fks")
```
or 

```r
library("pak")
pak("roliveros-ramos/fks")
```

## Empirical selectivity

<!-- The `empirical.selectivity` package (<https://github.com/roliveros-ramos/empirical.selectivity/>) contains empirical selectivity diagnostics for `r4ss` (<https://github.com/r4ss/>), a collection of R functions for use with Stock Synthesis, a fisheries stock assessment modeling platform written in ADMB by Dr. Richard D. Methot at the NOAA Northwest Fisheries Science Center. The functions include tools for summarising and plotting results, manipulating files, visualising model parameteriations and various other common stock assessment tasks.  -->

The `empirical.selectivity` (<https://github.com/roliveros-ramos/empirical.selectivity/>) package contains empirical selectivity fitting and diagnostics functions. This package is used to estimate the fishing selectivity during the OSMOSE initialisation process when catch-at-length is provided.   

This package must be installed from [Ricardo Oliveros-Ramos's fork](https://github.com/roliveros-ramos/empirical.selectivity):

```r
library("devtools")
install_github("roliveros-ramos/empirical.selectivity")
```

or

```r
library("pak")
pak("roliveros-ramos/empirical.selectivity")
```

## Calibrar

The `calibrar` package (<https://github.com/roliveros-ramos/calibrar/>) allows the parameter estimation or calibration of complex models, including stochastic ones. It is a generic tool that can be used for fitting any type of models, especially those with non-differentiable objective functions [@oliveros2016calibrar]. It supports multiple phases and constrained optimisation. It implements maximum likelihood estimation methods and automated construction of the objective function from simulated model outputs. This is the package that is currently used for the calibration of OSMOSE. 

The ``calibrar`` package must be installed from the `drat` OSMOSE repository (and not it's CRAN version):

```r
library("devtools")
install.packages("calibrar", repo="https://osmose-model.github.io/drat/")

```

The `drat` OSMOSE repository will always contain the latest tested functional version for OSMOSE calibration.
