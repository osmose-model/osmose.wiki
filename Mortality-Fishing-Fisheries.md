# Fisheries 

Osmose includes a fisheries module that enable the computation of fishing mortality _by-gear_ rather than _by-species_, i.e. by distributing the fishing mortality across multiple species fished by a given fishing gear instead of being  [[species-specific|[Page-name](https://github.com/osmose-model/osmose/wiki/Mortality-Fishing-By-species-mortality)]]. In this mode, each fisheries gear will require to be parameterized. 

The fisheries module, is activated by setting the parameter `module.multispecies.fisheries.enabled` to `True` and by setting the `simulation.nfisheries` parameter to the number of fishing gear to account in the model.

>[!CAUTION]
>Using this mode is compulsory with the new calibration methodology.
<!-- Sam here: Can this caution statement be more explicit? As it is, I don't really understand if it creates an issue/not to users during the calibration -->

## Fishing mortality rates

The time series defining the total fishing mortality $F_{tot}$ induced by each gear are defined by the product of three components:

- A vector of fishing mortality rates associated with fishing periods, $F_{period}$
- A vector of seasonality, which provides the time-variation of the fishing effort during a given season, $F_{season}$
- A vector of multipliers, which provides a multiplication factor, $F_{base}$.

Therefore the total fishing mortality induced by a given fleet at a given time-step $t$ is defined as:

$$
F_{tot}(t) = F_{period}(t) \times F_{season}(t) \times F_{base}(t)
$$

>[!Note]
> The parameterisation of $F_{tot}$ can be tricky, with unrealistic values resulting from the product of the components. To be able to control whether the produced time-series $F_{tot}$ behave as expected and to save the values of $F_{tot}$,
$F_{period}$, $F_{season}$ and $F_{base}$ parameters, users can use and set the `fisheries.check.enabled` parameter to `TRUE`.

### Fishing base

The fishing base mortality multiplier ($F_{base}$) is provided as regime shifts.

| Parameter                             | Description                                  |
| ------------------------------------- | -------------------------------------------- |
| fisheries.rate.base.fsh#              |  Fishing base for the different regimes.     |
| fisheries.rate.base.shift.fsh#        |  Years of the regime shifts.                 |
| fisheries.rate.base.log.enabled.fsh#  |  True if fisheries are provided in logscale. |

If one value is provided in `fisheries.rate.base.fsh#`, this value will be used during the whole simulation.
If $N$ values are provided, then the `fisheries.rate.base.shift.fsh#` parameter must contain $N-1$ values, which are the years when regime shifts.

### Fishing period

There is now the possibility to define a fishing period ($F_{period}$), i.e. a period when the fishery is active.

| Parameter                     | Description                                                                            |
| ----------------------------- | -------------------------------------------------------------------------------------- |
| fisheries.period.number.fsh#  |  Number of fishing periods within one year ($N_{per}$)                                 |
| fisheries.period.start.fsh#   |  Start of the active fishing period (fraction of year, default = 0, $Y_{start}$)       |
| fisheries.rate.byperiod.fsh#  |  Fishing mortality rate. Must me in $year^{-1}$                                        |

Note that the number of values expected in the `fisheries.rate.byperiod.fsh#` parameter depends on $Y_{start}$.

If $Y_{start} = 0$, then $N_{per} \times N_{year}$ values are expected (one value for each fishing and non-fishing season).

If $Y_{start} \neq 0$, then $N_{per} \times N_{year} + 1$ values are expected.

![Fishing period for two values of $Y_{start}$](img/fishing-period.svg)

### Fishing seasonality

In order to distribute the fishery mortality over the season, the user can define a seasonality vector, either as a file, or as a vector.

| Parameter                        | Description                                                                          |
| -------------------------------- | ------------------------------------------------------------------------------------ |
| fisheries.seasonality.fsh#       |  Array of fishing seasonality. Must contain $\frac{N_{step/year}}{N_{season}}$       |
| fisheries.seasonality.file.fsh#  |  File containing the fishing seasonalities (must contain $N_{step}$ values)          |

In the first case, the same seasonality will be applied for each fishing season. Imagine that we have 24 time-steps per year and two fishing seasons (with no offset, top of figure {numref}`fig-fperiod`),
then the seasonality provided should contain 12 values, which would apply for the active fishing period (green zone).

In the latter case, it is up to the user to generate the proper time series and to store it in a file.

>[!WARNING]
>The sum of fishing seasonalities must equal one over the fishing seasons! **No automatic normalisation is performed by Osmose!**


### Case studies

```
fisheries.rate.base.fsh0;1
fisheries.season.number.fsh0;1
fisheries.rate.byperiod.fsh0;1
fisheries.season.start.fsh0;0
fisheries.seasonality.fsh0;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166;0.04166
```

![](img/verif_fisheries0.png)

```
fisheries.rate.base.fsh0;1
fisheries.season.number.fsh0;2
fisheries.rate.byperiod.fsh0;1, 0, 2, 0, 3, 0, 4, 0, 5, 0
fisheries.season.start.fsh0;0
fisheries.seasonality.fsh0;0.0;0.0;0.0;0.0;0.0;0.0;0.1666;0.1666;0.1666;0.1666;0.1666;0.1666;
```

![](img/verif_fisheries1.png)

```
fisheries.rate.base.fsh0;1
fisheries.season.number.fsh0;2
fisheries.rate.byperiod.fsh0;0, 1, 0, 2, 0, 3, 0, 4, 0, 5, 0
fisheries.season.start.fsh0;0.25
fisheries.seasonality.fsh0;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;
```

![](img/verif_fisheries2.png)

```
fisheries.rate.base.fsh0;1,2,3,10
fisheries.rate.base.shift.fsh0;1, 3, 4
fisheries.season.number.fsh0;2
fisheries.rate.byperiod.fsh0;0, 1, 0, 2, 0, 3, 0, 4, 0, 5, 0
fisheries.season.start.fsh0;0.25
fisheries.seasonality.fsh0;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;0.0833;
```

![](img/verif_fisheries3.png)

```
fisheries.rate.base.fsh0;1,2,3,10
fisheries.rate.base.shift.fsh0;1, 3, 4
fisheries.season.number.fsh0;3
fisheries.rate.byperiod.fsh0;0, 1, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8
fisheries.season.start.fsh0;0.25
fisheries.seasonality.fsh0;0.1,0.2,0.5,0.2,0,0,0,0
```

![](img/verif_fisheries4.png)

## Size selectivities

| Parameter                              | Description                                                                                        |
| -------------------------------------- | -------------------------------------------------------------------------------------------------- |
| fisheries.selectivity.tiny.fsh#        |  Selectivities values below which selectivity if forced to 0 ($\epsilon$)                    |
| fisheries.selectivity.type.file.fsh#   |  File containing the selectivity types                                                             |
| fisheries.selectivity.type.shift.fsh#  |  Array containing the selectivity periods                                                          |
| fisheries.selectivity.type.fsh#        |  Selectivity types (one value per shift period). Must be 0, 1 or 2                                 |
| fisheries.selectivity.a50.file.fsh#    |  File containing the age selectivities.                                                            |
| fisheries.selectivity.a50.shift.fsh#   |  Array containing the $A_{50}$ shift periods                                                 |
| fisheries.selectivity.a50.fsh#         |  Age selectity (one value per shift period). If set, assumes that fishery selectivity is age-based |
| fisheries.selectivity.l50.file.fsh#    |  File containing the $L_{50}$.                                                               |
| fisheries.selectivity.l50.shift.fsh#   |  Array containing the $L_{50}$ shift periods                                                 |
| fisheries.selectivity.l50.fsh#         |  $L_{50}$ (one value per shift period).                                                      |
| fisheries.selectivity.l75.file.fsh#    |  File containing the $L_{75}$                                                                |
| fisheries.selectivity.l75.shift.fsh#   |  Array containing the $L_{75}$ shift periods                                                 |
| fisheries.selectivity.l75.fsh#         |  $L_{75}$ (one value per shift period).                                                      |

Note that `type`, `a50`, `l50` and `l75` are parameterised in the same way.
If the `.file` parameter is defined, then it is used. If it is not set, then values are defined by using the other two parameters.
The `shift` array contains thresholds, when the values are to change.

The selectivity type must contain 0 (knife-edge), 1 (sigmoid), 2 (Gaussian) or 3 (log-normal).

If one of the `a50` parameters is given, it is assumed that age selectivity is used.

>[!WARNING]
>Only knife-edge selectivity can be used with age.


>[!NOTE]
>If only knife-edge selectivity is used, then
the `l75` parameters are not used.


### Knife-edge selectivity

Knife-edge selectivity is computed as follows:

$$
S(L) = 1\ if\ L \ge L_{50}
$$

### Sigmoid selectivity

Sigmoid selectivity is computed as follows:

$$
S(L) = \frac{1} {1 + exp^{S_1 - S_2 L}}
$$

$$
S_1 = \frac{L_{50} \times \ln 3}{L_{75} - L_{50}}
$$

$$
S_2 = \frac{S_1}{L_50}
$$

### Gaussian selectivity

Gaussian selectivity is computed as follows:

$$
S(L) = \frac{F(L)}{F(L_{50})}
$$

$$
F(L) = exp\left(-\frac{L - L_{50}}{2 \sigma^2}\right)
$$

$$
\sigma = \frac{L_{75} - L_{50}}{q_{75}}
$$

where $q_{75}$ is the inverse cumulative standard normal distribution for the 75th percentile.

## Catchability

Fishery catchabilities are parameterised in a similar way as predation accessibility matrix.

| Parameter                                | Description                                                                         |
| ---------------------------------------- | ----------------------------------------------------------------------------------- |
| fisheries.catchability.file              |  Name of the catchability file                                                      |
| fisheries.catchability.file.cat#         |  Name of the catchability file                                                      |
| fisheries.catchability.years.cat#        |  List of years when the catchability should be used.                                |
| fisheries.catchability.initialYear.cat#  |  First year when the catchability matrix should be used (if year list not provided) |
| fisheries.catchability.finalYear.cat#    |  Last year when the catchability matrix should be used (if year list not provided)  |
| fisheries.catchability.steps.cat#        |  List of steps within a year when the catchability should be used.                  |

Fishery catchabilities should be provided as a CSV file, with fisheries as columns (predators) and species (background and focal) as rows (preys). If
the first parameter (`fisheries.catchability.file`) is found, then this catchability matrix will be used over the entire simulation.

If this parameter is not found, Osmose will assume that catchability matrices may vary over time. It will therefore look for all the `fisheries.catchability.file.cat#` parameters. Each catchability matrix
should be associated with time-indications, which specify which year (interannual variability) and time-steps (seasonal variabillity) this catchability matrix should be used.

>[!WARNING]
>Note that the `#` here is not related to the one of fisheries.


## Discards

There is also the possibility to define fisheries discards. It is defined in the same way as catchabilities (cf above for a detailed description of the parameters).

| Parameters                           | Description                                                        |
| ------------------------------------ | ------------------------------------------------------------------ |
| fisheries.discards.file              |  Name of the catchability file                                     |
| fisheries.discards.file.dis#         |  Name of the catchability file                                     |
| fisheries.discards.initialYear.dis#  |  First year when the catchability matrix should be used            |
| fisheries.discards.finalYear.dis#    |  Last year when the catchability matrix should be used             |
| fisheries.discards.years.dis#        |  List of years when the catchability should be used.               |
| fisheries.discards.steps.dis#        |  List of steps within a year when the catchability should be used. |

Fishery discards should be provided as a CSV file, with fisheries as columns (predators) and species (background and focal) as rows (preys).

>[!NOTE]
>It is possible to mimic the by-species implementation with the by-gear one, by provinding a diagonal catchability matrix and knife-edge selectivities.
