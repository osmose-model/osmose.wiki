# Accessibility and catchability matrix

Accessibility and catchability matrix are provided as a CSV file. The first line specifies the name of the predator (either fish species or fishing gear), while the first column specifies the name of the prey (either fish species or biogeochemical forcing).

In accessibility matrix, the size information is provided by appending the `<` character before the upper bound of the class value.

For example, if the predator column is `cod` , the values will be used for all `cod` schools. On the other hand, if the CSV file contains three columns:

| cod \< 0.25 | cod \< 2 | cod |
|-------------|----------|-----|
| 0.25        | 0.5      | 0.7 |

The 0.25 value will be used for `cod` schools smaller than 0.25 cm, the 0.5 value will be used for `cod` schools between 0.25 and 2cm, and the 0.7 value will be used for all the other school size.

In catchability matrix (used for fishing mortality and discards when fisheries are enabled), the predator names are the fishing gears
