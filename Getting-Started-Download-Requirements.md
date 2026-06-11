[(Back to Getting Started)](https://github.com/osmose-model/osmose/wiki/Getting-Started)


In this section you will find the list of software and libraries that are required to access the full capabilities of the Osmose model.

## Download Java

Since the Osmose numerical core is coded in Java you will need to download a version of this, but first let us clarify some of the acronyms related to the Java technologies.

### Definitions

-   `JVM`: Java Virtual Machine. This is a set of software programs that interprets the Java byte code.

-   `JRE`: Java Runtime Environment. This is a kit distributed by Sun for running Java programs. A `JRE` provides a `JVM` and some basic Java libraries. **A JRE is required to run Osmose**.

-   `JDK` or `SDK`: Java (or Software) Development Kit used by the programmer. It provides a `JRE`, a compiler, useful programs, examples and the source of the API (Application Programming Interface: some standard libraries). **A JDK is required if the precompiled Java binaries are not used**

### Download Suggestions

We strongly recommend the OpenJDK suite, available from <https://jdk.java.net/> :

-   Download the archive file (`.tar.gz` for `.zip` extension).
-   Extract the files to a dedicated folder.
-   Set the `JAVA_HOME` environment variable to the location of the Java folder.

>[!TIP]
> To find out how to set environment variables in Windows, click <a href=https://docs.oracle.com/en/database/oracle/machine-learning/oml4r/1.5.1/oread/creating-and-modifying-environment-variables-on-windows.html#GUID-DD6F9982-60D5-48F6-8270-A27EC53807D0>here</a>. For Linux/Mac Os users, click <a href=https://www.serverlab.ca/tutorials/linux/administration-linux/how-to-set-environment-variables-in-linux/>here</a>

> [!WARNING]
> The OpenJDK version must be at least 8


## Installing NetCDF library

As Osmose makes extensive use of NetCDF files, the NetCDF4 library must be installed.

### Mac Os X

To install the library on a Mac OS system, open a terminal and type:

``` bash
sudo port install netcdf4
```

### Linux

To install the library on a Linux system, open a terminal and type:

``` bash
sudo apt install netcdf4
```

### Windows

Download and install the NetCDF library from the [Unidata website](https://www.unidata.ucar.edu/software/netcdf/docs/winbin.html). Select the `netCDFX.Y.Z-NC4-DAP-64.exe` install.

> [!WARNING]
> Ensure that the NetCDF binaries are added to the PATH environment variable.

## Download R

The Osmose Java core is embedded in an Osmose R package, which allows pre-processing, calibration, execution and post-processing of Osmose configurations. It is strongly recommended to install R to take advantage of the features provided by the R package.

Download instructions for R are available for [Windows](https://cran.r-project.org/bin/windows/base/), [Linux](https://cran.r-project.org/bin/linux/ubuntu/README.html) and [Mac Os X](https://cran.r-project.org/bin/macosx/).

It is also recommended that you install the RStudio GUI (<https://rstudio.com/>).

> [!NOTE]
> If you do not intend to use the R package, you can skip this part.

## Installing R libraries

To install the Osmose package, R libraries are required (see the `DESCRIPTION` file). These libraries can be installed by typing from an R console:

``` r
install.packages(c("calibrar", "knitr", "ncdf4", "rlist",
                   "rmarkdown", "stringr", "fields",
                   "R.utils"))
```

[(Back to Getting Started)](https://github.com/osmose-model/osmose/wiki/Getting-Started)