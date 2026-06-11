# By species fishing mortality

This mode is the default implementation of Osmose fishing mortality. It is activated if the parameter `module.multispecies.fisheries.enabled` is not defined or set to False, or if the `simulation.nfisheries` parameter is 0. 

The `mortality.fishing` is a parameter that provides either a by-species mortality rate or catch.

It is parameterised as follows:

| Parameter                               | Description                                                                |
| --------------------------------------- | -------------------------------------------------------------------------- |
| mortality.fishing.type                  |  Whether fishing mortality is provided as `rate` or `catches` |
| mortality.fishing.recruitment.age.sp#   |  Age at which a species can be fished (years)                              |
| mortality.fishing.recruitment.size.sp#  |  Size at which a species can be fished (cm)                                |

>[!CAUTION]
>Osmose does not accept fishing mortality rates for some species and catches for other species. It must all be either rates or catches!

## By rates

If fishing mortality is provided using fishing mortality rates $F$, the number of dead fish in a school is computed as follows: 

$$
N_{fishing} = N \times \left(1 - exp^{-F}\right)
$$

Osmose offers several degrees of refinement for inputting the fishing mortality: constant, seasonal, interannual and interannual with age or size class. Depending on the available information for each species of the configuration, one must choose the best way to input it. Each species can be parameterised independently from another. For instance fishing mortality for species zero is a constant annual rate and fishing mortality for species three is provided as a time series per size class.

| Parameter                                    | Description                                                                                                               |
| -------------------------------------------- | --------------------------------------------------------------------------------------------------------------- |
| mortality.fishing.rate.byDt.byAge.file.sp#   |  CSV file containing the fishing rates by age and by time-step                                                  |
| mortality.fishing.rate.byDt.bySize.file.sp#  |  CSV file containing the fishing rates by size and by time-step                                                 |
| mortality.fishing.rate.byYear.file.sp#       |  File containing the fishing rates by year                                                                      |
| mortality.fishing.rate.sp#                   |  Annual fishing rate                                                                                            |
| mortality.fishing.season.distrib.file.sp#    |  File containing the seasonal distribution of fishing mortality. If not provided, assumes constant fishing rate |

Osmose will first look for any of the first two parameters. If not found, it will look for the third one. If not found, Osmose will finally look for
the fourth one. If the third or fourth parameter are found, it will also look for the fifth one.

## By catches

If mortality is provided by catch, the number of dead individuals is computed as follows:

$$
N_{fish} = min\left(N, C \times \frac{B_{fish}} {B_{fishable} \times W}\right)\ if\ B_{fishable} > 0
$$

where $C$ is the catch, $B_{fish}$ the fish biomass, $W$ its weight and $B_{fishable}$ the biomass
that can be fished.

| Parameter                                       | Description                                                     |
| ----------------------------------------------- | --------------------------------------------------------------- |
| mortality.fishing.catches.byDt.byAge.file.sp#   |  CSV file containing the fishing rates by age and by time-step  |
| mortality.fishing.catches.byDt.bySize.file.sp#  |  CSV file containing the fishing rates by size and by time-step |
| mortality.fishing.catches.byYear.file.sp#       |  File containing the fishing rates by year                      |
| mortality.fishing.catches.sp#                   |  Annual fishing rate                                            |
| mortality.fishing.season.distrib.file.sp#       |  File containing the seasonal distribution of fishing mortality |

>[!NOTE]
>Catches are assumed to be in tons.

Osmose will first look for any of the first two parameters. If not found, it will look for the third one. If not found, Osmose will finally look for
the fourth one. If the third or fourth parameter are found, it will also look for the fifth one.

## Marine Protected Areas (MPAs)

The user can defined as many MPAs as they wish.

| Parameter            | Description                         |
| -------------------- | ----------------------------------- |
| mpa.file.mpa#        |  File containing the MPA definition |
| mpa.start.year.mpa#  |  First year when this MPA is active |
| mpa.end.year.mpa#    |  Last year when this MPA is active  |

The map is a CSV file similar to the movement maps. The CSV file has the same number of rows and columns as the OSMOSE grid. The MPA file
must contain 1 where the MPA is defined and 0 elsewhere.

Start year and end year parameters define the time span when the MPA is enabled.

The MPAs are handled within the fishing process. Every time there is
a new MPAs to be activated or deactivated, Osmose updates the correction
factor that will be applied to the fishing mortality rates in order to take
into account the uniform redistribution of the fishing effort outside the MPAs.