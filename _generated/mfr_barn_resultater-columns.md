<!-- Generated from schema/registers/mfr_barn_resultater.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFR_BARN_RESULTATER in documentation on digitalsundheddanmark.dk](https://www.digitalsundheddanmark.dk/sundhedsdata/registre-og-databaser/nationale-sundhedsregistre/foedselsregisteret/)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_nyfoedt`** | character | join key | Newborn key |
| [`resultattype`](#var-mfr_barn_resultater-resultattype) | character | code | Result type |

**Worth knowing about the columns above:**

- []{#var-mfr_barn_resultater-resultattype}**`resultattype`:** No value set is listed: this is an open SKS result-type catalogue, not a small enumerated set, the same reasoning as `procedurekode` in MFR_BARN_PROCEDURER. Each RDAnn value determines both what resultatvaerdi means and what data type it holds - see the note on that column.

<details>
<summary>All other columns (32)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `resultatindberetningstype` | character | code | Result-report type |
| [`resultatindberetningsstatus`](#var-mfr_barn_resultater-resultatindberetningsstatus) | character | code | Result-report status (complete/incomplete) |
| [`resultatvaerdi`](#var-mfr_barn_resultater-resultatvaerdi) | character | value | Result value (polymorphic) |
| `dato_resultat` | date | date | Result date |
| `tidspunkt_resultat` | character | value | Result time |
| [`ansvarligregion_geo_kode`](#var-mfr_barn_resultater-ansvarligregion_geo_kode) | character | code | Geographic region of the responsible unit (code) |
| `ansvarligregion_geo_tekst` | character | derived | Geographic region of the responsible unit (text) |
| `ansvarligregion_org_kode` | character | code | Organisational region of the responsible unit (code) |
| `ansvarligregion_org_tekst` | character | derived | Organisational region of the responsible unit (text) |
| [`ansvarliginstitution_kode`](#var-mfr_barn_resultater-ansvarliginstitution_kode) | character | code | Responsible institution (code) |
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
| [`aktionsdiagnose`](#var-mfr_barn_resultater-aktionsdiagnose) | character | code | Action diagnosis of the contact this result belongs to |
| `startdato_kontakt` | date | date | Start date of the contact this result belongs to |
| `slutdato_kontakt` | date | date | End date of the contact this result belongs to |
| `forloeblabel` | character | code | Course-element label |
| `startdato_forloeb` | date | date | Start date of the course element |
| `slutdato_forloeb` | date | date | End date of the course element |
| [`indberetningssystem`](#var-mfr_barn_resultater-indberetningssystem) | character | code | Reporting system for the result |
| [`prioriteretfoedselsanmeldelse`](#var-mfr_barn_resultater-prioriteretfoedselsanmeldelse) | numeric | code | Priority birth-record indicator |
| `dw_ek_kontakt` | character | code | LPR contact key |
| `dw_ek_forloeb` | character | code | LPR course-element key |
| `dw_id_hjem` | character | code | Home/clinic birth paper-form key |
| `dw_id_doed` | character | code | Stillbirth paper-form key |

- []{#var-mfr_barn_resultater-resultatindberetningsstatus}**`resultatindberetningsstatus`:** Several of mfr_nyfoedte's own resolved columns (tobaksforbrug, vaegt_barn, hoejde_mor, and others) prioritise "komplet" (RAS01) results over "inkomplet" (RAS00) ones when more than one result exists for the same fact. Reproducing that resolution logic yourself means checking this column, not just the newest result.
- []{#var-mfr_barn_resultater-resultatvaerdi}**`resultatvaerdi`:** Reading this column as one consistent type will fail or silently coerce: for a `resultattype` of RDA39 (weight) it is an integer number of grams, for RDA25 (smoking) or RDA41 (birthplace) it is itself an SKS code (RGAB*/RGAE*), for some boolean-style results 0 means "unknown" rather than "false" (not the usual R convention). Branch on `resultattype` before parsing `resultatvaerdi`, never parse it generically across the whole table.
- []{#var-mfr_barn_resultater-ansvarligregion_geo_kode}**`ansvarligregion_geo_kode`:** Not DST's `reg` numbering - see the note on `ansvarligregion_geo_kode` in MFR_NYFOEDTE.
- []{#var-mfr_barn_resultater-ansvarliginstitution_kode}**`ansvarliginstitution_kode`:** SHAK before the LPR3 cutover, SOR from it, local code for paper-form results - see the note on `ansvarliginstitution_kode` in MFR_NYFOEDTE for the SHAK/SOR half.
- []{#var-mfr_barn_resultater-aktionsdiagnose}**`aktionsdiagnose`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_barn_resultater-icd10).]{.col-codes}
- []{#var-mfr_barn_resultater-indberetningssystem}**`indberetningssystem`:** No value set is listed, same reasoning as the diagnosis tables' indberetningssystem: this column includes paper-form sources, unlike Forloeb/Kontakter/Procedurer's version which only exemplifies LPR2/LPR3.
- []{#var-mfr_barn_resultater-prioriteretfoedselsanmeldelse}**`prioriteretfoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

*No published source gives a data type for 34 of these 34 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_nyfoedt`.

**Joins to other registers:**

- `dw_ek_nyfoedt` joins to **MFR_NYFOEDTE** (many-to-one).
- `dw_ek_kontakt` joins to **MFR_BARN_KONTAKTER** (many-to-one).
- `dw_ek_forloeb` joins to **MFR_BARN_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |

What these code systems are:

- []{#cs-mfr_barn_resultater-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).

</details>
