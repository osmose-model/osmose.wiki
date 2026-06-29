# Getting Started

This page helps new users install OSMOSE, prepare the required software environment, run a first simulation, and identify the next pages to read depending on their needs.

OSMOSE can be used in different ways. Some users only need to run an existing configuration, while others need to prepare input files, modify model parameters, use the OSMOSE R package, run simulations on an HPC cluster, or contribute to the code. The pages below are organised to support these different entry points.

## What this page covers

The Getting Started page provides guidance on:

* software requirements, including Java/JDK and R;
* installing OSMOSE;
* installing and using the OSMOSE R package;
* running OSMOSE from a local computer;
* running OSMOSE on Datarmor or another HPC system;
* understanding where input files are described;
* finding release notes and information on parameter-name changes.

## Contents

* [[Download Requirements|Getting Started Software Requirements]]
  Lists the software required to install and run OSMOSE, including the supported Java/JDK and R versions.

* [[Install OSMOSE|Getting Started Installing OSMOSE]]
  Explains how to install OSMOSE and check that the installation works.

* [[Install OSMOSE R Package|Getting Started Installing OSMOSE R Package]]
  Explains how to install the OSMOSE R package, including the recommended use of `pak`, `remotes` or `devtools`, and links to the pkgdown documentation.

* [[Running OSMOSE|Getting Started Running a First Simulation]]
  Explains how to run OSMOSE with an existing configuration.

* [[Using OSMOSE on HPC Systems|Getting Started HPC Overview]]
  Gives a generic introduction to running OSMOSE on high-performance computing systems.

* [[Installing OSMOSE on Datarmor|Getting Started Running OSMOSE on Datarmor]] Datarmor is the [IFREMER](https://www.ifremer.fr/fr/infrastructures-de-recherche/le-centre-datarmor) high-performance computing system. Provides specific instructions for installing and running OSMOSE on Datarmor.

* [[OSMOSE Inputs|Inputs and Configurations-and-Configuration]]
  Describes the main OSMOSE input files, including configuration files, spatial maps, LTL forcings, accessibility and catchability matrices, and time series.

* [[Updating an OSMOSE configuration|Getting Started Updating a Configuration]]
  Describes the main OSMOSE input files, including configuration files, spatial maps, LTL forcings, accessibility and catchability matrices, and time series.

* [[Release Notes]]
  Lists changes between OSMOSE versions. Users updating old configurations should check the release notes, especially changes related to parameter naming.

## Recommended reading order

### New users running an existing configuration

Start here if you want to install OSMOSE and run an already prepared configuration.

1. [[Download Requirements|Getting Started Software Requirements]]
2. [[Install OSMOSE|Getting Started Installing OSMOSE]]
3. [[Running OSMOSE|Getting Started Running OSMOSE]]
4. [[Inputs and Configurations-and-Configuration]]

### Users preparing or modifying a configuration

Start here if you need to understand input files, update parameters, or adapt a configuration to a new case study.

1. [[Download Requirements|Getting Started Software Requirements]]
2. [[Inputs and Configurations-and-Configuration]]
3. [[Running OSMOSE|Getting Started Running OSMOSE]]
4. [[Release Notes]]

When updating an old configuration, check the release notes for changes in parameter names and configuration syntax.

### Users working with the OSMOSE R package

Start here if you want to use R tools to prepare inputs, run workflows, analyse outputs, or interact with OSMOSE from R.

1. [[Download Requirements|Getting Started Software Requirements]]
2. [[Install OSMOSE R Package|Getting Started Installing OSMOSE R Package]]
3. OSMOSE R package pkgdown documentation
4. [[Inputs and Configurations-and-Configuration]]
5. [[Running OSMOSE|Getting Started Running OSMOSE]]

The R package installation page should describe the recommended installation method and alternatives using `pak`, `remotes` and `devtools`.

### Users running OSMOSE on HPC systems

Start here if you want to run OSMOSE on Datarmor or another computing cluster.

1. [[Download Requirements|Getting Started Software Requirements]]
2. [[HPC Overview|Getting Started HPC Overview]]
3. [[Datarmor Install|Getting Started Running OSMOSE on Datarmor]]
4. [[Running OSMOSE|Getting Started Running OSMOSE]]

The HPC overview gives general concepts that apply to many clusters. The Datarmor page gives specific instructions for the Datarmor environment.

### Developers and advanced users

Start here if you plan to modify the code, test development versions, or contribute to OSMOSE.

1. [[Download Requirements|Getting Started Software Requirements]]
2. [[Install OSMOSE|Getting Started Installing OSMOSE]]
3. [[Install OSMOSE R Package|Getting Started Installing OSMOSE R Package]]
4. [[Release Notes]]
5. Developer documentation

Developers should pay particular attention to Java/JDK and R version requirements, package installation tools, and changes in parameter naming between versions.

## Notes for maintainers

This page is a navigation page. It should stay short and should not duplicate detailed installation instructions.

Detailed information should be maintained in the corresponding pages:

* software versions in [[Download Requirements|Getting Started Software Requirements]];
* Java installation and OSMOSE installation in [[Install OSMOSE|Getting Started Installing OSMOSE]];
* R package installation and pkgdown links in [[Install OSMOSE R Package|Getting Started Installing OSMOSE R Package]];
* cluster-specific instructions in [[Datarmor Install|Getting Started Running OSMOSE on Datarmor]];
* general HPC concepts in [[HPC Overview|Getting Started HPC Overview]];
* parameter-name changes in [[Release Notes]].