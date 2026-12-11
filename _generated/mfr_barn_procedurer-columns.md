<!-- Generated from schema/registers/mfr_barn_procedurer.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFR_BARN_PROCEDURER in documentation on digitalsundheddanmark.dk](https://www.digitalsundheddanmark.dk/sundhedsdata/registre-og-databaser/nationale-sundhedsregistre/foedselsregisteret/)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_nyfoedt`** | character | join key | Newborn key |
| [`procedurekode`](#var-mfr_barn_procedurer-procedurekode) | character | code | Procedure, add-on, or indication code |
| [`proceduretype`](#var-mfr_barn_procedurer-proceduretype) | character | code | Procedure role |

**Worth knowing about the columns above:**

- []{#var-mfr_barn_procedurer-procedurekode}**`procedurekode`:** No value set is listed: the SKS procedure catalogue is an open space, the same reasoning as the note on `kejsersnit` in MFR_NYFOEDTE.
- []{#var-mfr_barn_procedurer-proceduretype}**`proceduretype`:** [Codes: [ProcedureType (MFR 2019+ satellite tables)](#cs-mfr_barn_procedurer-mfr_procedure_type).]{.col-codes}

<details>
<summary>All other columns (34)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `proceduretype_tekst` | character | derived | Procedure role (text) |
| `procedurekode_parent` | character | code | Parent procedure code (when ProcedureType = +) |
| [`proceduretype_parent`](#var-mfr_barn_procedurer-proceduretype_parent) | character | code | Role of the parent procedure (when ProcedureType = +) |
| `proceduretype_parent_tekst` | character | derived | Role of the parent procedure, text (when ProcedureType = +) |
| `startdato_procedure` | date | date | Procedure start date |
| `starttidspunkt_procedure` | character | value | Procedure start time |
| `slutdato_procedure` | date | date | Procedure end date |
| `sluttidspunkt_procedure` | character | value | Procedure end time |
| [`producerenderegion_kode`](#var-mfr_barn_procedurer-producerenderegion_kode) | character | code | Geographic region of the producing unit (code, legacy duplicate) |
| [`producerenderegion_geo_kode`](#var-mfr_barn_procedurer-producerenderegion_geo_kode) | character | code | Geographic region of the producing unit (code) |
| `producerenderegion_geo_tekst` | character | derived | Geographic region of the producing unit (text) |
| `producerenderegion_org_kode` | character | code | Organisational region of the producing unit (code) |
| `producerenderegion_org_tekst` | character | derived | Organisational region of the producing unit (text) |
| [`producerendeinstitution_kode`](#var-mfr_barn_procedurer-producerendeinstitution_kode) | character | code | Producing institution (code) |
| `producerendeinstitution_tekst` | character | derived | Producing institution (text) |
| `producerendeinstitution_kodetype` | character | code | Code type of ProducerendeInstitution_Kode |
| `enhedensspecialer` | character | value | Specialties of the producing unit |
| `sor_ejerenhedstype` | character | code | SOR owner type (public/private) of the producing unit |
| `sor_enhedstype` | character | code | SOR unit type (clinical/administrative) |
| `sor_sundhedsinstitution` | character | code | SOR health institution code |
| `sor_enhed` | character | code | SOR unit code |
| `shak_sygehus` | character | code | SHAK hospital code (4 characters) |
| `shak_afdeling` | character | code | SHAK department code (6 characters) |
| `shak_afsnit` | character | code | SHAK ward code (7 characters) |
| [`aktionsdiagnose`](#var-mfr_barn_procedurer-aktionsdiagnose) | character | code | Action diagnosis of the contact this procedure belongs to |
| `startdato_kontakt` | date | date | Start date of the contact this procedure belongs to |
| `slutdato_kontakt` | date | date | End date of the contact this procedure belongs to |
| `forloeblabel` | character | code | Course-element label |
| `startdato_forloeb` | date | date | Start date of the course element |
| `slutdato_forloeb` | date | date | End date of the course element |
| [`indberetningssystem`](#var-mfr_barn_procedurer-indberetningssystem) | character | code | Reporting system for the procedure |
| [`prioriteretfoedselsanmeldelse`](#var-mfr_barn_procedurer-prioriteretfoedselsanmeldelse) | numeric | code | Priority birth-record indicator |
| `dw_ek_kontakt` | character | code | LPR contact key |
| `dw_ek_forloeb` | character | code | LPR course-element key |

- []{#var-mfr_barn_procedurer-proceduretype_parent}**`proceduretype_parent`:** [Codes: [ProcedureType (MFR 2019+ satellite tables)](#cs-mfr_barn_procedurer-mfr_procedure_type).]{.col-codes} Narrower than the full mfr_procedure_type lookup: after the LPR3 cutover only "P" is valid here (not "I"), before it only D/P/V - an add-on cannot itself be another add-on or, post-cutover, an indication.
- []{#var-mfr_barn_procedurer-producerenderegion_kode}**`producerenderegion_kode`:** Appears to duplicate producerenderegion_geo_kode exactly. Check both against `colnames()` on your own delivery before assuming which one to use.
- []{#var-mfr_barn_procedurer-producerenderegion_geo_kode}**`producerenderegion_geo_kode`:** Not DST's `reg` numbering - see the note on `ansvarligregion_geo_kode` in MFR_NYFOEDTE.
- []{#var-mfr_barn_procedurer-producerendeinstitution_kode}**`producerendeinstitution_kode`:** SHAK before the LPR3 cutover, SOR from it - see the note on `ansvarliginstitution_kode` in MFR_NYFOEDTE.
- []{#var-mfr_barn_procedurer-aktionsdiagnose}**`aktionsdiagnose`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_barn_procedurer-icd10).]{.col-codes}
- []{#var-mfr_barn_procedurer-indberetningssystem}**`indberetningssystem`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-mfr_barn_procedurer-lprindberetningssystem).]{.col-codes}
- []{#var-mfr_barn_procedurer-prioriteretfoedselsanmeldelse}**`prioriteretfoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

*No published source gives a data type for 37 of these 37 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_nyfoedt`.

**Joins to other registers:**

- `dw_ek_nyfoedt` joins to **MFR_NYFOEDTE** (many-to-one).
- `dw_ek_kontakt` joins to **MFR_BARN_KONTAKTER** (many-to-one).
- `dw_ek_forloeb` joins to **MFR_BARN_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (3)</summary>

| Code system | Values |
| --- | --- |
| `mfr_procedure_type` | `I` Indikation, `P` Procedure (efter LPR3) / Vigtigste operation i et operativt indgreb (før LPR3), `D` Deloperation, anden operation(er) i et operativt indgreb, `V` Vigtigste operation i en afsluttet kontakt, `+` Tillægskode, Samhørende operation eller Sideangivelse (før LPR3) / Tillægskode, Anvendt kontrast, Handlingsspecifikation, Personalekategori eller Sideangivelse (efter LPR3) |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |

What these code systems are:

- []{#cs-mfr_barn_procedurer-mfr_procedure_type}**`mfr_procedure_type`, ProcedureType (MFR 2019+ satellite tables):** What role a procedure code plays on a Barn_Procedurer/Mor_Procedurer row. Reorganised at the LPR3 cutover: before it, a three-way split of surgical operation roles (partial/main-in-procedure/main-in-contact); after it, a two-way split of indication vs procedure. Code "P" survives the cutover but changes meaning, the same trap as `pattype` and `c_dodsmaade`. Reading "P" as one stable category across the whole table conflates "the main operation" (pre-LPR3, one of three specific operation roles) with "any procedure at all" (post-LPR3, the default value for most rows). This will inflate counts of "main operations" for LPR3-era rows if not checked against IndberetningsSystem first. See ProcedureType_Parent for the narrower set of types (post-LPR3: only "P"; pre-LPR3: D/P/V) that a "+" add-on can actually attach to.
- []{#cs-mfr_barn_procedurer-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- []{#cs-mfr_barn_procedurer-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2", "LPR1" or "MiniPAS" in a filter: only "LPR3" has been confirmed as a literal value on a delivery. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`mfr_procedure_type`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://www.digitalsundheddanmark.dk/assets-dsd/media/umro3ua3/dokumentation_foedselsregisteret_2019_og_frem.xlsx).
- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described on this guide's pitfalls page, not taken from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
