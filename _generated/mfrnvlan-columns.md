<!-- Generated from schema/registers/mfrnvlan.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRNVLAN in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`fk_mfr`](#var-mfrnvlan-fk_mfr)** | character | join key |  |

**Worth knowing about the columns above:**

- []{#var-mfrnvlan-fk_mfr}**`fk_mfr`:** Foreign key back to MFR, same pattern as MFRHJMFO - not confirmed to match MFR's own cpr_barn specifically.

<details>
<summary>All other columns (5)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `kodetype` | character | code |  |
| [`skskode`](#var-mfrnvlan-skskode) | character | code |  |
| [`tillaegskode`](#var-mfrnvlan-tillaegskode) | character | code |  |
| [`ph_vaerdi`](#var-mfrnvlan-ph_vaerdi) | numeric | value |  |
| [`base_excess`](#var-mfrnvlan-base_excess) | numeric | value |  |

- []{#var-mfrnvlan-skskode}**`skskode`:** No value set is listed: an open SKS code space restricted to cord-blood-analysis-related codes by this register's own scope, not documented as a specific list anywhere DST publishes.
- []{#var-mfrnvlan-tillaegskode}**`tillaegskode`:** An SKS add-on code to skskode, by the variable name (tillæg = addition) - the same +-type concept as the `mfr_diagnose_type` code system's add-on codes, not confirmed to share that exact mechanism.
- []{#var-mfrnvlan-ph_vaerdi}**`ph_vaerdi`:** Cord blood pH value, by the variable name.
- []{#var-mfrnvlan-base_excess}**`base_excess`:** A standard blood-gas measurement, alongside ph_vaerdi for interpreting cord blood acid-base status.

</details>

*No published source gives a data type for 6 of these 6 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `fk_mfr`.

**Joins to other registers:**

- `fk_mfr` joins to **MFR** (many-to-one).
