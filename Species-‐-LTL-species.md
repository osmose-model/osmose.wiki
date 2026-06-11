## LTL species

Secondly, the modelled system is driven by prey fields which are not explicitly represented as focus species in OSMOSE. For example, biomass fields of phytoplankton and zooplankton varying in space and time are typical input to OSMOSE. In the different OSMOSE applications, these prey fields were usually produced from coupled hydrodynamic and biogeochemical (BGC) models such as ROMS-NPZD<sup>[1](#myfootnote1)</sup>, ROMS-PISCES<sup>[2](#myfootnote2)</sup>, NEMOMed-ECO3M <sup>[1](#myfootnote3)</sup> or are derived from observational data <sup>[4](#myfootnote4),[5](#myfootnote5)</sup>. Benthic resources can also drive the dynamics of the system as in <sup>[3](#myfootnote3)</sup>.

LTL species are defined when`species.type.spX` is equal to `resources`. They are defined by using the following parameters:

Since Osmose 4.3.0, plankton groups are defined using the same parameters, except that they have different names.

| Parameter                       | Description                                                              |                           |
|---------------------------------|--------------------------------------------------------------------------|---------------------------|
| species.name.sp#                | Name of the plankton group.                                              |                           |
| species.TL.sp#                  | Trophic level of the plankton group.                                     |                           |
| species.size.min.sp#            | Minimum size of the organisms in the plankton group (centimeters).       |                           |
| species.size.max.sp#            | Maximum size of the organisms in the plankton group (centimeters).       |                           |
| species.accessibility2fish.sp#  | Fraction of the plankton biomass that is accessible to the fish          | ranging from zero to one. |
| species.file.sp#                | The name or pattern of the NetCDF file where the LTL variable is located |                           |
| species.biomass.nsteps.year.sp# | The number of time-steps per year in the LTL file (12 for monthly data   | 24 for bi-monthly data)   |

---

<a name="myfootnote1">1</a>: M. Travers-Trolet, Y-J. Shin, and J. Field, “An end-to-end coupled model ROMS-n2p2z2d2-OSMOSE of the southern benguela foodweb: parameterisation, calibration and pattern-oriented validation,” African journal of marine science, vol. 36, iss. 1, p. 11{–}29, 2014.

<a name="myfootnote2">2</a>: R. Oliveros-Ramos, “End–to–end modelling for an ecosystem approach to fisheries in the northern humboldt current ecosystem,” phd Master Thesis, 2014.

<a name="myfootnote3">3</a>: G. Halouani, F. Lasram, Y. Shin, L. Velez, P. Verley, T. Hattab, R. Oliveros-Ramos, F. Diaz, F. Ménard, M. Baklouti, A. Guyennon, R. Ms, and F. Le Loc{’}h, “Modelling food web structure using an end-to-end approach in the coastal ecosystem of the gulf of gabes (tunisia),” Ecological modelling, vol. 339, pp. 45-57, 2016.

<a name="myfootnote4">4</a>: A. Grüss, M. J. Schirripa, D. Chagaris, M. Drexler, J. Simons, P. Verley, Y. Shin, M. Karnauskas, R. Oliveros-Ramos, and C. H. Ainsworth, “Evaluation of the trophic structure of the west florida shelf in the 2000s using the ecosystem model osmose,” Journal of marine systems, vol. 144, pp. 30-47, 2015.

<a name="myfootnote5">5</a>: C. Fu, I. R. Perry, Y. Shin, J. Schweigert, and H. Liu, “An ecosystem modelling framework for incorporating climate regime shifts into fisheries management,” Progress in oceanography, vol. 115, p. 53{–}64, 2013.