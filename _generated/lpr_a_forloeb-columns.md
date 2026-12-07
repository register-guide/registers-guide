<!-- Generated from schema/registers/lpr_a_forloeb.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_FORLOEB in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_forloeb`** | character | join key | Course identifier |
| **`pnr`** | character | join key | Personal identification number |

<details>
<summary>All other columns (33)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`dw_ek_borger`](#var-lpr_a_forloeb-dw_ek_borger) | character | code | Citizen identifier |
| `cprtjek` | character | code | CPR check code |
| `cprtype` | character | code | CPR type code |
| [`dw_ek_forloeb_forrige`](#var-lpr_a_forloeb-dw_ek_forloeb_forrige) | character | code | Previous course identifier |
| [`dw_ek_helbredsforloeb`](#var-lpr_a_forloeb-dw_ek_helbredsforloeb) | character | code | Health course identifier |
| `helbredsforl_starttidspunkt` | date | date | Health course start |
| `helbredsforl_sluttidspunkt` | date | date | Health course end |
| `forl_starttidspunkt` | date | date | Course start |
| `forl_sluttidspunkt` | date | date | Course end |
| [`forl_indb_tidspunkt`](#var-lpr_a_forloeb-forl_indb_tidspunkt) | date | date | Course reporting time |
| [`forl_label`](#var-lpr_a_forloeb-forl_label) | character | code | Course label code |
| `forl_label_tekst` | character | derived | Course label, text |
| [`forl_ref_type`](#var-lpr_a_forloeb-forl_ref_type) | character | code | Course reference type code |
| `forl_ref_type_tekst` | character | derived | Course reference type, text |
| [`forl_afslut_maade`](#var-lpr_a_forloeb-forl_afslut_maade) | character | code | Course end method code |
| `forl_afslut_maade_tekst` | character | derived | Course end method, text |
| [`forl_henv_tidspunkt`](#var-lpr_a_forloeb-forl_henv_tidspunkt) | date | date | Referral time |
| [`forl_henv_maade`](#var-lpr_a_forloeb-forl_henv_maade) | character | code | Referral method code |
| `forl_henv_maade_tekst` | character | derived | Referral method, text |
| [`forl_henv_aarsag`](#var-lpr_a_forloeb-forl_henv_aarsag) | character | code | Referral reason (diagnosis) code |
| `forl_henv_aarsag_tekst` | character | derived | Referral reason, text |
| [`forl_henv_instans`](#var-lpr_a_forloeb-forl_henv_instans) | character | code | Referring authority code |
| [`forl_fritvalg`](#var-lpr_a_forloeb-forl_fritvalg) | character | code | Free hospital choice indicator |
| `forl_fritvalg_tekst` | character | derived | Free hospital choice, text |
| [`forl_ans`](#var-lpr_a_forloeb-forl_ans) | character | code | Responsible unit code |
| `forl_ans_inst` | character | code | Responsible institution code |
| [`forl_inst_ejertype`](#var-lpr_a_forloeb-forl_inst_ejertype) | character | code | Responsible institution owner type |
| [`forl_ans_geo_reg`](#var-lpr_a_forloeb-forl_ans_geo_reg) | character | code | Responsible region code (geographic) |
| `forl_ans_geo_reg_tekst` | character | derived | Responsible region, text |
| `forl_ans_org_reg` | character | code | Responsible region code (organisational) |
| `forl_ans_org_reg_tekst` | character | derived | Responsible region, text |
| `forl_lpr_entity_id` | character | code | LPR entity ID |
| [`lprindberetningssystem`](#var-lpr_a_forloeb-lprindberetningssystem) | character | code | Reporting system |

- []{#var-lpr_a_forloeb-dw_ek_borger}**`dw_ek_borger`:** A citizen data-warehouse key alongside the plain pnr - LPR3's own internal identifier.
- []{#var-lpr_a_forloeb-dw_ek_forloeb_forrige}**`dw_ek_forloeb_forrige`:** The previous course element in a chain, by the variable name (forrige = previous) - lets course elements be linked into one longer episode.
- []{#var-lpr_a_forloeb-dw_ek_helbredsforloeb}**`dw_ek_helbredsforloeb`:** A higher-level 'health course' grouping above the individual course element (helbredsforloeb = health course), with its own start/end below.
- []{#var-lpr_a_forloeb-forl_indb_tidspunkt}**`forl_indb_tidspunkt`:** Reporting (indberetning) timestamp, distinct from the course element's own start/end.
- []{#var-lpr_a_forloeb-forl_label}**`forl_label`:** SKS course-element label, the general-population equivalent of mfr_barn_forloeb.yaml's ForloebLabel.
- []{#var-lpr_a_forloeb-forl_ref_type}**`forl_ref_type`:** How the course element was referenced, the general-population equivalent of mfr_barn_forloeb.yaml's ForloebReferenceMaade.
- []{#var-lpr_a_forloeb-forl_afslut_maade}**`forl_afslut_maade`:** How the course element ended, the general-population equivalent of mfr_barn_forloeb.yaml's AfslutningsMaade.
- []{#var-lpr_a_forloeb-forl_henv_tidspunkt}**`forl_henv_tidspunkt`:** Referral (henvisning) timestamp.
- []{#var-lpr_a_forloeb-forl_henv_maade}**`forl_henv_maade`:** Referral method, the general-population equivalent of mfr_barn_forloeb.yaml's HenvisningMaade.
- []{#var-lpr_a_forloeb-forl_henv_aarsag}**`forl_henv_aarsag`:** [Codes: [ICD-10 (WHO form)](#cs-lpr_a_forloeb-icd10).]{.col-codes} Referral diagnosis (aarsag = reason), the general-population equivalent of mfr_barn_forloeb.yaml's HenvisningsDiagnose.
- []{#var-lpr_a_forloeb-forl_henv_instans}**`forl_henv_instans`:** The referring authority/instance (instans), by the variable name.
- []{#var-lpr_a_forloeb-forl_fritvalg}**`forl_fritvalg`:** Free-hospital-choice (frit sygehusvalg) indicator, by the variable name. LPR2 had its own dedicated table for the same concept, LPR_FRITVALG, covering only 2004-2008 (extended free choice, treatment at a private hospital under the waiting-time guarantee) - not modelled as a separate register here. A study spanning both eras needs to check whether the underlying scheme/eligibility rules were the same across the gap between 2008 and this column's own coverage, not just whether a similarly-named column exists on both sides.
- []{#var-lpr_a_forloeb-forl_ans}**`forl_ans`:** Responsible (ansvarlig) unit code, the general-population equivalent of mfr_barn_forloeb.yaml's AnsvarligInstitution_Kode.
- []{#var-lpr_a_forloeb-forl_inst_ejertype}**`forl_inst_ejertype`:** Owner type (ejertype) of the responsible institution - public/private, the general-population equivalent of mfr_barn_forloeb.yaml's SOR_EjerEnhedsType.
- []{#var-lpr_a_forloeb-forl_ans_geo_reg}**`forl_ans_geo_reg`:** Not confirmed to share DST's own `reg` numbering - see mfr_nyfoedte.yaml's AnsvarligRegion_Geo_Kode for the same caution on an analogous column.
- []{#var-lpr_a_forloeb-lprindberetningssystem}**`lprindberetningssystem`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-lpr_a_forloeb-lprindberetningssystem).]{.col-codes}

</details>

*No published source gives a data type for 35 of these 35 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).
- `dw_ek_forloeb` joins to **LPR_A_KONTAKT** (one-to-many).

<details>
<summary>Value sets for the coded columns (2)</summary>

| Code system | Values |
| --- | --- |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |

What these code systems are:

- []{#cs-lpr_a_forloeb-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- []{#cs-lpr_a_forloeb-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
