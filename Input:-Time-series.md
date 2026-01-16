# Time series

## Time series

Time series are provided in CSV files that contain two columns and a header. The first column contains the time value, which are not used by Osmose. The second column contains the values that will be used. Below is an example of CSV time series:

| Time       	| Value |
|---------------|-------|
| 0           	| 0.05  |
| 0.083333336	| 0.15  |
| 0.16666667	| 0.15  |
| 0.25	        | 0.15  |
| 0.33333334	| 0.05  |
| 0.41666666	| 0     |
| 0.5	        | 0     |
| 0.5833333	    | 0     |
| 0.6666667	    | 0     |
| 0.75	        | 0     |
| 0.8333333	    | 0     |
| 0.9166667	    | 0     |

: Example of time series CSV file {.striped .hover}

If the number of values is less than the total number of simulation time steps, the same values will be repeated over and over. For example, in a 100 year simulation with a bi-monthly time-step (24 time steps per year), the user can either provide 2400 values (one value per time step) or 24 values (the same values will be used 100 times).

## By class time series
