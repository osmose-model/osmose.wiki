## Mortality

Within each time step, the total mortality of a given school is comprised of predation mortality caused by other schools, starvation mortality, fishing mortality and other natural mortality rate. The four different mortalities are computed so as to represent quasi simultaneous processes, and it is considered that there is competition and stochasticity in the predation process.

Within each time step, OSMOSE considers each pair of schools/sources of mortality in turn in a random order. To ensure that the random order of the mortality sources and of the schools do not bias the resulting instantaneous mortality rates applied, and effectively correspond to the mortality rates specified in the input (for fishing and natural mortality), all the mortality events are iterated within a time step over a fixed number of sub-time steps.

| Parameter                 | Description                                |
|---------------------------|--------------------------------------------|
| stochastic.mortality.seed | Integer to fix the random number generator |
| mortality.subdt           |  Number of mortality sub time-steps        |

Mortality processes are detailed below.

* [Starvation][starvation]
* [Fishing][fishing]
* [Predation][predation]

[predation]: https://github.com/osmose-model/osmose/wiki/Predation
[starvation]: https://github.com/osmose-model/osmose/wiki/Starvation
[fishing]: https://github.com/osmose-model/osmose/wiki/Fishing