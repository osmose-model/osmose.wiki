[[Back to Processes|Processes]]

# Movement

Movement determines how schools are redistributed across the spatial domain during a simulation. In OSMOSE, movement is applied at each time step and affects where schools are located before mortality, growth, and reproduction processes are updated.

Movement can be represented in different ways depending on the species, life stage, available spatial data, and ecological assumptions of the model configuration. Some movement rules are based on externally provided spatial distributions, while others describe local or directed displacement across the model grid.

## Movement approaches

The main movement approaches documented in this wiki are listed below.

* [[Gradient-based movements|Movement Gradient Based Movements]]  
  Describes directed movement based on gradients of habitat suitability or other spatial drivers. This approach can be used when schools are assumed to move preferentially towards more suitable areas.

* [[Map distribution|Movement Map distribution]]  
  Describes movement or spatial redistribution based on externally provided distribution maps. This approach is useful when species distributions are forced or constrained by spatial maps.

* [[Random distribution|Movement Random Distribution]]  
  Describes random redistribution of schools across suitable or accessible areas. This approach can be used when detailed movement mechanisms are not represented explicitly.

## Movement and spatial inputs

Movement often depends on spatial inputs such as [[species distribution maps|Inputs and Configuration Species Distribution Maps]], environmental drivers, or habitat suitability fields. These inputs can describe realised distributions, suitable habitat, or spatial constraints used to determine where schools can occur or move.

The interpretation of these spatial inputs depends on the movement approach selected. For example, a map may be used as a realised biomass distribution in one configuration, or as a suitability field guiding movement in another.

## Movement and other processes

Movement is closely connected to other OSMOSE processes:

* it affects [[predation|Processes Predation]] by changing spatial overlap between predators and prey;
* it affects [[starvation|Processes Starvation]] by changing access to prey and resource fields;
* it affects [[fishing|Processes Fishing]] by changing the overlap between schools and fishing effort;
* it can interact with [[environmental drivers|Coupling and Environmental Forcing Environmental Drivers]] when habitat suitability or movement rules depend on environmental conditions.

## Related pages

* [[Processes|Processes]]
* [[Species distribution maps|Inputs and Configuration Species Distribution Maps]]
* [[Spatial domain|Model Overview Spatial Domain]]
* [[Gradient-based movements|Movement Gradient Based Movements]]
* [[Map distribution|Movement Map distribution]]
* [[Random distribution|Movement Random Distribution]]

[[Back to Processes|Processes]]
