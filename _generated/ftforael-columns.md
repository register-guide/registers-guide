<!-- Generated from schema/registers/ftforael.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [FTFORAEL in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/FTFORAEL%20-%20Fertilitet%20-%20for%C3%A6lder.html)

**More in this guide:** [Family links: check for adoption with FTBARN](family-links.qmd#adoption).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`pnr`](#var-ftforael-pnr)** | character | join key | Personal identifier |
| **[`foraelder_pnr`](#var-ftforael-foraelder_pnr)** | character | join key | Parent's personal identifier |
| [`mor_far`](#var-ftforael-mor_far) | character | code | Whether the parent is the mother or the father |

**Worth knowing about the columns above:**

- []{#var-ftforael-pnr}**`pnr`:** The child's own personnummer, joining back to ftbarn.pnr - not the parent's.
- []{#var-ftforael-foraelder_pnr}**`foraelder_pnr`:** The parent's personnummer, joining to bef.pnr. Which parent (mother or father) is given by mor_far.
- []{#var-ftforael-mor_far}**`mor_far`:** Value codes not given by DST's page (likely something like Mor/Far, not confirmed). Group by pnr and count rows before assuming every child has exactly two: a child with an unknown or unregistered parent has only one row here, for the parent that is known.

<details>
<summary>All other columns (17)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`foed_dag`](#var-ftforael-foed_dag) | date | date | Date of birth |
| `doed_dato` | date | date | Child's date of death |
| `mdoed` | character | code | Death marker (stillborn, died in first year, survived first year, died later) |
| `flerfold` | character | code | Multiple birth (single, twin, triplet, quadruplet) |
| [`adop`](#var-ftforael-adop) | character | code | Adoptive or other non-biological relation to the child |
| [`paritet`](#var-ftforael-paritet) | numeric | value | Mother's delivery number as recorded in MFR |
| `demografisk_paritet` | numeric | value | Child's birth order among live-born siblings |
| `enkelt_paritet` | numeric | value | Child's order among singleton-born siblings |
| `familie_paritet` | numeric | value | Child's order among siblings who survived their first year |
| `medicinsk_paritet` | numeric | value | Mother's delivery number (stillbirths count, a multiple birth counts once) |
| `demografisk_spacing` | numeric | value | Days to the next live-born sibling |
| `enkelt_spacing` | numeric | value | Days to the next singleton-born sibling |
| `familie_spacing` | numeric | value | Days to the next sibling, both surviving their first year |
| `medicinsk_spacing` | numeric | value | Days to the mother's next delivery |
| `cprtjek` | character | code | CPR check |
| `cprtype` | character | code | CPR type |
| `version` | character | value | Module data version |

- []{#var-ftforael-foed_dag}**`foed_dag`:** The child's birth date, not the parent's.
- []{#var-ftforael-adop}**`adop`:** Adoption indicator, by the variable name - not confirmed by any DST description text, and no code values given.
- []{#var-ftforael-paritet}**`paritet`:** A simple sequential birth number for the mother (labelled specifically as "moderens fødsel nummer"), distinct from the four `*_paritet` and four `*_spacing` columns below, which DST does not further define relative to this one or to each other.

</details>

*No published source gives a data type for 20 of these 20 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **FTBARN** (many-to-one).
- `foraelder_pnr` joins to **BEF** (many-to-one).
