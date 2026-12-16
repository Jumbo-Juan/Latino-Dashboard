# Latino-Dashboard
# Where U.S. Latino Adults Live: Weighted Estimates by Census Division

**Interactive dashboard:** [LatinoDash on Tableau Public](https://public.tableau.com/app/profile/juan.lopez.valderrama/viz/LatinoDash/Dashboard1)
**Tools:** SAS (Base SAS, PROC SURVEYFREQ, ODS OUTPUT, PROC EXPORT) · Tableau Public
**Author:** Juan Lopez Valderrama

## Question
How are U.S. Latino adults distributed across the nine Census divisions?

## Finding
About half of U.S. Latino adults live in two divisions: the **Pacific (30.1%)** and **West South Central (23.6%)**, followed by the South Atlantic (15.5%) and Middle Atlantic (10.5%). The weighted survey estimates closely track the Census distribution of the Latino population. New England, West North Central, and East South Central each have fewer than 100 respondents, so their estimates are flagged as less reliable.

## Data
Pew Research Center, **2021 National Survey of Latinos** (American Trends Panel Wave 86), n = 3,375 Latino adults.
The raw data are **not included** in this repository. They are available from Pew Research Center: https://www.pewresearch.org/race-ethnicity/dataset/american-trends-panel-wave-86/.

## Methods
- Weighted percentages and 95% confidence intervals estimated with `PROC SURVEYFREQ` using the survey weight `WEIGHT_W86`.
- Results captured with `ODS OUTPUT`, cleaned in a DATA step, and exported to CSV for Tableau.
- Divisions with fewer than 100 unweighted respondents are flagged (`low_n = 1`).
- **Limitation:** the public file includes weights but no strata or cluster variables, so confidence intervals are approximate and likely somewhat narrow.

## How to run
1. Download the Pew ATP Wave 86 file and save it as `Raw/ATP W86.sav` in your project folder.
2. In `setup.sas`, change the `%LET root` path to your own project folder. Also update the `%include` path at the top of each program.
3. Run the programs in order:
   - `import.sas`: imports the raw file and saves Pew's value labels
   - `clean.sas`: recodes and cleans variables for all dashboard pages
   - `page1_map.sas`: weighted estimates by division → `div_share.csv`

## Files
| File | Purpose |
|---|---|
| `setup.sas` | Shared settings: project path, library, options |
| `import.sas` | Reads the raw Pew file; saves value labels as formats |
| `clean.sas` | Recodes and cleans variables (education, religion, nativity, language, etc.) |
| `page1_map.sas` | Weighted share of Latino adults by Census division; exports CSV |
| `state_division_lookup.csv` | State → Census division/region crosswalk used to map divisions |
| `div_share.csv` | Dashboard data: division, n, weighted %, 95% CI, small-sample flag |

## Next
Page 2 will profile Latino adults by Census region (origin, nativity, citizenship, age, religion).

---
*Pew Research Center bears no responsibility for the analyses or interpretations of the data presented here.*
