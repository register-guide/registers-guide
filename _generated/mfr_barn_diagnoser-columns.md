<!-- Generated from schema/registers/mfr_barn_diagnoser.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFR_BARN_DIAGNOSER in documentation on digitalsundheddanmark.dk](https://www.digitalsundheddanmark.dk/sundhedsdata/registre-og-databaser/nationale-sundhedsregistre/foedselsregisteret/)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_nyfoedt`** | character | join key | Newborn key |
| [`diagnosekode`](#var-mfr_barn_diagnoser-diagnosekode) | character | code | Diagnosis, contact-reason, or add-on code |
| [`diagnosetype`](#var-mfr_barn_diagnoser-diagnosetype) | character | code | Diagnosis role |

**Worth knowing about the columns above:**

- []{#var-mfr_barn_diagnoser-diagnosekode}**`diagnosekode`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_barn_diagnoser-icd10).]{.col-codes} The ICD-10 link fits the diagnosis rows only: this column also holds non-ICD-10 SKS add-on and contact-reason codes (see diagnosetype), which will not resolve against the ICD-10 lookup. Check diagnosetype before assuming a value here is a diagnosis.
- []{#var-mfr_barn_diagnoser-diagnosetype}**`diagnosetype`:** [Codes: [DiagnoseType (MFR 2019+ satellite tables)](#cs-mfr_barn_diagnoser-mfr_diagnose_type).]{.col-codes}

<details>
<summary>All other columns (18)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `diagnosetype_tekst` | character | derived | Diagnosis role (text) |
| [`senereafkraeftet`](#var-mfr_barn_diagnoser-senereafkraeftet) | character | code | Later disproven |
| [`diagnosekode_parent`](#var-mfr_barn_diagnoser-diagnosekode_parent) | character | code | Parent diagnosis code (when DiagnoseType = +) |
| [`diagnosetype_parent`](#var-mfr_barn_diagnoser-diagnosetype_parent) | character | code | Role of the parent diagnosis (when DiagnoseType = +) |
| `diagnosetype_parent_tekst` | character | derived | Role of the parent diagnosis, text (when DiagnoseType = +) |
| `senereafkraeftet_parent` | character | code | Whether the parent diagnosis was later disproven (when DiagnoseType = +) |
| [`aktionsdiagnose`](#var-mfr_barn_diagnoser-aktionsdiagnose) | character | code | Action diagnosis of the contact this row belongs to |
| `startdato_kontakt` | date | date | Start date of the contact this row belongs to |
| `slutdato_kontakt` | date | date | End date of the contact this row belongs to |
| `forloeblabel` | character | code | Course-element label (via the contact) |
| `startdato_forloeb` | date | date | Start date of the course element (via the contact) |
| `slutdato_forloeb` | date | date | End date of the course element (via the contact) |
| [`indberetningssystem`](#var-mfr_barn_diagnoser-indberetningssystem) | character | code | Reporting system for the diagnosis |
| [`prioriteretfoedselsanmeldelse`](#var-mfr_barn_diagnoser-prioriteretfoedselsanmeldelse) | numeric | code | Priority birth-record indicator |
| **`dw_ek_kontakt`** | character | join key | LPR contact key |
| `dw_ek_forloeb` | character | code | LPR course-element key |
| `dw_id_hjem` | character | code | Home/clinic birth paper-form key |
| `dw_id_doed` | character | code | Stillbirth paper-form key |

- []{#var-mfr_barn_diagnoser-senereafkraeftet}**`senereafkraeftet`:** A pre-LPR3 "Nej" here does not mean the diagnosis was verified, it means the concept of tracking retraction did not exist yet and everything defaults to "Nej". Do not treat pre- and post-cutover "Nej" as equally informative.
- []{#var-mfr_barn_diagnoser-diagnosekode_parent}**`diagnosekode_parent`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_barn_diagnoser-icd10).]{.col-codes}
- []{#var-mfr_barn_diagnoser-diagnosetype_parent}**`diagnosetype_parent`:** [Codes: [DiagnoseType (MFR 2019+ satellite tables)](#cs-mfr_barn_diagnoser-mfr_diagnose_type).]{.col-codes} A narrower set than the full mfr_diagnose_type lookup: only A/B/C/G/H/M are valid here (no K or +), since an add-on cannot itself be a contact reason or another add-on.
- []{#var-mfr_barn_diagnoser-aktionsdiagnose}**`aktionsdiagnose`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_barn_diagnoser-icd10).]{.col-codes}
- []{#var-mfr_barn_diagnoser-indberetningssystem}**`indberetningssystem`:** No value set is listed, same reasoning as `indberetningssystem_barn` in MFR_NYFOEDTE: this column also covers non-LPR paper-form sources, so it is not confirmed to share `lprindberetningssystem`'s exact value set. Confirm with `count(indberetningssystem)` before filtering on it.
- []{#var-mfr_barn_diagnoser-prioriteretfoedselsanmeldelse}**`prioriteretfoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

*No published source gives a data type for 21 of these 21 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_nyfoedt`.

**Joins to other registers:**

- `dw_ek_nyfoedt` joins to **MFR_NYFOEDTE** (many-to-one).
- `dw_ek_kontakt` joins to **MFR_BARN_KONTAKTER** (many-to-one).
- `dw_ek_forloeb` joins to **MFR_BARN_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (2)</summary>

| Code system | Values |
| --- | --- |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |
| `mfr_diagnose_type` | `A` Aktionsdiagnose, `B` Bidiagnose, `C` Komplikation, `G` Grundmorbus, `H` Henvisningsdiagnose, `K` Kontaktårsag, `M` Midlertidig diagnose, `+` Tillægskode, Lokal recidiv, Metastase eller Sideangivelse |

What these code systems are:

- []{#cs-mfr_barn_diagnoser-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- []{#cs-mfr_barn_diagnoser-mfr_diagnose_type}**`mfr_diagnose_type`, DiagnoseType (MFR 2019+ satellite tables):** What role a diagnosis code plays on a Barn_Diagnoser/Mor_Diagnoser row: the action diagnosis for the contact, a secondary diagnosis, a contact reason, or one of several add-on/qualifier roles. Stable across the LPR3 cutover, unlike ProcedureType (see `mfr_procedure_type`). When DiagnoseType is "+", DiagnoseKode is an add-on that only makes sense attached to another diagnosis: that parent diagnosis, its own type, and whether it was later disproven live in DiagnoseKode_Parent, DiagnoseType_Parent and SenereAfkraeftet_Parent on the same row, not in DiagnoseKode itself. `tobaksforbrug`'s DUT* codes and `mfr_fosterpraesentation`'s DUP* codes are exactly this kind of "+" add-on code before the LPR3 cutover.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`mfr_diagnose_type`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://www.digitalsundheddanmark.dk/assets-dsd/media/umro3ua3/dokumentation_foedselsregisteret_2019_og_frem.xlsx).

</details>
