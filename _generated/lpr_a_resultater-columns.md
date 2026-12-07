<!-- Generated from schema/registers/lpr_a_resultater.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_RESULTATER in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_A_RESULTATER%20-%20Landspatientregistret%20(LPR3)%20-%20Oplysninger%20om%20resultatindberetninger.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`res_indb`](#var-lpr_a_resultater-res_indb) | character | code | Result report type code |

**Worth knowing about the columns above:**

- []{#var-lpr_a_resultater-res_indb}**`res_indb`:** Which mandatory result report this row belongs to, as an SKS code from the RAA branch. RAA01 is the cancer notification, RAA02 and RAA03 the birth reports for mother and child, RAA04 abortion, RAA05 injury and RAA08 implants; the list runs to RAA13 and grows over time. In LPR3 these reports replace the mandatory add-on codes, accident fields and birth table of LPR2. Look codes up in the [SKS browser](https://medinfo.dk/sks/brows.php).

<details>
<summary>All other columns (22)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`dw_ek_forloeb`](#var-lpr_a_resultater-dw_ek_forloeb)** | character | join key | Course identifier |
| **`dw_ek_kontakt`** | character | join key | Contact identifier |
| **`dw_ek_procedureregistrering`** | character | join key | Procedure registration identifier |
| `dw_ek_resultatindberetning` | character | identifier | Result report identifier |
| [`lprindberetningssystem`](#var-lpr_a_resultater-lprindberetningssystem) | character | code | Reporting system |
| [`res_indb_ans`](#var-lpr_a_resultater-res_indb_ans) | character | code | Result reported by code |
| `res_indb_ans_inst` | character | code | Responsible institution code |
| `res_indb_lpr_entity_id` | character | code | Result report LPR entity ID |
| `res_indb_status` | character | code | Result report status code |
| `res_indb_status_tekst` | character | derived | Result report status, text |
| `res_indb_tekst` | character | derived | Result report type, text |
| `res_indb_tidspunkt` | datetime | date | Result report time |
| [`res_type`](#var-lpr_a_resultater-res_type) | character | code | Result value type code |
| `res_type_tekst` | character | derived | Result value type, text |
| [`res_udfoert_tidspunkt`](#var-lpr_a_resultater-res_udfoert_tidspunkt) | datetime | date | Result performed time |
| [`res_vaerdi_pnr`](#var-lpr_a_resultater-res_vaerdi_pnr) | character | value | Result value, personal-number type |
| `res_vaerdi_tal` | numeric | value | Result value, numeric type |
| `res_vaerdi_tekst` | character | value | Result value, text type |
| `res_vaerdi_tidspunkt` | datetime | value | Result value, datetime type |
| `triggerkode` | character | code | Trigger code |
| `triggerkode_tekst` | character | derived | Trigger, text |
| `triggertype` | character | code | Trigger type code |

- []{#var-lpr_a_resultater-dw_ek_forloeb}**`dw_ek_forloeb`:** A result report is always tied to at least a course, per LPR3_F's guidance (section 3.7) - dw_ek_forloeb should be the most reliably populated of the three join keys here.
- []{#var-lpr_a_resultater-lprindberetningssystem}**`lprindberetningssystem`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-lpr_a_resultater-lprindberetningssystem).]{.col-codes}
- []{#var-lpr_a_resultater-res_indb_ans}**`res_indb_ans`:** Reads as the responsible (ansvarlig) reporter of the result - not confirmed by DST documentation beyond the column name.
- []{#var-lpr_a_resultater-res_type}**`res_type`:** Marks which of the four RES_VAERDI_* typed columns is actually populated for this row - not confirmed by DST documentation, inferred from the four parallel typed value columns below.
- []{#var-lpr_a_resultater-res_udfoert_tidspunkt}**`res_udfoert_tidspunkt`:** When the underlying clinical event happened, distinct from res_indb_tidspunkt (when the report was submitted).
- []{#var-lpr_a_resultater-res_vaerdi_pnr}**`res_vaerdi_pnr`:** One of four typed value columns (PNR/TAL/TEKST/TIDSPUNKT) for the same underlying result - only one should be populated per row, per res_type. Not confirmed by DST documentation.

</details>

*No published source gives a data type for 20 of these 23 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_forloeb`, `dw_ek_kontakt`.

**Joins to other registers:**

- `dw_ek_forloeb` joins to **LPR_A_FORLOEB** (many-to-one).
- `dw_ek_kontakt` joins to **LPR_A_KONTAKT** (many-to-one).
- `dw_ek_procedureregistrering` joins to **LPR_A_PROCREGISTRERING** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |

What these code systems are:

- []{#cs-lpr_a_resultater-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
