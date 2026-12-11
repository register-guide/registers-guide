<!-- Generated from schema/registers/lpr_bes.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_BES in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_BES%20-%20Landspatientregistret%20-%20ambulante%20bes%C3%B8gsdatoer.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| `d_ambdto` | date | date | Date of outpatient visit |

*No published source gives a data type for 2 of these 2 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).
