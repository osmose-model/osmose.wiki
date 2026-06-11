## 3.1. General architecture of the initialisation module

OSMOSE 4.4 includes several routes to define the initial state of focal species at the beginning of a simulation. These routes differ in the way the initial population is described, in the amount of information they require from the user, and in the degree to which the initial state is provided directly or reconstructed from other inputs.

At the broadest level, the initialisation module supports two main types of workflow. In one case, the initial state is provided directly as a school-by-school description. In the other, the initial state is reconstructed first at population level and only later translated into schools. In addition, OSMOSE retains an older seeding-based route in which the model is allowed to generate the initial population dynamically over an initial period.

These methods coexist in OSMOSE 4.4 because they reflect different historical stages in the development of the model and different practical needs. Some methods are more explicit and direct, while others are more practical when the user has standard biological parameterisation and a limited set of observational inputs but no full restart-like initial state.

For clarity, this document distinguishes between the following conceptual methods:

- **Reconstructed population-level initialisation**
- **Direct school-level initialisation**
- **Egg seeding initialisation**

In addition, the current codebase includes a conversion route that derives a population-level initialisation block from restart outputs. This route is best understood as a bridge between school-level and population-level workflows rather than as a fully separate conceptual method.

## 3.2. Distinction between direct initialisation inputs and auxiliary generation procedures

A useful way to understand the initialisation module is to distinguish between the information ultimately consumed by the OSMOSE core simulator (Java) and the procedures used to generate that information.

The OSMOSE core simulator engine requires an explicit initial state from which it can create the schools present at the beginning of the simulation. Depending on the method, this direct initial state takes one of two forms. Either it is supplied as a school-level file, in which each school is already described explicitly, or it is supplied as a population-level parameter block, in which biomass and population structure are specified at class level and schools are created from those aggregate descriptors.

Around these direct initialisation inputs, OSMOSE 4.4 includes auxiliary procedures whose role is to construct the final inputs used at runtime. These procedures do not themselves constitute the initial state. Rather, they are preparation steps. The clearest example is reconstructed population-level initialisation, in which the user provides observational inputs and regular species parameters, and an auxiliary estimation procedure converts that information into the `population.initialization.*` parameters later used by the OSMOSE core simulator.

This distinction is important because many configuration parameters that appear in the initialisation workflow are not read directly by the core simulator when the starting schools are created. Some belong only to the preparatory stage. In practice, confusion often arises when users conflate the data used to reconstruct an initial condition with the initial condition itself. The present document therefore treats the generation procedure and the final initialisation inputs as separate elements of the workflow.

## 3.3. Summary of the implemented methods

### 3.3.1. Reconstructed population-level initialisation

In the reconstructed population-level initialisation, the user does not provide the initial schools directly. Instead, the user provides a set of observational inputs and species parameters from which OSMOSE reconstructs a plausible initial population structure for each focal species. This reconstruction is performed at population level, typically through classes defined over age and size, and is then converted into the `population.initialization.*` parameters. These parameters describe total biomass, biomass allocation among classes, class boundaries, ages, trophic levels, and the number of schools per class. The core simulator then uses this parameter block to create the actual schools at the start of the simulation.

This method is the most suitable default workflow in OSMOSE 4.4 for many practical applications, because it avoids the need for a hand-built restart-like file while remaining more explicit and controllable than seeding.

### 3.3.2. Direct school-level initialisation

In direct school-level initialisation, the user provides an explicit school-by-school description of the initial state through a restart-like netCDF file referenced by `population.initialization.file`. This file contains one record per school and includes, at minimum, the species identity, spatial position, abundance, age, length, weight, and trophic level of each school.

Conceptually, this is the most direct form of initialisation, because the initial schools are already fully specified. It is particularly suitable for restart workflows, coupling applications, or cases in which the user already has a detailed school-level state available from a previous simulation or from an externally generated file.

### 3.3.3. Egg seeding initialisation

Egg seeding initialisation is an older route in which the model begins with ghost spawners whose biomass is specified by species and which release eggs during a preliminary seeding phase. The objective is not to define the final initial state explicitly, but rather to allow OSMOSE to generate a population dynamically over an initial period. The duration of the seeding phase and the seeding biomass by species are provided by configuration parameters.

This method can still be useful in particular situations, but it is not the preferred general workflow for OSMOSE 4.4 because the resulting initial state is obtained only indirectly and may require a longer stabilisation period. Notably, this method is incompatible with an interannual simulation.

### 3.3.4. Restart-derived generation of population-level inputs

The codebase also contains procedures that read restart outputs and convert them into a `population.initialization.*` block. These procedures occupy an intermediate position between direct school-level and reconstructed population-level initialisation. They do not reconstruct the initial state from observational data in the same way as the population-level method, but they do aggregate an explicit school-level state into the parameterised format used by population-level initialisation.

This route is useful when a user wishes to derive a compact population-level initialisation block from an equilibrated or otherwise prepared restart state, for example to simplify subsequent configurations or to transfer an initial state between workflows.

## 3.4. Comparative overview of the methods

The three main initialisation families differ in what they require from the user, what they produce, and what type of question they are best suited to answer.

The reconstructed population-level initialisation requires a standard species parameterisation together with initialisation-relevant observational inputs, such as biomass, yield, and, when available, catch-at-length. It produces a population-level initialisation block, which is then expanded into schools by the core simulation engine. Its main advantage is practical usability: it allows a coherent initial state to be generated without requiring an explicit school file. Its main limitation is that the reconstruction is approximate and depends on the quality and consistency of the supplied biological and observational inputs.

Direct school-level initialisation requires a restart-like netCDF file describing the initial schools explicitly. It produces no intermediate reconstruction, because the file itself is already the direct initial state. Its main advantage is precision and transparency at school level. Its main limitation is that preparing such a file can be technically demanding, especially outside restart or coupling contexts.

Egg seeding initialisation requires only the configuration of a seeding duration and seeding biomasses by species. It does not define the full initial state explicitly, but instead lets the model generate it over time. Its main advantage is conceptual simplicity in some special cases. Its main limitation is that the starting state is highly indirect and may require longer stabilisation before the model reaches a satisfactory demographic structure, but this is not guaranteed.

The restart-derived conversion route is best regarded as a utility workflow. It uses an already available school-level state as its starting point and produces a population-level parameter block that can later be reused. It is therefore especially useful for moving between initialisation representations.

## 3.5. Why reconstructed population-level initialisation is the preferred default

For OSMOSE 4.4, reconstructed population-level initialisation should generally be regarded as the preferred default method. This preference is based less on theoretical elegance than on practical balance.

Compared with direct school-level initialisation, the population-level route is easier to set up in ordinary modelling workflows because it does not require the user to prepare a complete school-by-school initial state file. At the same time, compared with egg seeding, it offers a much more explicit and controllable representation of the starting population. The user can inspect the generated `population.initialization.*` block, verify the reconstructed biomass and demographic structure, and diagnose inconsistencies before running the simulation.

This method also integrates naturally with the regular OSMOSE parameterisation. Most of the biological parameters it uses are already part of the standard model configuration, which reduces duplication and improves internal consistency. Although the current implementation includes patches added to extend the method to more data-poor situations, its overall logic remains well aligned with ordinary OSMOSE parameterisation practice.

For these reasons, reconstructed population-level initialisation provides the most useful compromise between realism, flexibility, and practical usability in the current version of the model.

## 3.6. Common source of confusion: population-level versus school-level initialisation

A recurring difficulty in the use of the OSMOSE initialisation module is the tendency to mix up the representation level of the initial state.

In school-level initialisation, the initial condition is the explicit list of schools. Each school already exists in the input file with its own species, position, abundance, age, length, weight, and trophic level. The file therefore defines the initial state directly.

In population-level initialisation, the initial condition is not a created from a list of schools but a species-level description of the population distributed across classes. The `population.initialization.*` parameters do not identify individual schools in advance. Instead, they describe how much biomass should be placed in each class, what age and trophic level should be associated with that class, and how many schools should be created to represent it. The actual schools that represent the initial state are then generated from this aggregated description by the OSMOSE core simulator.

This distinction is important in its own right, but in OSMOSE 4.4 it is further complicated by the existence of preparatory procedures that generate the population-level block from data or from restart outputs. As a result, users often encounter three different objects in a single workflow:

- observational and biological inputs used to reconstruct a population-level initial state;
- the generated `population.initialization.*` block;
- the schools ultimately created by the simulator.

These are three different representations of the initial state at different stages of the workflow, but the latter are formally the *initial conditions* of the model. The rest of this document is structured precisely to keep them separate: Section 4 focuses on reconstructed population-level initialisation, Section 5 on the other implemented methods, and Section 6 on the user-facing configuration and parameter documentation.

