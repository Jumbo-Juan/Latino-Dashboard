# Mapping U.S. Latinos: Weighted Estimates by Census Division and Region

**Interactive dashboard:** [Mapping U.S. Latinos on Tableau Public](https://public.tableau.com/app/profile/juan.lopez.valderrama/viz/LatinoDash/Dashboard1)
**Tools:** SAS (Base SAS, PROC SURVEYFREQ, ODS OUTPUT, PROC EXPORT) · Tableau Public (dashboard actions, parameters, show/hide containers)
**Author:** Juan Lopez Valderrama

![Page 1: Where Latinos Live](images/page1.png)
![Page 2: Regional Profile](images/page2.png)

## Page 1: Where Latinos Live

**Question:** How are U.S. Latino adults distributed across the nine Census divisions?

**Finding:** About half of U.S. Latino adults live in two divisions: the **Pacific (30.1%)** and **West South Central (23.6%)**, followed by the South Atlantic (15.5%) and Middle Atlantic (10.5%). The weighted survey estimates closely track the Census distribution of the Latino population. New England, West North Central, and East South Central each have fewer than 100 respondents, so their estimates are flagged as less reliable.

## Page 2: Regional Profile

**Question:** How do the characteristics of Latino adults in each Census region compare with the U.S. total?

**How to use:** Pick a characteristic from the dropdown (age, origin, nativity, citizenship, generation, education, income, religion, and more). Click a region on the map to compare it with the U.S. total; click again to return to the default view (South).

**Finding:** Mexican-origin adults are the majority in every region except the Northeast: **76.5%** in the West, **70.0%** in the Midwest, and **57.2%** in the South (U.S.: 59.9%). The Northeast is the most mixed by origin, led by **Puerto Rican (29.8%)**, **Dominican (18.7%)**, and **South American (18.4%)** adults, with Mexican-origin adults at 12.6%. Cuban-origin adults are concentrated in the South (9.7% vs. 4.7% nationally). Northeast Latinos are also more likely to report household incomes under $30,000 (**46.8%** vs. 32.5% nationally), and Western Latinos are less likely to hold a college degree (**13.3%** vs. 17.2%). Age and Catholic affiliation look broadly similar across regions. Cells with fewer than 30 respondents, mostly smaller origin and religious groups in the Midwest and Northeast, are flagged as less reliable.

## Data
Pew Research Center, **2021 National Survey of Latinos** (American Trends Panel Wave 86), n = 3,375 Latino adults.
The raw data are **not included** in this repository. They are available from Pew Research Center: https://www.pewresearch.org/race-ethnicity/dataset/american-trends-panel-wave-86/.

## Methods
- Weighted percentages and 95% confidence intervals estimated with `PROC SURVEYFREQ` using the survey weight `WEIGHT_W86`.
- Results captured with `ODS OUTPUT`, cleaned in a DATA step, and exported to CSV for Tableau.
- Page 1: divisions with fewer than 100 unweighted respondents are flagged (`low_n = 1`).
- Page 2: estimates are by Census region (Northeast, Midwest, South, West). Small regional cells are kept and flagged rather than dropped, so smaller origin groups (for example, Cuban and Dominican) stay visible. Cells with fewer than 30 unweighted respondents are flagged (`low_n = 1`).
- **Limitation:** the public file includes weights but no strata or cluster variables, so confidence intervals are approximate and likely somewhat narrow.

## How to run
1. Download the Pew ATP Wave 86 file and save it as `Raw/ATP W86.sav` in your project folder.
2. In `setup.sas`, change the `%LET root` path to your own project folder. Also update the `%include` path at the top of each program.
3. Run the programs in order:
   - `import.sas`: imports the raw file and saves Pew's value labels
   - `clean.sas`: recodes and cleans variables for all dashboard pages
   - `page1_map.sas`: weighted estimates by division → `div_share.csv`
   - `[page2 program].sas`: weighted estimates by region and characteristic → `[page2 output].csv`

## Files
| File | Purpose |
|---|---|
| `setup.sas` | Shared settings: project path, library, options |
| `import.sas` | Reads the raw Pew file; saves value labels as formats |
| `clean.sas` | Recodes and cleans variables (education, religion, nativity, language, etc.) |
| `page1_map.sas` | Weighted share of Latino adults by Census division; exports CSV |
| `[page2 program].sas` | Weighted regional profile by characteristic, with U.S. totals; exports CSV |
| `state_division_lookup.csv` | State → Census division/region crosswalk used to map divisions and regions |
| `div_share.csv` | Page 1 data: division, n, weighted %, 95% CI, small-sample flag |
| `[page2 output].csv` | Page 2 data: region, characteristic, n, weighted %, 95% CI, small-sample flag |
| `images/` | Dashboard screenshots |

Outputs are aggregated tables only; no respondent-level data is exported.

---
*Pew Research Center bears no responsibility for the analyses or interpretations of the data presented here.*
