# Input data

The Osmose model requires five main types of input files to be able to run. These files are as follow:

- [[Osmose configuration files|Inputs and Configuration Configuration Files]] are plain text files that contain all required Osmose parameters and model set up. These files need to be saved with either a `.csv` or a `.R` extension.
- [[LTL forcing files|Inputs and Configuration Resource Forcing]], standing for *low-trophic-level* forcing files. These files consist of NetCDF files (`.nc` extension) containing the biomass of all resource species.
- [[Species distribution maps|Inputs and Configuration Species Distribution Maps]] concern the spatial distributions of species in a given studied domain area over a time period. These files are presented as NetCDF or CSV files.
- [[Accessibility and catchability matrices|Inputs and Configuration Accessibility Matrices]] are binary or probabilistic matrices describing either trophic links between predator and prey species relative to their traits and niche overlaps in the water column, or fish accessibility to fisheries relative to the gear type. These files need to be saved in `.csv` format.
- [[Time series|Inputs and Configuration Time Series]] of any important parameter or process, such as reproduction or fishing seasonality, saved as `.csv` files.