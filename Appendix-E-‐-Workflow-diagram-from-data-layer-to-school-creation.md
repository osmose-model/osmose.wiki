The following diagram summarises the workflow of reconstructed population-level initialisation.

![Diagram of the population-level initialisation](figures/osmose_initialisation_flowchart.png){#fig:initialisation-flowchart fig-align="center"}

<!-- ```mermaid -->
<!-- flowchart TD -->
<!--     A[Data-layer inputs<br/>biomass, yield, catch-at-length,<br/>egg-stage duration, optional biomass guess] -->
<!--     B[Regular OSMOSE species parameterisation<br/>growth, maturity, fecundity,<br/>length-weight, lifespan, sex ratio] -->
<!--     C[Internal single-species reconstruction<br/>of initial population structure] -->
<!--     D[Generation of population.initialization.*] -->
<!--     E[OSMOSE core simulator] -->
<!--     F[Creation of initial schools at time zero] -->

<!--     A -> C -->
<!--     B -> C -->
<!--     C -> D -->
<!--     D -> E -->
<!--     E -> F -->
<!-- ``` -->

This workflow emphasises the distinction between:

- the **data layer**, which provides the information used to reconstruct the initial state;
- the **population-level initialisation block**, which is the direct class-based initial state used by the simulator;
- the **school-level runtime state**, which is created by the simulator from that block.
