<!-- Generated from schema/registers/mfrgkmpl.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRGKMPL in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`fk_mfr`](#var-mfrgkmpl-fk_mfr)** | character | join key |  |

**Worth knowing about the columns above:**

- []{#var-mfrgkmpl-fk_mfr}**`fk_mfr`:** By its name, a foreign key back to MFR, the same pattern as `fk_mfr` in MFRHJMFO - not confirmed to match the same column on MFR's side (assumed cpr_barn).

<details>
<summary>All other columns (2)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`kodetype`](#var-mfrgkmpl-kodetype) | character | code |  |
| [`skskode`](#var-mfrgkmpl-skskode) | character | code |  |

- []{#var-mfrgkmpl-kodetype}**`kodetype`:** Type of the skskode value on this row (e.g. diagnosis vs procedure), by the variable name. No values documented anywhere DST publishes.
- []{#var-mfrgkmpl-skskode}**`skskode`:** No value set is listed: these are codes from the open SKS catalogue, restricted (going by the register's name and its match to `markoer_graviditetskomplikatio` in MFR) to codes relevant to pregnancy complications, but DST does not document the exact restriction. Same reasoning as the note on `kejsersnit` in MFR_NYFOEDTE.

</details>

*No published source gives a data type for 3 of these 3 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `fk_mfr`.

**Joins to other registers:**

- `fk_mfr` joins to **MFR** (many-to-one).
