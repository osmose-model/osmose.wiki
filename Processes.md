While running OSMOSE there are multiple different processes that will happen at each time step. Schools may enter into the model from outside of the area, this is called [Incoming Flux][incoming], after any additions from outside the total number of schools that are in egg form, alive or dead are calculated, this is called [School Initialisation][school_init], then all these schools (either eggs or alive), if small enough will feed on Low Trophic Level (LTL) inputs (For example Phytoplankton), this is called [LTL Update][ltl_update], these schools then are allowed to move throughout the space of the model, this is called [Movement][movement]. Once all the schools have entered or left a certain location of the model the processes of [Mortality][mortality], such as starvation, fishing, predation, post-reproduction senescence and finally any additional mortality processes that may be selected. The schools that are left, now that they have either entered, left a spatial area or died go through [Growth][growth] processes, and finally after growth, all mature adults will go through [Reproduction][reproduction] processes. 

![Flowchart of Processes](img/Flowchart_Processes.png)

* [Incoming flux][incoming]
* [School initialisation][school_init]
* [LTL Update][ltl_update]
* [Movement][movement]
* [Mortality][mortality]
* [Growth][growth]
* [Reproduction][reproduction]



[growth]: https://github.com/osmose-model/osmose/wiki/Growth
[incoming]: https://github.com/osmose-model/osmose/wiki/Influx
[school_init]: https://github.com/osmose-model/osmose/wiki/School-Init

[movement]: https://github.com/osmose-model/osmose/wiki/Movement
[ltl_update]: https://github.com/osmose-model/osmose/wiki/LTL-Update

[reproduction]: https://github.com/osmose-model/osmose/wiki/Reproduction
[mortality]: https://github.com/osmose-model/osmose/wiki/Mortality