<!-- Generated from schema/registers/mfr_barn_kontakter.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFR_BARN_KONTAKTER in documentation on digitalsundheddanmark.dk](https://www.digitalsundheddanmark.dk/sundhedsdata/registre-og-databaser/nationale-sundhedsregistre/foedselsregisteret/)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_nyfoedt`** | character | join key | Newborn key |
| `startdato_kontakt` | date | date | Contact start date |

<details>
<summary>All other columns (37)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`aktionsdiagnose`](#var-mfr_barn_kontakter-aktionsdiagnose) | character | code | Action diagnosis |
| `kontaktaarsag` | character | code | Contact reason |
| `prioritet` | character | code | Priority (acute/planned) |
| [`kontakttype`](#var-mfr_barn_kontakter-kontakttype) | character | code | Contact type |
| `starttidspunkt_kontakt` | character | value | Contact start time |
| `slutdato_kontakt` | date | date | Contact end date |
| `sluttidspunkt_kontakt` | character | value | Contact end time |
| `alder_ind_aar` | numeric | value | Child's age in years at contact start |
| `alder_ind_dage` | numeric | value | Child's age in days at contact start |
| `alder_ud_aar` | numeric | value | Child's age in years at contact end |
| `alder_ud_dage` | numeric | value | Child's age in days at contact end |
| `henvisningsmaade` | character | code | Referral method |
| [`henvisningsdiagnose`](#var-mfr_barn_kontakter-henvisningsdiagnose) | character | code | Referral diagnosis |
| `dato_henvisning` | date | date | Referral date |
| `tidspunkt_henvisning` | character | value | Referral time |
| [`ansvarligregion_geo_kode`](#var-mfr_barn_kontakter-ansvarligregion_geo_kode) | character | code | Geographic region of the responsible unit (code) |
| `ansvarligregion_geo_tekst` | character | derived | Geographic region of the responsible unit (text) |
| `ansvarligregion_org_kode` | character | code | Organisational region of the responsible unit (code) |
| `ansvarligregion_org_tekst` | character | derived | Organisational region of the responsible unit (text) |
| [`ansvarliginstitution_kode`](#var-mfr_barn_kontakter-ansvarliginstitution_kode) | character | code | Responsible institution (code) |
| `ansvarliginstitution_tekst` | character | derived | Responsible institution (text) |
| `ansvarliginstitution_kodetype` | character | code | Code type of AnsvarligInstitution_Kode |
| `enhedensspecialer` | character | value | Specialties of the responsible unit |
| `sor_ejerenhedstype` | character | code | SOR owner type (public/private) of the responsible unit |
| `sor_enhedstype` | character | code | SOR unit type (clinical/administrative) |
| `sor_sundhedsinstitution` | character | code | SOR health institution code |
| `sor_enhed` | character | code | SOR unit code |
| `shak_sygehus` | character | code | SHAK hospital code (4 characters) |
| `shak_afdeling` | character | code | SHAK department code (6 characters) |
| `shak_afsnit` | character | code | SHAK ward code (7 characters) |
| `forloeblabel` | character | code | Course-element label the contact belongs to |
| `startdato_forloeb` | date | date | Start date of the course element the contact belongs to |
| `slutdato_forloeb` | date | date | End date of the course element the contact belongs to |
| [`indberetningssystem`](#var-mfr_barn_kontakter-indberetningssystem) | character | code | Reporting system for the contact |
| [`prioriteretfoedselsanmeldelse`](#var-mfr_barn_kontakter-prioriteretfoedselsanmeldelse) | numeric | code | Priority birth-record indicator |
| **[`dw_ek_kontakt`](#var-mfr_barn_kontakter-dw_ek_kontakt)** | character | join key | LPR contact key |
| `dw_ek_forloeb` | character | code | LPR course-element key this contact belongs to |

- []{#var-mfr_barn_kontakter-aktionsdiagnose}**`aktionsdiagnose`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_barn_kontakter-icd10).]{.col-codes}
- []{#var-mfr_barn_kontakter-kontakttype}**`kontakttype`:** [Codes: [Contact type (LPR3 kont_type)](#cs-mfr_barn_kontakter-kont_type).]{.col-codes}
- []{#var-mfr_barn_kontakter-henvisningsdiagnose}**`henvisningsdiagnose`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_barn_kontakter-icd10).]{.col-codes}
- []{#var-mfr_barn_kontakter-ansvarligregion_geo_kode}**`ansvarligregion_geo_kode`:** Not DST's `reg` numbering - see the note on `ansvarligregion_geo_kode` in MFR_NYFOEDTE.
- []{#var-mfr_barn_kontakter-ansvarliginstitution_kode}**`ansvarliginstitution_kode`:** SHAK before the LPR3 cutover, SOR from it - see the note on `ansvarliginstitution_kode` in MFR_NYFOEDTE.
- []{#var-mfr_barn_kontakter-indberetningssystem}**`indberetningssystem`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-mfr_barn_kontakter-lprindberetningssystem).]{.col-codes}
- []{#var-mfr_barn_kontakter-prioriteretfoedselsanmeldelse}**`prioriteretfoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice of birth contact when a child has more than one candidate. Same logic as MFR_BARN_FORLOEB's column of the same name.
- []{#var-mfr_barn_kontakter-dw_ek_kontakt}**`dw_ek_kontakt`:** Same key space as lpr_a_kontakt's dw_ek_kontakt: a birth-related contact found here should also be findable there, if you need LPR detail this satellite table does not carry.

</details>

*No published source gives a data type for 39 of these 39 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_nyfoedt`.

**Joins to other registers:**

- `dw_ek_nyfoedt` joins to **MFR_NYFOEDTE** (many-to-one).
- `dw_ek_forloeb` joins to **MFR_BARN_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (3)</summary>

| Code system | Values |
| --- | --- |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |
| `kont_type` | Not listed here - see [Vejledning til indberetning til LPR3](https://www.digitalsundheddanmark.dk/assets-dsd/media/wgie0ruw/lpr_indberetningsvejledning_v12.pdf) |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |

What these code systems are:

- []{#cs-mfr_barn_kontakter-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- []{#cs-mfr_barn_kontakter-kont_type}**`kont_type`, Contact type (LPR3 kont_type):** The LPR3 contact type. Documented as SKS codes rather than the single digits LPR2 used, so the values look nothing like LPR2's c_pattype and cannot be mapped across one to one. In practice the column holds BOTH, and which one a row holds is decided by `lprindberetningssystem`, not by the year: rows reported through LPR3 carry the SKS codes, rows reported through MiniPAS carry LPR2 patient types (`0` and `2`, see the `pattype` code system). Both were present as late as 2024 in a delivery checked in 2026. `ALCA00` means physical attendance, which is the closest LPR3 gets to LPR2's inpatient flag. It marks attendance, not admission, so a study that treats it as "was admitted" will include outpatient visits. Check what your own delivery holds before filtering: single digits and SKS codes have been seen side by side in the same year, so `kont_type == "ALCA00"` can silently drop rows that are the same kind of contact recorded in the other form. Cross-tabulate it against `lprindberetningssystem` first. MiniPAS was the route private providers reported through, so the two forms are not only two notations, they are also two different parts of the health service.
- []{#cs-mfr_barn_kontakter-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2", "LPR1" or "MiniPAS" in a filter: only "LPR3" has been confirmed as a literal value on a delivery. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`kont_type`:** [Vejledning til indberetning til LPR3](https://www.digitalsundheddanmark.dk/assets-dsd/media/wgie0ruw/lpr_indberetningsvejledning_v12.pdf), published on [medinfo.dk](https://medinfo.dk/sks/brows.php).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described on this guide's pitfalls page, not taken from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
