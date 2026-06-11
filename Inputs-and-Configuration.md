# Input data

The Osmose model requires five main types of input files to be able to run. These files are as follow:

- [Osmose configuration files](https://github.com/osmose-model/osmose/wiki/Inputs-and-Configuration:-Osmose-configuration-files) are plain text files that contain all required Osmose parameters and model set up. These files need to be saved with either a `.csv` or a `.R` extension. 
- [LTL forcings files](https://github.com/osmose-model/osmose/wiki/Inputs-and-Configuration:-LTL-forcings), standing for *low-trophic-level* forcing files. These files consist of NetCDF files (`.nc` extension) containing the biomass of all resource species. 
- [Spatial maps](https://github.com/osmose-model/osmose/wiki/Inputs-and-Configuration:-Spatial-maps) concern the spatial distributions of any studied activities (e.g. MPAs, fishing gears) and/or species in a given studied domain area over a time period. These files are presented as NetCDF or CSV files.
- [Accessibility and/or catchability matrix](https://github.com/osmose-model/osmose/wiki/Inputs-and-Configuration:-Accessibility-and-catchability-matrix) are binary or probabilistic matrices describing either all trophic links between predators and preys species relative to their traits and niche overlaps in the water column, or fish accessibility to fisheries relative to the gear type. These files need to be saved as `.csv` format.
- [Time-series](https://github.com/osmose-model/osmose/wiki/Inputs-and-Configuration:-Time-series) of any important parameter or process (such as reproduction or fishing seasonality, etc.) saved as `.csv` files.
