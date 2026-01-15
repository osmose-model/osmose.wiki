
## Reproduction

The system starts from a pristine state, with no schools in the domain. For a few years (user-defined), Osmose will
release some eggs for every species. The eggs enter the different steps of the life cycle, and once the
fish reach sexual maturity, the reproduction process takes over. Osmose stops the seeding, unless the
spawning stock biomass gets depleted. In that case Osmose resumes the seeding by releasing some
eggs until there are again mature individuals in the system for carrying on the reproduction process. Osmose
completely ceases the seeding when the simulation reaches the maximal number of years for seeding (user-defined).

There are several modes of reproduction, which are defined for each species by the `species.reproduction.mode.spX` parameter.

- `oviparity` is the default mode. 
- `viviparity`. In this mode, reproduction will be based on the abundance. The *absolute* fecundity is provided by the `species.absolutefecundity.spX` parameter.

### Reproduction with `oviparity` mode:

In this case, reproduction will be based on the biomass of mature individuals. This mode is adpated to fish. *Relative* fecundity $\alpha_{rel}$ is provided with the `species.relativefecundity.spX` parameter.

For a given species $S$, we loop over all the schools belonging to the species and 
we compute the total number of eggs as follows:

$$
N_{eggs} = \sum_{i \in S} \delta_i \times F_{fem} \times \alpha_{rel} \times S(t) \times B_{i}.
$$

with $\delta_i$ a value which is  if the school is mature and 0 if not, $F_{fem}$ the fraction of females, $\alpha_{rel}$ the relative fecundity, $S(t)$ the seasonal modulation of reproduction and $B_i$ the school biomass **in grams**.

If the number of eggs is 0, then eggs are added by using a seeding biomass value (`population.seeding.biomass.spX` parameter

$$
N_{eggs} = F_{fem} \times \alpha_{rel} \times S(t) \times B^{seeding}_{i}.
$$

### Reproduction with `oviparity` mode:

In this case, reproduction will be based on the abundance of mature individuals. This mode is adpated to sharks for example. *Absolute* fecundity $\alpha_{abs}$ is provided with the `species.absolutefecundity.spX` parameter.

For a given species $S$, we loop over all the schools belonging to the species and 
we compute the total number of eggs as follows:

$$
N_{eggs} = \sum_{i \in S} \delta_i \times F_{fem} \times \alpha_{abs} \times S(t) \times N_{i}.
$$

with $\delta_i$ a value which is  if the school is mature and 0 if not, $F_{fem}$ the fraction of females, $\alpha_{abs}$ the absolute fecundity, $S(t)$ the seasonal modulation of reproduction and $N_i$ the school abundance.

If the number of eggs is 0, then eggs are added by using a seeding abundance value (`population.seeding.abundance.spX` parameter)

$$
N_{eggs} = F_{fem} \times \alpha_{rel} \times S(t) \times N^{seeding}_{i}.
$$

By following this approach:

- No assumption is made about the structure of the populations but it emerges from individual interactions
- it reduces computing requirements for the spin-up as the first years are the fastest to run
- it reduces the number of time steps for the spin-up
- it minimizes the amplitude of population oscillations

Finally, the seeding biomass is then used to add new schools to the system, depending on the value of $N_{eggs}$.

If $N_{eggs} < N_s$:

$$
N_{sch} = 1
$$

$$
A_{sch} = N_{eggs}
$$

else:

$$
N_{sch} = N_s
$$

$$
A_{sch} = \frac{N_{eggs}}{N_s}
$$


| Parameter                       | Description                                                                                                |
| ------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| simulation.nschool.sp#          |  Number of schools of species # to create during reproduction ($N_s$)                                |
| simulation.nschool              |  Number of schools to create during reproduction ($N_s$). Used if no species specific value provided |
| population.seeding.biomass.sp#  |  Seeding biomass ($B_{seeding}$, tons)                                                               |
| reproduction.season.file.sp#    |  File providing the seeding distribution within a year                                                     |
| species.sexratio.sp#            |  Fraction of females ($F_{fem}$)                                                                  |
| species.relativefecundity.sp#   |  Number of eggs per gram of mature female (relative fecundity)                                             |
| population.seeding.year.max     |  Number of years when the artificial seeding is activated                                                  |

: Reproduction paramters {.hover .striped #tbl-repro-params}