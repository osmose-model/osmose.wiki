# Accessibility and catchability matrix

Accessibility and catchability matrix are provided as a CSV file. The first line specifies the name of the predator (either fish species or fishing gear), while the first column specifies the name of the prey (either fish species or biogeochemical forcing).

In accessibility matrix, the size information is provided by appending the `<` character before the upper bound of the class value.

For example, if the predator column is `cod`, the accessibility of the prey (e.g. `atlantic herring`) will be used for all `cod` schools. On the other hand, if the CSV file contains three columns:

|                  | cod \< 0.25 | cod \< 2 | cod |
|------------------|-------------|----------|-----|
| atlantic herring | 0.25        | 0.5      | 0.7 |

The accessibility of the `atlantic herring` prey by the `cod` will be 0.25 for `cod` schools smaller than 0.25 cm, 0.5 for `cod` schools between 0.25 and 2cm, and 0.7 for all the other school size.

In catchability matrix (used for fishing mortality and discards when fisheries are enabled), the predator names are the fishing gears
