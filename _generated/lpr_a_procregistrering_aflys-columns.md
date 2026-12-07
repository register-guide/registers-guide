<!-- Generated from schema/registers/lpr_a_procregistrering_aflys.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_PROCREGISTRERING_AFLYS in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`proc_kode`](#var-lpr_a_procregistrering_aflys-proc_kode) | character | code | Procedure code |

**Worth knowing about the columns above:**

- []{#var-lpr_a_procregistrering_aflys-proc_kode}**`proc_kode`:** [Codes: [SKS procedure codes](#cs-lpr_a_procregistrering_aflys-sks).]{.col-codes}

<details>
<summary>All other columns (18)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_forloeb`** | character | join key | Course identifier |
| **`dw_ek_kontakt`** | character | join key | Contact identifier |
| [`dw_ek_procedureregistrering`](#var-lpr_a_procregistrering_aflys-dw_ek_procedureregistrering) | character | identifier | Procedure registration identifier |
| **[`dw_sk_sygehusophold`](#var-lpr_a_procregistrering_aflys-dw_sk_sygehusophold)** | character | join key | Hospital stay identifier |
| [`flag_proc_uden_kont`](#var-lpr_a_procregistrering_aflys-flag_proc_uden_kont) | character | code | Procedure without a contact |
| [`lprindberetningssystem`](#var-lpr_a_procregistrering_aflys-lprindberetningssystem) | character | code | Reporting system |
| `proc_indb_tidspunkt` | datetime | date | Procedure reporting time |
| `proc_kode_tekst` | character | derived | Procedure code, text |
| [`proc_kode_type`](#var-lpr_a_procregistrering_aflys-proc_kode_type) | character | code | Procedure code type |
| `proc_kode_type_tekst` | character | derived | Procedure code type, text |
| [`proc_parent_kode`](#var-lpr_a_procregistrering_aflys-proc_parent_kode) | character | code | Parent procedure code |
| `proc_parent_kode_tekst` | character | derived | Parent procedure code, text |
| `proc_parent_kode_type` | character | code | Parent procedure code type |
| `proc_parent_kode_type_tekst` | character | derived | Parent procedure code type, text |
| [`proc_sluttidspunkt`](#var-lpr_a_procregistrering_aflys-proc_sluttidspunkt) | datetime | date | Procedure end |
| [`proc_starttidspunkt`](#var-lpr_a_procregistrering_aflys-proc_starttidspunkt) | datetime | date | Procedure start |
| `prod_enh` | character | code | Producing unit code |
| `prod_inst` | character | code | Producing institution code |

- []{#var-lpr_a_procregistrering_aflys-dw_ek_procedureregistrering}**`dw_ek_procedureregistrering`:** Not confirmed to share lpr_a_procregistrering's own key space, even though the column is named identically.
- []{#var-lpr_a_procregistrering_aflys-dw_sk_sygehusophold}**`dw_sk_sygehusophold`:** Same surrogate-key pattern as lpr_a_procregistrering.yaml's own dw_sk_sygehusophold and lpr_a_sghophold.yaml's own key pair.
- []{#var-lpr_a_procregistrering_aflys-flag_proc_uden_kont}**`flag_proc_uden_kont`:** Same concept as lpr_a_procregistrering.yaml's own flag_proc_uden_kont: flags a row with no contact attached, so a plain inner join to lpr_a_kontakt drops it silently.
- []{#var-lpr_a_procregistrering_aflys-lprindberetningssystem}**`lprindberetningssystem`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-lpr_a_procregistrering_aflys-lprindberetningssystem).]{.col-codes}
- []{#var-lpr_a_procregistrering_aflys-proc_kode_type}**`proc_kode_type`:** Same 'P' (procedure) vs '+' (add-on code) distinction documented on lpr_a_procregistrering.yaml's own proc_kode_type - not independently confirmed here since DST gives no label.
- []{#var-lpr_a_procregistrering_aflys-proc_parent_kode}**`proc_parent_kode`:** [Codes: [SKS procedure codes](#cs-lpr_a_procregistrering_aflys-sks).]{.col-codes} An add-on code points at the procedure it belongs to, same nesting pattern as lpr_a_procregistrering.yaml.
- []{#var-lpr_a_procregistrering_aflys-proc_sluttidspunkt}**`proc_sluttidspunkt`:** For a cancelled registration, likely the planned rather than actual end - not confirmed by any documentation found.
- []{#var-lpr_a_procregistrering_aflys-proc_starttidspunkt}**`proc_starttidspunkt`:** Likely the planned rather than actual start, for the same reason as proc_sluttidspunkt - not confirmed.

</details>

*No published source gives a data type for 19 of these 19 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_forloeb`, `dw_ek_kontakt`.

**Joins to other registers:**

- `dw_ek_forloeb` joins to **LPR_A_FORLOEB** (many-to-one).
- `dw_ek_kontakt` joins to **LPR_A_KONTAKT** (many-to-one).
- `dw_sk_sygehusophold` joins to **LPR_A_SGHOPHOLD** (many-to-one).

<details>
<summary>Value sets for the coded columns (2)</summary>

| Code system | Values |
| --- | --- |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |
| `sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |

What these code systems are:

- []{#cs-lpr_a_procregistrering_aflys-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.
- []{#cs-lpr_a_procregistrering_aflys-sks}**`sks`, SKS procedure codes:** Sundhedsvaesenets Klassifikations System. The procedure branch of the same classification that supplies diagnosis codes, used in LPR_SKSOPR and LPR_SKSUBE. Surgical procedures sit under K, examinations and other non-surgical procedures under the remaining letters. The codes are hierarchical, so a prefix match selects a whole branch. That also makes it easy to select more than you meant: check how many characters your intended group actually needs before filtering with starts_with().

Where these values come from:

- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).
- **`sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).

</details>
