<!-- Generated from schema/registers/lpr_a_sghophold.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_SGHOPHOLD in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_A_SGHOPHOLD%20-%20Landspatientregistret%20%28LPR3%29%20-%20Information%20om%20sygehusophold.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_sygehusophold`** | character | join key | Hospital stay identifier |
| **`pnr`** | character | join key | Personal identification number |

<details>
<summary>All other columns (23)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`dw_sk_sygehusophold`](#var-lpr_a_sghophold-dw_sk_sygehusophold) | character | code | Hospital stay surrogate key |
| `dw_ek_borger` | character | code | Citizen identifier |
| `cprtjek` | character | code | CPR check code |
| `cprtype` | character | code | CPR type code |
| [`borger_koen`](#var-lpr_a_sghophold-borger_koen) | character | code | Citizen sex code |
| [`borger_alder_aar_ind`](#var-lpr_a_sghophold-borger_alder_aar_ind) | numeric | value | Age in years at admission |
| [`borger_bo_reg_ud`](#var-lpr_a_sghophold-borger_bo_reg_ud) | character | code | Region of residence at discharge |
| `sgh_oph_org_reg_ud` | character | code | Organisational region at discharge |
| `sgh_oph_starttidspunkt` | date | date | Hospital stay start |
| `sgh_oph_sluttidspunkt` | date | date | Hospital stay end |
| [`sgh_oph_type`](#var-lpr_a_sghophold-sgh_oph_type) | character | code | Hospital stay type code |
| [`sgh_oph_prioritet`](#var-lpr_a_sghophold-sgh_oph_prioritet) | character | code | Hospital stay priority code |
| [`beh_type_sgh_oph`](#var-lpr_a_sghophold-beh_type_sgh_oph) | character | code | Treatment type code |
| [`flag_beh_type_psykiatri`](#var-lpr_a_sghophold-flag_beh_type_psykiatri) | character | code | Psychiatric treatment flag |
| [`flag_beh_type_somatik`](#var-lpr_a_sghophold-flag_beh_type_somatik) | character | code | Somatic treatment flag |
| [`flag_sgh_type_hosp`](#var-lpr_a_sghophold-flag_sgh_type_hosp) | character | code | Hospital facility flag |
| [`flag_sgh_type_off`](#var-lpr_a_sghophold-flag_sgh_type_off) | character | code | Public facility flag |
| [`flag_sgh_type_prv`](#var-lpr_a_sghophold-flag_sgh_type_prv) | character | code | Private facility flag |
| [`flag_sgh_oph_finansiering_off`](#var-lpr_a_sghophold-flag_sgh_oph_finansiering_off) | character | code | Public financing flag |
| [`flag_sgh_oph_finansiering_prv`](#var-lpr_a_sghophold-flag_sgh_oph_finansiering_prv) | character | code | Private financing flag |
| [`antal_kont_sgh_oph`](#var-lpr_a_sghophold-antal_kont_sgh_oph) | numeric | value | Number of contacts in the stay |
| **[`dw_ek_kontakt_foerste`](#var-lpr_a_sghophold-dw_ek_kontakt_foerste)** | character | join key | First contact identifier |
| **[`dw_ek_kontakt_sidste`](#var-lpr_a_sghophold-dw_ek_kontakt_sidste)** | character | join key | Last contact identifier |

- []{#var-lpr_a_sghophold-dw_sk_sygehusophold}**`dw_sk_sygehusophold`:** A surrogate key distinct from dw_ek_sygehusophold - the SK/EK distinction is not documented, matching mfr_nyfoedte.yaml's own dw_sk_sygehusophold column on lpr_a_kontakt.
- []{#var-lpr_a_sghophold-borger_koen}**`borger_koen`:** Not confirmed to share `koen`'s numeric or `mfr_koen`'s letter encoding.
- []{#var-lpr_a_sghophold-borger_alder_aar_ind}**`borger_alder_aar_ind`:** Age in years at admission (ind = indlaeggelse), by the variable name.
- []{#var-lpr_a_sghophold-borger_bo_reg_ud}**`borger_bo_reg_ud`:** Region of residence at discharge (ud = udskrivelse), by the variable name. Not confirmed to share `reg`'s numbering.
- []{#var-lpr_a_sghophold-sgh_oph_type}**`sgh_oph_type`:** Outpatient vs admission ('Ambulant vs Indlæggelse'), per DST (Nyt om grunddata, 2nd quarter 2025): the LPR3 counterpart of LPR2's c_pattype. The codes are not published: run count() on your delivery. See: [Understand LPR: patient type in LPR3](understand-lpr.qmd#patienttype-lpr3).
- []{#var-lpr_a_sghophold-sgh_oph_prioritet}**`sgh_oph_prioritet`:** Planned vs acute (physical attendance), per DST (Nyt om grunddata, 2nd quarter 2025). The codes are not published: run count() on your delivery.
- []{#var-lpr_a_sghophold-beh_type_sgh_oph}**`beh_type_sgh_oph`:** Treatment type (behandling) for the stay - see the two FLAG_BEH_TYPE_* columns below for the psychiatric/somatic split of the same concept.
- []{#var-lpr_a_sghophold-flag_beh_type_psykiatri}**`flag_beh_type_psykiatri`:** Whether this stay was psychiatric treatment, by the variable name.
- []{#var-lpr_a_sghophold-flag_beh_type_somatik}**`flag_beh_type_somatik`:** Whether this stay was somatic treatment, by the variable name.
- []{#var-lpr_a_sghophold-flag_sgh_type_hosp}**`flag_sgh_type_hosp`:** Whether the responsible facility was a hospital, by the variable name - see flag_sgh_type_off/_PRV for the public/private split.
- []{#var-lpr_a_sghophold-flag_sgh_type_off}**`flag_sgh_type_off`:** Public (offentlig) facility indicator.
- []{#var-lpr_a_sghophold-flag_sgh_type_prv}**`flag_sgh_type_prv`:** Private facility indicator - together with the two columns above this distinguishes public/private hospital/non-hospital care in one stay, the same distinction the newly found PRIV_* register family (not in this schema) covers in full for private hospitals specifically.
- []{#var-lpr_a_sghophold-flag_sgh_oph_finansiering_off}**`flag_sgh_oph_finansiering_off`:** Public financing (finansiering) of the stay, distinct from who ran the facility (FLAG_SGH_TYPE_*).
- []{#var-lpr_a_sghophold-flag_sgh_oph_finansiering_prv}**`flag_sgh_oph_finansiering_prv`:** Private financing of the stay.
- []{#var-lpr_a_sghophold-antal_kont_sgh_oph}**`antal_kont_sgh_oph`:** Number of lpr_a_kontakt rows grouped into this one stay - the count that makes this table more than a simple first/last-contact wrapper.
- []{#var-lpr_a_sghophold-dw_ek_kontakt_foerste}**`dw_ek_kontakt_foerste`:** The first (foerste) contact in the stay, by its name. Presumably a dw_ek_kontakt value in lpr_a_kontakt; DST does not document it. The documented link to lpr_a_kontakt is dw_sk_sygehusophold.
- []{#var-lpr_a_sghophold-dw_ek_kontakt_sidste}**`dw_ek_kontakt_sidste`:** The last (sidste) contact in the stay.

</details>

*No published source gives a data type for 25 of these 25 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_sk_sygehusophold`, `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).
- `dw_sk_sygehusophold` joins to **LPR_A_KONTAKT** (one-to-many).
