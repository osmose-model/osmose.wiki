## Spatial distribution

At each time-step, the spatial distribution of fished is randomly changed based either based on distribution maps or based on random walk processes.

The displacement mode is defined through the `movement.distribution.method.sp#`, whose values are either `random`, `maps` or `gradients`.

* [Random distribution][random]
* [Map distribution][map]
* [Gradient based distribution][gradient]

[random]: https://github.com/osmose-model/osmose/wiki/Random-Distribution
[map]: https://github.com/osmose-model/osmose/wiki/Map-distribution
[gradient]: https://github.com/osmose-model/osmose/wiki/Gradient-Based-movements