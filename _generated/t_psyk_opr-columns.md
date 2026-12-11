<!-- Generated from schema/registers/t_psyk_opr.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [T_PSYK_OPR in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/PSYK_OPR%20-%20Landspatientregistret%20psykiatri%20-%20operationer%20efter%20ICD8%20klassifikationen.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| [`c_opr`](#var-t_psyk_opr-c_opr) | character | code | Operation code |

**Worth knowing about the columns above:**

- []{#var-t_psyk_opr-c_opr}**`c_opr`:** ICD8-era operation code, not comparable to T_PSYK_SKSOPR's SKS codes without a crosswalk.

<details>
<summary>All other columns (3)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`c_komb`](#var-t_psyk_opr-c_komb) | character | code | Combination code |
| `c_oafd` | character | code | Operating department |
| `c_osgh` | character | code | Operating hospital |

- []{#var-t_psyk_opr-c_komb}**`c_komb`:** Same bare label as `c_komb` in LPR_OPR - DST does not define what is being combined.

</details>

*No published source gives a data type for 5 of these 5 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).
