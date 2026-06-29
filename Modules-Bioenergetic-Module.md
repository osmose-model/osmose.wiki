The bioenergetic module in OSMOSE follows the principles of a family of models known as [bioenergetic models](https://en.wikipedia.org/wiki/Metabolic_ecology). When activated, this module replaces the processes described in the corresponding sections (i.e., parts of the [[Mortality|Processes Mortality]], [[Growth|Processes Growth]], and [[Reproduction|Processes Reproduction]] processes). OSMOSE implemented with this module is sometimes referred to as Bioen-OSMOSE.

The bioenergetic module assumes a triphasic growth model comprising a larval/post-larval phase, a juvenile phase, and an adult phase. 
It describes the flow of energy from [[Energy Uptake|Bioenergetic Module Energy Uptake]] to [[New Tissue Production|Bioenergetic Module New Tissue Production]]. After [[uptake|Bioenergetic Module Energy Uptake]], a part of the energy is assimilated and a part is [[mobilized|Bioenergetic Module Energy Uptake]]. The mobilized energy is used to pay [[maintenance costs|Bioenergetic Module Maintenance]], to growth [[growth|Bioenergetic Module New Tissue Production]] and [[reproduction costs|Bioenergetic Module Reproduction]], depending on the [[maturation status|Bioenergetic Module Maturation]]. 

The maturation process depends on both age and size and is represented by a maturation [reaction norm](https://en.wikipedia.org/wiki/Reaction_norm). Energy fluxes are influenced by temperature and oxygen concentration, allowing plastic responses to environmental conditions.

The [[mortalities|Bioenergetic Module Mortality]] emmerge from the processes represented in the bioenergetic budget: the predation mortality depends on the ingestion flux and the stravation mortality arises if the entrance of energy is lower than the maintenance needs.

For data-limited applications where only minimum, optimum, and maximum temperature values are available, the bioenergetic module can be configured using [[simplified equations|Bioenergetic module Simplified equations]].

