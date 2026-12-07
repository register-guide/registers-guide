<!-- Generated from schema/registers/mfrblodm.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRBLODM in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`fk_mfr`](#var-mfrblodm-fk_mfr)** | character | join key |  |

**Worth knowing about the columns above:**

- []{#var-mfrblodm-fk_mfr}**`fk_mfr`:** Foreign key back to MFR, same pattern as MFRHJMFO - not confirmed to match MFR's own cpr_barn specifically.

<details>
<summary>All other columns (3)</summary>

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| `kodetype` | character | code |  |  |
| [`skskode`](#var-mfrblodm-skskode) | character | code |  |  |
| [`blodmaengde`](#var-mfrblodm-blodmaengde) | numeric | value |  | 2009 to 2018 |

- []{#var-mfrblodm-skskode}**`skskode`:** No value set is listed: an open SKS code space restricted to postpartum-bleeding-related codes by this register's own scope, not documented as a specific list anywhere DST publishes.
- []{#var-mfrblodm-blodmaengde}**`blodmaengde`:** Only from 2009, while the rest of the register runs from 1997. The measured blood-loss quantity, by the variable name ("blodmængde" = blood amount). The unit (presumably ml) is not documented in any DST source we have found.

</details>

*No published source gives a data type for 4 of these 4 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `fk_mfr`.

**Joins to other registers:**

- `fk_mfr` joins to **MFR** (many-to-one).
