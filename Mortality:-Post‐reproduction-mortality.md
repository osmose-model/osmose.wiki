# Post-reproduction mortality

## Description

The post-reproduction mortality applies to species for which the `species.reproduction.strategy.spX` parameter is set to `semelparous`.

For those species, a parameter specifies the post-spawning survival time (in years).

When the school reaches this post-spawning survival time (`species.reproduction.postspawning.survivaltime.spX` parameter, in years), all the individuals in the school die.

## Use cases

* Semelparous cephalopods (e.g. jumbo flying squid, other ommastrephid squids) that survive some time after spawning but do not spawn again.
* Other quasi-semelparous species (some salmonids, etc.) where a short post-spawning survival period is ecologically realistic.

This feature will make OSMOSE more flexible and biologically realistic, allowing explicit control of **when** semelparous individuals die after spawning, while cleanly separating `"post-reproduction"` mortality from other sources.