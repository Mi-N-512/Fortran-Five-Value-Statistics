# Fortran Five-Value Statistics

A fixed-form Fortran program that reads exactly five real values and reports their mode, arithmetic mean, and median. Separate subprograms handle input and each statistical calculation.

The mode is the first value with the highest frequency. If every value is unique, the first input value is returned as the mode.

## Requirements

GNU Fortran (`gfortran`) or another compiler that supports fixed-form Fortran.

## Build and run

```sh
gfortran -ffixed-form five_value_statistics.f -o five_value_statistics
./five_value_statistics < sample_input.txt
```

For the sample values `4, 2, 4, 1, 9`, the mode is `4`, the mean is `4`, and the median is `4`.
