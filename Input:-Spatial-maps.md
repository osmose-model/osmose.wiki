### Spatial maps

The spatial dynamics of Osmose (species distribution, fishing dynamics, etc.) can be configured either using CSV or NetCDF files

Each line of the CSV file represents a given latitude, and each column represents a given longitude.

In the CSV file, the land cell must either have negative or `NA` values.

> [!WARNING]
> The land cells (`NA`values), the number of lines (longitudes) and columns (latitudes) must be consistent with the lower trophic level (LTL) forcing file!

<!-- focus species are driven by spatial distribution maps which can vary according to time (year, season or the age of fish). These maps are derived either from observational data (presence/absence data or density maps) or from climate niche models. -->