# Hardware-Efficient Approximation of Bivariate Functions Using Adaptive Segmentation and Coefficient Refinement

This repository contains the experimental code associated with the research paper **“Hardware-Efficient Approximation of Bivariate Functions Using Adaptive Segmentation and Coefficient Refinement.”**

The work investigates hardware-efficient approximation of bivariate functions, focusing on adaptive domain segmentation and coefficient refinement to balance numerical accuracy and implementation cost.

## Overview

The repository organizes the experiments into comparisons of approximation models, two-dimensional methods, and component-wise implementations of complex functions.

The key research themes are:

- **Adaptive segmentation:** partitioning bivariate input domains according to approximation requirements.
- **Coefficient refinement:** improving the coefficients used by local approximations.
- **Approximation comparison:** evaluating affine and bilinear approximation under different output-precision settings.
- **Hardware-oriented evaluation:** studying approximation accuracy alongside implementation-related costs.

## Repository Structure

The following structure reflects the naming conventions adopted for the experiments. Please adjust the tree if the final uploaded directory hierarchy differs.

```text
.
├── approximation_comparison/
│   ├── 8bit_output_precision/
│   │   ├── affine/
│   │   │   ├── atan2/
│   │   │   ├── cbrt_x3_y3/
│   │   │   ├── inv_sqrt_x2_y2/
│   │   │   ├── sinpi_x_sqrt_y/
│   │   │   ├── sinpi_xy/
│   │   │   ├── sqrt_x2_y2/
│   │   │   ├── x2_y3/
│   │   │   └── xy_over_sqrt_x2_y2/
│   │   └── bilinear/
│   └── 10bit_output_precision/
│       ├── affine/
│       └── bilinear/
├── 2d_method_comparison/
│   ├── exp_x_sinpi_y/
│   └── x_over_x2_y2/
└── complex_functions/
    ├── imag_ln/
    ├── imag_reciprocal/
    ├── imag_sqrt/
    ├── real_ln/
    ├── real_reciprocal/
    └── real_sqrt/
```

**Directory note:** The function folders shown under `8bit_output_precision/affine/` are representative of the naming scheme; equivalent folders should only be added elsewhere if those implementations exist. The `complex_functions/` location is a recommended organization, rather than a verified relocation of existing files.

## Approximation Comparison

The `approximation_comparison/` directory groups experiments by target **output precision** (8-bit or 10-bit) and approximation model (`affine` or `bilinear`).

The following function names are used for representative experiments:

| Directory | Target function |
| --- | --- |
| `atan2` | \(\operatorname{atan2}(x,y)\) |
| `cbrt_x3_y3` | \(\sqrt[3]{x^3+y^3}\) |
| `inv_sqrt_x2_y2` | \(\frac{1}{\sqrt{x^2+y^2}}\) |
| `sinpi_x_sqrt_y` | \(\sin(\pi x)\sqrt{y}\) |
| `sinpi_xy` | \(\sin(\pi xy)\) |
| `sqrt_x2_y2` | \(\sqrt{x^2+y^2}\) |
| `x2_y3` | \(x^2y^3\) |
| `xy_over_sqrt_x2_y2` | \(\frac{xy}{\sqrt{x^2+y^2}}\) |

The argument convention for `atan2`, valid input domains, and exact numeric formats should be checked in the corresponding implementations.

## 2D Method Comparison

The `2d_method_comparison/` directory contains comparison experiments for the following bivariate functions:

| Directory | Target function |
| --- | --- |
| `exp_x_sinpi_y` | \(e^x\sin(\pi y)\) |
| `x_over_x2_y2` | \(\frac{x}{x^2+y^2}\) |

To make results comparable, use consistent numerical formats, input domains, and accuracy criteria when evaluating different implementations.

## Complex-Function Components

Experiments for complex-valued functions are organized by operation and output component:

| Operation | Real component | Imaginary component |
| --- | --- | --- |
| Square root | `real_sqrt/` | `imag_sqrt/` |
| Reciprocal | `real_reciprocal/` | `imag_reciprocal/` |
| Natural logarithm | `real_ln/` | `imag_ln/` |

The applicable branches, domains, and numerical conventions should be specified in the source code or experiment documentation.

## Reproducibility

Detailed installation and execution instructions will be added after the final experiment entry points and dependencies are confirmed.

For each experiment, we recommend recording:

1. Software requirements and version numbers.
2. The exact command or script used to generate the results.
3. The input domain and test or error-verification procedure.
4. The target output precision and fixed-point arithmetic settings.
5. The segmentation configuration and approximation model.
6. The coefficient-generation and refinement settings.
7. Error metrics and hardware evaluation conditions, where applicable.

No generic execution command is provided here because the actual entry-point filenames have not yet been verified.

## Naming Conventions

Directories use lowercase `snake_case` names. Common elements include:

- `exp`, `sqrt`, `cbrt`, `ln`: mathematical operations.
- `over`: division in a formula.
- `real`, `imag`: real and imaginary components.
- `x2`, `y3`: powers of variables.

The same target function should use a consistent name across experiments.

## Citation

If this repository supports your research, please cite:

**“Hardware-Efficient Approximation of Bivariate Functions Using Adaptive Segmentation and Coefficient Refinement.”**

Author information, venue, publication year, DOI, and a BibTeX citation will be added after publication details are confirmed.

## License

No license is specified in this README. Add a `LICENSE` file to define permissions for reuse and redistribution.
