<!-- Generated from schema/registers/mfraccre.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRACCRE in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`fk_mfr`](#var-mfraccre-fk_mfr)** | character | join key |  |

**Worth knowing about the columns above:**

- []{#var-mfraccre-fk_mfr}**`fk_mfr`:** By its name, a foreign key back to mfr.yaml, the same pattern as mfrhjmfo.yaml's own fk_mfr - not confirmed to match the same column on mfr's side (assumed cpr_barn).

<details>
<summary>All other columns (2)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`kodetype`](#var-mfraccre-kodetype) | character | code |  |
| [`skskode`](#var-mfraccre-skskode) | character | code |  |

- []{#var-mfraccre-kodetype}**`kodetype`:** Type of the skskode value on this row (e.g. diagnosis vs procedure), by the variable name. No values documented anywhere DST publishes.
- []{#var-mfraccre-skskode}**`skskode`:** No `code_system` attached: an open SKS code space restricted (by the register's own name and its correspondence to mfr.yaml's markoer_accreta) to codes relevant to placenta accreta (abnormal placental attachment), but the exact restriction is not documented by DST - same reasoning as mfr_nyfoedte.yaml's Kejsersnit column.

</details>

*No published source gives a data type for 3 of these 3 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `fk_mfr`.

**Joins to other registers:**

- `fk_mfr` joins to **MFR** (many-to-one).
