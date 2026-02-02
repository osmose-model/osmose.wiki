# Input data

The Osmose model requires different types of input files to be able to run. These forcing files are described as follow:

- [Osmose configuration files](https://github.com/osmose-model/osmose/wiki/Input:-Osmose-configuration-files) are plain text files that contain all required Osmose parameters and model set up. These files need to be saved into either a `.csv` or a `.R` extension. 
- [LTL forcings files](https://github.com/osmose-model/osmose/wiki/Input:-LTL-forcings), standing for *low-trophic-level* forcing files. These files consist of NetCDF files (`.nc` extension) containing the biomass of all resource species. 
- [Spatial maps](https://github.com/osmose-model/osmose/wiki/Input:-Spatial-maps) concern the spatial distributions of any studied objects (e.g. MPAs, fishing gears) and/or species in a given studied domain area over a time period. These files are presented as NETCDF or CSV files.
- [Accessibility and/or catchability matrix](https://github.com/osmose-model/osmose/wiki/Input:-Accessibility-and-catchability-matrix) are binary or probabilistic matrices describing either all trophic links between predators and preys species relative to their traits and niche overlaps in the water column, or fish accessibility to fisheries relative to their gear. These files need to be saved into CSV files.
- [Time-series](https://github.com/osmose-model/osmose/wiki/Input:-Time-series) of any important parameter or process (such as reproduction or fishing seasonality, etc.) saved into `.csv` format.
