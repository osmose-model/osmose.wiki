# Focal species

In Osmose, focal species are the species for which the full life-cycle is computed. Focal species are defined when the `species.type.spX` parameter is set to `focal`

Focal species are defined with a huge number of parameters, each associated with one or more Osmose processes. These parameters are listed below with the link to the page where the process is extensively described.

| Parameter | Description | Format and unit |
|-----------------------|-------------------------------|------------------|
| simulation.nschool.spX | Number of schools for each reproduction event | Integer |
| species.maturity.size.spX | Size at maturity | $cm$ |
| species.maturity.age.spX | Age at maturity | $year$ |
| mortality.additional.larva.rate.spX | Larval mortality rate | $year^-1$ |
| mortality.additional.rate.spX | Additional mortality rate | $year^{-1}$ |
| species.egg.size.spX | Egg size | cm |
| species.egg.weight.spX | Egg weight | g |
| species.lifespan.spX | Species lifespan | $year$ |
| species.sexratio.spX | Sex ratio (fraction of females) | Float |
| species.length2weight.allometric.power.spX | Power of the allometric relationship |  |
| species.length2weight.condition.factor.spX | Factor of the allometric relationship |  |
| population.seeding.biomass.spX | See [Reproduction](https://github.com/osmose-model/osmose/wiki/Processes-Reproduction) |  |
| population.seeding.biomass.spX | See [Reproduction](https://github.com/osmose-model/osmose/wiki/Processes-Reproduction) |  |
| reproduction.season.file.spX | See [Reproduction](https://github.com/osmose-model/osmose/wiki/Processes-Reproduction) |  |
| species.relativefecundity.spX | See [Reproduction](https://github.com/osmose-model/osmose/wiki/Processes-Reproduction) |  |
| species.absolutefecundity.spX | See [Reproduction](https://github.com/osmose-model/osmose/wiki/Processes-Reproduction) |  |
| movement.distribution.method.spX | See [Movement](https://github.com/osmose-model/osmose/wiki/Processes-Movement) |  |
| movement.randomwalk.range.spX | See [Movement](https://github.com/osmose-model/osmose/wiki/Processes-Movement) |  |
| mortality.out.rate.spX | Mortality rate for out-of-domain schools | $year^{-1}$ |
| mortality.starvation.rate.max.spX | See [Starvation](https://github.com/osmose-model/osmose/wiki/Processes-Mortality:-Starvation) |  |
| predation.efficiency.critical.spX | See [Predation](https://github.com/osmose-model/osmose/wiki/Processes-Mortality:-Predation) |  |
| predation.ingestion.rate.max.spX | See [Predation](https://github.com/osmose-model/osmose/wiki/Processes-Mortality:-Predation) |  |
| predation.predPrey.sizeRatio.max.spX | See [Predation](https://github.com/osmose-model/osmose/wiki/Processes-Mortality:-Predation) |  |
| predation.predPrey.sizeRatio.min.spX | See [Predation](https://github.com/osmose-model/osmose/wiki/Processes-Mortality:-Predation) |  |
| predation.predPrey.stage.threshold.spX | See [Predation](https://github.com/osmose-model/osmose/wiki/Processes-Mortality:-Predation) |  |
| species.K.spX | See [Von Bertalanfy](https://github.com/osmose-model/osmose/wiki/Processes-Growth:-Von-Bertalanffy) |  |
| species.lInf.spX | See [Von Bertalanfy](https://github.com/osmose-model/osmose/wiki/Processes-Growth:-Von-Bertalanffy) |  |
| species.t0.spX | See [Von Bertalanfy](https://github.com/osmose-model/osmose/wiki/Processes-Growth:-Von-Bertalanffy) |  |
| species.vonbertalanffy.threshold.age.spX | See [Von Bertalanfy](https://github.com/osmose-model/osmose/wiki/Processes-Growth:-Von-Bertalanffy) |  |
| output.cutoff.age.spX | Species output cut-off age | $year^{-1}$ |
| output.diet.stage.threshold.spX | Diet thresholds |  |