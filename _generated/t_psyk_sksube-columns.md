<!-- Generated from schema/registers/t_psyk_sksube.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [T_PSYK_SKSUBE in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/PSYK_SKSUBE%20-%20Landspatientregistret%20psykiatri%20-%20oplysninger%20om%20unders%C3%B8gelser.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| [`c_opr`](#var-t_psyk_sksube-c_opr) | character | code | Procedure code |

**Worth knowing about the columns above:**

- []{#var-t_psyk_sksube-c_opr}**`c_opr`:** [Codes: [SKS procedure codes](#cs-t_psyk_sksube-sks).]{.col-codes}

<details>
<summary>All other columns (7)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `c_oafd` | character | code | Performing department |
| [`c_oprart`](#var-t_psyk_sksube-c_oprart) | character | code | Procedure code type |
| `c_osgh` | character | code | Performing hospital |
| [`c_tilopr`](#var-t_psyk_sksube-c_tilopr) | character | code | Supplementary procedure code |
| `d_odto` | date | date | Procedure date |
| `v_ominut` | numeric | value | Procedure time, minutes |
| `v_otime` | numeric | value | Procedure time, hour |

- []{#var-t_psyk_sksube-c_oprart}**`c_oprart`:** Same '+' add-on mechanism as `c_oprart` in T_PSYK_SKSOPR.
- []{#var-t_psyk_sksube-c_tilopr}**`c_tilopr`:** [Codes: [SKS procedure codes](#cs-t_psyk_sksube-sks).]{.col-codes}

</details>

*No published source gives a data type for 9 of these 9 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |

What these code systems are:

- []{#cs-t_psyk_sksube-sks}**`sks`, SKS procedure codes:** Sundhedsvaesenets Klassifikations System. The procedure branch of the same classification that supplies diagnosis codes, used in LPR_SKSOPR and LPR_SKSUBE. Surgical procedures sit under K, examinations and other non-surgical procedures under the remaining letters. The codes are hierarchical, so a prefix match selects a whole branch. That also makes it easy to select more than you meant: check how many characters your intended group actually needs before filtering with starts_with().

Where these values come from:

- **`sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).

</details>
