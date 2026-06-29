# Processes

While running OSMOSE, multiple processes happen at each time step. Schools may enter the model from outside the simulated area; this is called [[incoming flux|Influx]]. After any additions from outside the model domain, the schools that are in egg form, alive, or dead are accounted for; this is part of [[school initialisation|School Init]]. Then, schools that are eggs or alive, and that are small enough, can feed on low-trophic-level (LTL) inputs, such as phytoplankton; this is called [[LTL update|LTL Update]].

After these updates, schools are allowed to move throughout the model domain through the [[movement|Processes Movement]] process. Once schools have entered, left, or moved within a given location of the model, mortality processes are applied. These include [[starvation|Processes Starvation]], [[fishing|Processes Fishing]], [[predation|Processes Predation]], post-reproduction senescence, and any additional mortality processes that may be selected. These processes are described together under [[mortality|Processes Mortality]].

Some mortality sources can contribute to [[detritus|Processes Detritus]], allowing part of the biomass of dead individuals to be recycled into the ecosystem. Schools that remain alive after movement and mortality then go through [[growth|Processes Growth]]. Depending on their size, age, and species-specific rules, individuals may also go through [[maturation|Processes Maturation]]. Finally, mature adults can go through [[reproduction|Processes Reproduction]], contributing new eggs or offspring to the population.

![Flowchart of Processes](img/Flowchart_Processes.png)

## Pages in this topic

* [[Incoming flux|Influx]]
* [[School initialisation|School Init]]
* [[LTL update|LTL Update]]
* [[Movement|Processes Movement]]
* [[Mortality|Processes Mortality]]
* [[Starvation|Processes Starvation]]
* [[Predation|Processes Predation]]
* [[Fishing|Processes Fishing]]
* [[Detritus|Processes Detritus]]
* [[Growth|Processes Growth]]
* [[Maturation|Processes Maturation]]
* [[Reproduction|Processes Reproduction]]


