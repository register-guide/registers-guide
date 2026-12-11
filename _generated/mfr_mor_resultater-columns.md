<!-- Generated from schema/registers/mfr_mor_resultater.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFR_MOR_RESULTATER in documentation on digitalsundheddanmark.dk](https://www.digitalsundheddanmark.dk/sundhedsdata/registre-og-databaser/nationale-sundhedsregistre/foedselsregisteret/)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_foedsel`** | character | join key | Birth event key |
| [`resultattype`](#var-mfr_mor_resultater-resultattype) | character | code | Result type |

**Worth knowing about the columns above:**

- []{#var-mfr_mor_resultater-resultattype}**`resultattype`:** No value set is listed, same reasoning as `resultattype` in MFR_BARN_RESULTATER.

<details>
<summary>All other columns (31)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `resultatindberetningstype` | character | code | Result-report type |
| [`resultatindberetningsstatus`](#var-mfr_mor_resultater-resultatindberetningsstatus) | character | code | Result-report status (complete/incomplete) |
| [`resultatvaerdi`](#var-mfr_mor_resultater-resultatvaerdi) | character | value | Result value (polymorphic) |
| `dato_resultat` | date | date | Result date |
| `tidspunkt_resultat` | character | value | Result time |
| [`ansvarligregion_geo_kode`](#var-mfr_mor_resultater-ansvarligregion_geo_kode) | character | code | Geographic region of the responsible unit (code) |
| `ansvarligregion_geo_tekst` | character | derived | Geographic region of the responsible unit (text) |
| `ansvarligregion_org_kode` | character | code | Organisational region of the responsible unit (code) |
| `ansvarligregion_org_tekst` | character | derived | Organisational region of the responsible unit (text) |
| [`ansvarliginstitution_kode`](#var-mfr_mor_resultater-ansvarliginstitution_kode) | character | code | Responsible institution (code) |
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
| [`aktionsdiagnose`](#var-mfr_mor_resultater-aktionsdiagnose) | character | code | Action diagnosis of the contact this result belongs to |
| `startdato_kontakt` | date | date | Start date of the contact this result belongs to |
| `slutdato_kontakt` | date | date | End date of the contact this result belongs to |
| `forloeblabel` | character | code | Course-element label |
| `startdato_forloeb` | date | date | Start date of the course element |
| `slutdato_forloeb` | date | date | End date of the course element |
| [`indberetningssystem`](#var-mfr_mor_resultater-indberetningssystem) | character | code | Reporting system for the result |
| [`prioriteretfoedselsanmeldelse`](#var-mfr_mor_resultater-prioriteretfoedselsanmeldelse) | numeric | code | Priority birth-record indicator |
| `dw_ek_kontakt` | character | code | LPR contact key |
| `dw_ek_forloeb` | character | code | LPR course-element key |
| `dw_id_hjem` | character | code | Home/clinic birth paper-form key |

- []{#var-mfr_mor_resultater-resultatindberetningsstatus}**`resultatindberetningsstatus`:** See the note on `resultatindberetningsstatus` in MFR_BARN_RESULTATER for the resolution-priority explanation - the same rule applies here for vaegt_mor, hoejde_mor and others.
- []{#var-mfr_mor_resultater-resultatvaerdi}**`resultatvaerdi`:** Branch on `resultattype` before parsing, same trap as `resultatvaerdi` in MFR_BARN_RESULTATER.
- []{#var-mfr_mor_resultater-ansvarligregion_geo_kode}**`ansvarligregion_geo_kode`:** Not DST's `reg` numbering - see the note on `ansvarligregion_geo_kode` in MFR_NYFOEDTE.
- []{#var-mfr_mor_resultater-ansvarliginstitution_kode}**`ansvarliginstitution_kode`:** SHAK before the LPR3 cutover, SOR from it, local code for paper-form results - see the note on `ansvarliginstitution_kode` in MFR_NYFOEDTE.
- []{#var-mfr_mor_resultater-aktionsdiagnose}**`aktionsdiagnose`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_mor_resultater-icd10).]{.col-codes}
- []{#var-mfr_mor_resultater-indberetningssystem}**`indberetningssystem`:** No value set is listed, same reasoning as `indberetningssystem` in MFR_BARN_RESULTATER.
- []{#var-mfr_mor_resultater-prioriteretfoedselsanmeldelse}**`prioriteretfoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

*No published source gives a data type for 33 of these 33 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_foedsel`.

**Joins to other registers:**

- `dw_ek_foedsel` joins to **MFR_NYFOEDTE** (many-to-one).
- `dw_ek_kontakt` joins to **MFR_MOR_KONTAKTER** (many-to-one).
- `dw_ek_forloeb` joins to **MFR_MOR_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |

What these code systems are:

- []{#cs-mfr_mor_resultater-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).

</details>
