<!-- Generated from schema/registers/ftbarn.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [FTBARN in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/FTBARN%20-%20Fertilitet%20-%20b%C3%B8rn.html)

**More in this guide:** [Family links: check for adoption with FTBARN](family-links.qmd#adoption).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`pnr`](#var-ftbarn-pnr)** | character | join key | Personal identifier |
| `foed_dag` | date | date | Date of birth |
| [`levende_eller_doedfoedt`](#var-ftbarn-levende_eller_doedfoedt) | character | code | Live birth or stillbirth |

**Worth knowing about the columns above:**

- []{#var-ftbarn-pnr}**`pnr`:** The child's own personnummer.
- []{#var-ftbarn-levende_eller_doedfoedt}**`levende_eller_doedfoedt`:** DST's variable list for FTBARN gives no value codes for this column, and this guide lists none. Check the values with `count(levende_eller_doedfoedt)` on your own data before filtering on live births or stillbirths.

<details>
<summary>All other columns (31)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `foedaar` | numeric | value | Year of birth |
| [`koen`](#var-ftbarn-koen) | character | code | Sex |
| [`flerfold`](#var-ftbarn-flerfold) | character | code | Multiple birth (single, twin, triplet, quadruplet) |
| [`vaegt_barn`](#var-ftbarn-vaegt_barn) | numeric | value | Birth weight in grams (from MFR) |
| `laengde_barn` | numeric | value | Birth length in cm (from MFR) |
| [`mfr_oplysning`](#var-ftbarn-mfr_oplysning) | character | code | Child found in the Medical Birth Register (MFR) |
| `foedreg_dk` | character | code | Birth registered with a Danish authority code |
| `foedreg_kode` | character | code | Birth registration authority code |
| `foedte_population` | character | code | Population boundary relative to DST's births statistics |
| `inddag` | numeric | value | Child's age in days at first CPR registration |
| [`cprtjek`](#var-ftbarn-cprtjek) | character | code | CPR check |
| `cprtype` | character | code | CPR type |
| [`mor1`](#var-ftbarn-mor1) | character | code | Earliest registered mother |
| [`mor2`](#var-ftbarn-mor2) | character | code | Latest mother, if different from mor1 |
| `mor_alder` | numeric | value | Mother's age |
| `mor_alder_ult` | numeric | value | Mother's age at the end of the year |
| [`mor_foed_adop`](#var-ftbarn-mor_foed_adop) | character | code | Mother's relation to the child (adoptive or other non-biological) |
| `mor_koen` | character | code | Mother's (mor1) sex |
| `mor_vfra` | character | value | Date the current mother became the parent |
| `m_kilde` | character | code | Source of the mor1 information |
| [`far1`](#var-ftbarn-far1) | character | code | Earliest registered father/co-mother |
| `far2` | character | code | Latest father/co-mother, if different from far1 |
| `far_alder` | numeric | value | Father's (far1) age on the child's birthday |
| `far_alder_ult` | numeric | value | Father's (far1) age at the end of the birth year |
| [`far_foed_adop`](#var-ftbarn-far_foed_adop) | character | code | Father's relation to the child (adoptive or other non-biological) |
| `far_koen` | character | code | Father's (far1) sex |
| `far_vfra` | character | value | Date the current father/co-mother became the parent |
| `f_kilde` | character | code | Source of the far1 information |
| `b_kilde` | character | code | Source of the child's data |
| `mdoed` | character | code | Death marker (stillborn, died in first year, survived first year, died later) |
| `version` | character | value | Module data version |

- []{#var-ftbarn-koen}**`koen`:** Not confirmed against either DST's `koen` code list (numeric 1/2/9) or SDS's `mfr_koen` (letters K/M/Ukendt): DST's page for this register gives no value definitions at all, so which encoding this register actually uses is unverified. Check with `table()` on real data before assuming either.
- []{#var-ftbarn-flerfold}**`flerfold`:** 1 single, 2 twin, 3 triplet, 4 quadruplet (DST's TIMES page for flerfold, https://www.dst.dk/da/Statistik/dokumentation/Times/fertilitetsdatabasen/flerfold). DST groups children as one multiple birth if they have the same mother and birth dates less than 30 days apart (births in the MFR) or at most one day apart (other births).
- []{#var-ftbarn-vaegt_barn}**`vaegt_barn`:** -1 likely means not stated, matching mfr_nyfoedte's own vaegt_barn convention, per DST's October 2025 change note - not independently confirmed on this register's own variable-list page.
- []{#var-ftbarn-mfr_oplysning}**`mfr_oplysning`:** The explicit link to the Medical Birth Register: this column is Sundhedsdatastyrelsen's own confirmation that FTBARN draws medical birth detail from MFR, not DST inventing an equivalent independently. Exact meaning of its values is not documented on DST's page.
- []{#var-ftbarn-cprtjek}**`cprtjek`:** Likely a CPR-number validity check, by name analogy to mfr_er_cprnummer_gyldigt - not confirmed to share that code system's values, since DST's page for this register defines neither.
- []{#var-ftbarn-mor1}**`mor1`:** The earliest mother registered for this child. mor1 and mor2 can differ: CRS parental links are sometimes corrected or reassigned after the fact (e.g. following a legal dispute or a data error), and this register keeps both the original and the current answer rather than silently overwriting one with the other.
- []{#var-ftbarn-mor2}**`mor2`:** The current/most recently registered mother. See the note on `mor1`.
- []{#var-ftbarn-mor_foed_adop}**`mor_foed_adop`:** [Codes: [Forælderrelation (MOR_FOED_ADOP, FAR_FOED_ADOP)](#cs-ftbarn-foed_adop).]{.col-codes} Whether the registers point to an adoptive or other non-biological relation between mor1 and the child. Codes 21-23 are a presumed biological relation. It is presumed, and the variable cannot be used to count adoptions. Code 14 is not an adoption: it marks a parent of the other sex than the column. Unknown (99) for children born 2019-2023 in version 2, and other values by mistake in version 1, so check `version`. See: [Family links: check for adoption with FTBARN](family-links.qmd#adoption).
- []{#var-ftbarn-far1}**`far1`:** The earliest father registered for this child. See the note on `mor1` - same pattern, paternal side.
- []{#var-ftbarn-far_foed_adop}**`far_foed_adop`:** [Codes: [Forælderrelation (MOR_FOED_ADOP, FAR_FOED_ADOP)](#cs-ftbarn-foed_adop).]{.col-codes} Whether the registers point to an adoptive or other non-biological relation between far1 and the child. Codes 21-23 are a presumed biological relation. It is presumed, and the variable cannot be used to count adoptions. Code 14 is not an adoption: it marks a parent of the other sex than the column. Unknown (99) for children born 2019-2023 in version 2, and other values by mistake in version 1, so check `version`. See: [Family links: check for adoption with FTBARN](family-links.qmd#adoption).

</details>

*No published source gives a data type for 33 of these 34 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `foed_adop` | `0` Ingen forælder på pladsen, `11` Adoptivrelation iflg. Adoptionsregister, `12` Barn i Adoptionsregister, men adoptivrelationen kan være med anden forælder, `14` Forælder har andet køn (far er kvinde eller mor er mand), `15` Adoptionsmarkering i CPR, `16` Kun mødre: CPR-relation er først gældende fra efter barnet er 30 dage gammelt, `17` Kun mødre: Adoptionsmarkering i tidligere FTDB, `18` Kun mødre til børn født efter 1. januar 1991: Barnet er fødselsregistreret i udlandet, mens mor er bosiddende i DK, `21` Forælder registreret kort efter fødsel, `22` Forælder registreret kort efter fødsel, barnet adopteret efterfølgende, `23` Forælder registreret kort efter fødsel, barnet adopteret efterfølgende, adoption ophævet, `31` Barn er indvandrer, `32` Barn er fødselsregistreret i udlandet, `33` Barn født før 1973, `35` Barn født i udlandet eller før 1973 og efterfølgende adopteret, `39` Øvrige forælderrelationer, `99` Uoplyst |

What these code systems are:

- []{#cs-ftbarn-foed_adop}**`foed_adop`, Forælderrelation (MOR_FOED_ADOP, FAR_FOED_ADOP):** Whether the registers point to an adoptive or other non-biological relation between a child and its first mother (mor1) or first father (far1) in the fertility database. One value set is shared by the mother and father columns. DST groups the codes: 11-18 presumed non-biological, 21-23 presumed biological, 30-39 other (born abroad, born before 1973, or no sign of adoption or early registration). The relation is presumed, since DST says a biological relation can only be determined with a DNA test. The variable cannot be used to count adoptions. In version 2 of the tables for reference years 2019-2023 both columns are set to unknown (99). DST gives that code in the FTBARN register history, not in the value list. The grouping text for the father column gives 1991 instead of 1973 as the cut-off for the group 30-39.

Where these values come from:

- **`foed_adop`:** [DST TIMES documentation: MOR_FOED_ADOP (value set D101500.TXT_FER_FOED_ADOP)](https://www.dst.dk/da/Statistik/dokumentation/Times/fertilitetsdatabasen/mor-foed-adop).

</details>
