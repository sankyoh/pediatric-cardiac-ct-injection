# Pediatric cardiac CT analysis

[日本語](README_jpn.md)

Stata code for the 2025 and 2026 statistical-support projects on contrast-injection methods in pediatric cardiac CT. The projects use a common data schema but different exposure definitions; see [CODEBOOK.md](CODEBOOK.md).

## Files

- [regress.do](regress.do): crude and adjusted linear regression for eight outcomes, overall and in weight subgroups (at least 3.8 kg / below 3.8 kg).
- [kappa.do](kappa.do): unweighted, linearly weighted, and quadratically weighted Cohen's kappa for 2D and 3D ratings.
- [CODEBOOK.md](CODEBOOK.md): a simple data dictionary in English.
- [CODEBOOK_jpn.md](CODEBOOK_jpn.md): Japanese version of the data dictionary.
- [README.md](README.md): this English guide.
- [README_jpn.md](README_jpn.md): Japanese translation.
- [LICENSE](LICENSE): MIT License.
- [CITATION.cff](CITATION.cff): citation metadata.
- [.gitignore](.gitignore): limits new Git additions to the reviewed public files.

## Usage

Use Stata 17 or later; no additional packages are required.

1. Prepare a private Stata dataset using the variable names in the codebook. Derived variables must already be present.
2. Select the project in both scripts. The current settings select 2026.

| Project | Input line in `regress.do` | Input setting in `kappa.do` |
| --- | --- | --- |
| 2025 | `use df01, clear` | `local dta "df01.dta"` |
| 2026 | `use df01_260822, clear` | `local dta "df01_260822.dta"` |

3. Set the working directory to the private data directory and run the scripts. Replace the path placeholders below. Save any work in memory first.

```stata
cd "PATH_TO_PRIVATE_DATA"
set more off
set level 95
do "PATH_TO_CODE/regress.do"
do "PATH_TO_CODE/kappa.do"
```

The scripts can be run independently. Results are displayed in Stata; `kappa.do` also writes a log in the working directory. Neither script automatically exports an Excel table.

Patient-level data and data-management code are not included. Keep input data and generated logs out of public uploads. Variable names have been checked against the codebook; the renamed scripts have not been rerun in Stata.

## Citation

- Exact release (`v1.0.0`): [https://doi.org/10.5281/zenodo.22232672](https://doi.org/10.5281/zenodo.22232672)
- All versions: [https://doi.org/10.5281/zenodo.22232671](https://doi.org/10.5281/zenodo.22232671)

License and citation metadata are provided in [LICENSE](LICENSE) and [CITATION.cff](CITATION.cff).

Place these nine files at the repository root. The `.gitignore` rules do not protect manual web uploads, already tracked files, or file contents; check every file before publishing.

