<!-- Generated from schema/registers/ftnaevn.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [FTNAEVN in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/FTNAEVN%20-%20Fertilitet%20-%20N%C3%A6vner.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`pnr`** | character | join key | Personal identifier |
| [`aar`](#var-ftnaevn-aar) | numeric | date | Register or census year |

**Worth knowing about the columns above:**

- []{#var-ftnaevn-aar}**`aar`:** Together with pnr this is the row's key: one row per person per year.

<details>
<summary>All other columns (13)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `foed_dag` | date | date | Date of birth |
| [`koen`](#var-ftnaevn-koen) | character | code | Sex |
| [`alder_start`](#var-ftnaevn-alder_start) | numeric | value | Age at the start of the year |
| [`alder_slut`](#var-ftnaevn-alder_slut) | numeric | value | Age at the end of the year |
| [`andel`](#var-ftnaevn-andel) | numeric | value | Share of the fertile age interval lived in the population (percent) |
| [`antal_boern_start`](#var-ftnaevn-antal_boern_start) | numeric | value | Number of children (as mor1/far1) at the start of the year |
| [`antal_boern_slut`](#var-ftnaevn-antal_boern_slut) | numeric | value | Number of children (as mor1/far1) at the end of the year |
| `antal_dage_start` | numeric | value | Days in the population at the start-of-year age |
| `antal_dage_slut` | numeric | value | Days in the population at the end-of-year age |
| [`primo_ultimo`](#var-ftnaevn-primo_ultimo) | character | code | In the population at the start, end or both of the year |
| `cprtjek` | character | code | CPR check |
| `cprtype` | character | code | CPR type |
| `version` | character | value | Module data version |

- []{#var-ftnaevn-koen}**`koen`:** Not confirmed against either DST's `koen` code list (numeric 1/2/9) or SDS's `mfr_koen` (letters K/M/Ukendt) - see the note on `koen` in FTBARN for the same unresolved question.
- []{#var-ftnaevn-alder_start}**`alder_start`:** Age at the start of the reference year, by the variable name.
- []{#var-ftnaevn-alder_slut}**`alder_slut`:** Age at the end of the reference year, by the variable name.
- []{#var-ftnaevn-andel}**`andel`:** The proportion of the year this person spent within the fertile age range - the core denominator quantity this register exists to supply. Exact age bounds for "fertile age" are not given on DST's variable-list page.
- []{#var-ftnaevn-antal_boern_start}**`antal_boern_start`:** Number of children at the start of the reference year, by the variable name.
- []{#var-ftnaevn-antal_boern_slut}**`antal_boern_slut`:** Number of children at the end of the reference year, by the variable name.
- []{#var-ftnaevn-primo_ultimo}**`primo_ultimo`:** "Primo" (start of period) vs "ultimo" (end of period), by the variable name - plausibly an indicator of which of the _START/_SLUT column pairs above a given row's other values line up with, but this is read from the name alone, not confirmed by any DST description text.

</details>

*No published source gives a data type for 15 of these 15 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`, `aar`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).
