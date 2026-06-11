The following diagram summarises the workflow of reconstructed population-level initialisation.

```mermaid
graph TD;

    id0("Data-layer inputs<br/>biomass, yield, catch-at-length,<br/>egg-stage duration, optional biomass guess") --> id2
    id1("Regular OSMOSE species parameterisation<br/>growth, maturity, fecundity,<br/>length-weight, lifespan, sex ratio") --> id2
    id2("Internal single-species reconstruction<br/>of initial population structure") --> id3("Generation of population.initialization.*")
    id3 --> id4("OSMOSE core simulator")
    id4 --> id5("Creation of initial schools at time zero")
```

This workflow emphasises the distinction between:

- the **data layer**, which provides the information used to reconstruct the initial state;
- the **population-level initialisation block**, which is the direct class-based initial state used by the simulator;
- the **school-level runtime state**, which is created by the simulator from that block.
