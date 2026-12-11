<!-- Generated from schema/registers/mfr_nyfoedte.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFR_NYFOEDTE in documentation on digitalsundheddanmark.dk](https://www.digitalsundheddanmark.dk/sundhedsdata/registre-og-databaser/nationale-sundhedsregistre/foedselsregisteret/)

**More in this guide:** [Pregnancy and birth: which table holds what](pregnancy-and-birth.qmd#tables).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`dw_ek_nyfoedt`](#var-mfr_nyfoedte-dw_ek_nyfoedt)** | character | join key | Newborn key |
| [`levendefoedtdoedfoedt`](#var-mfr_nyfoedte-levendefoedtdoedfoedt) | character | code | Live birth or stillbirth |
| [`gestationsalder`](#var-mfr_nyfoedte-gestationsalder) | numeric | value | Gestational age (days) |
| [`vaegt_barn`](#var-mfr_nyfoedte-vaegt_barn) | numeric | value | Child's birth weight (grams) |
| [`paritet`](#var-mfr_nyfoedte-paritet) | numeric | value | Parity (completed pregnancies, incl. current) |
| **[`cprnummer_barn`](#var-mfr_nyfoedte-cprnummer_barn)** | character | join key | Child's CPR-number |
| `foedselsdato_barn` | date | date | Child's date of birth |

**Worth knowing about the columns above:**

- []{#var-mfr_nyfoedte-dw_ek_nyfoedt}**`dw_ek_nyfoedt`:** One row per newborn, not per birth: a twin birth produces two rows sharing one dw_ek_foedsel but each with its own dw_ek_nyfoedt. Use dw_ek_nyfoedt to join Barn_* satellite tables, dw_ek_foedsel to join Mor_* satellite tables.
- []{#var-mfr_nyfoedte-levendefoedtdoedfoedt}**`levendefoedtdoedfoedt`:** [Codes: [LevendefoedtDoedfoedt (MFR 2019+, live birth vs stillbirth)](#cs-mfr_nyfoedte-mfr_levendefoedt_doedfoedt).]{.col-codes}
- []{#var-mfr_nyfoedte-gestationsalder}**`gestationsalder`:** See: [Pregnancy and birth: gestational age and preterm birth](pregnancy-and-birth.qmd#gestational-age).
- []{#var-mfr_nyfoedte-vaegt_barn}**`vaegt_barn`:** -1 means not stated. Recode before analysis, the same trap as apgarscore above.
- []{#var-mfr_nyfoedte-paritet}**`paritet`:** -1 means not stated. Also note the substitution rule above: this column is not always a direct report, it can be a computed fallback that only sees MFR's own 2005+ history, undercounting a mother's true parity if she had earlier children before 2005 or outside Denmark. See: [Pregnancy and birth: what the parity variable means](pregnancy-and-birth.qmd#parity-definition).
- []{#var-mfr_nyfoedte-cprnummer_barn}**`cprnummer_barn`:** A stillborn child may never receive a real CPR-number. Check ercprnummergyldigt_barn before joining this onward to bef or any other CPR-keyed register.

<details>
<summary>All other columns (64)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_foedsel`** | character | join key | Birth event key |
| [`foedsel`](#var-mfr_nyfoedte-foedsel) | numeric | code | First-born-of-this-birth indicator |
| `foedselsaar` | numeric | value | Birth year |
| [`gestationsalderuger`](#var-mfr_nyfoedte-gestationsalderuger) | numeric | value | Gestational age (full weeks) |
| [`foedested_faktisk`](#var-mfr_nyfoedte-foedested_faktisk) | character | code | Actual place of birth |
| [`foedselsdiagnose_barn`](#var-mfr_nyfoedte-foedselsdiagnose_barn) | character | code | Child's birth diagnosis |
| [`foedselsdiagnose_mor`](#var-mfr_nyfoedte-foedselsdiagnose_mor) | character | code | Mother's birth diagnosis |
| [`kejsersnit`](#var-mfr_nyfoedte-kejsersnit) | character | code | Caesarean section procedure code |
| [`igangsaettelse_medicinsk`](#var-mfr_nyfoedte-igangsaettelse_medicinsk) | character | code | Medical labour induction |
| `igangsaettelse_hsp` | character | code | Labour induction by membrane rupture (HSP) |
| `igangsaettelse_ballonkateter` | character | code | Labour induction by balloon catheter |
| `primaervandafgang` | character | code | Primary rupture of membranes (incl. PROM/PPROM) |
| [`fosterpraesentation`](#var-mfr_nyfoedte-fosterpraesentation) | character | code | Fetal presentation |
| [`antalboernifoedslen`](#var-mfr_nyfoedte-antalboernifoedslen) | numeric | value | Number of children in this birth |
| `antallevendefoedteifoedslen` | numeric | value | Number of live-born children in this birth |
| `antaldoedfoedteifoedslen` | numeric | value | Number of stillborn children in this birth |
| [`barnsnummerifoedslen`](#var-mfr_nyfoedte-barnsnummerifoedslen) | numeric | value | Child's number within this birth |
| [`apgarscore`](#var-mfr_nyfoedte-apgarscore) | numeric | value | 5-minute Apgar score |
| [`laengde_barn`](#var-mfr_nyfoedte-laengde_barn) | numeric | value | Child's birth length (cm) |
| [`hovedomfang`](#var-mfr_nyfoedte-hovedomfang) | numeric | value | Child's head circumference (cm) |
| [`abdominalomfang`](#var-mfr_nyfoedte-abdominalomfang) | numeric | value | Child's abdominal circumference (cm) |
| [`placentavaegt`](#var-mfr_nyfoedte-placentavaegt) | numeric | value | Placental weight (grams) |
| [`vaegt_mor`](#var-mfr_nyfoedte-vaegt_mor) | numeric | value | Mother's pre-pregnancy weight (kg) |
| [`hoejde_mor`](#var-mfr_nyfoedte-hoejde_mor) | numeric | value | Mother's pre-pregnancy height (cm) |
| [`bmi_mor`](#var-mfr_nyfoedte-bmi_mor) | numeric | value | Mother's pre-pregnancy BMI |
| [`tobaksforbrug`](#var-mfr_nyfoedte-tobaksforbrug) | character | code | Mother's smoking status in pregnancy |
| [`ansvarligregion_geo_kode`](#var-mfr_nyfoedte-ansvarligregion_geo_kode) | character | code | Geographic region of the reporting institution (code) |
| `ansvarligregion_geo_tekst` | character | derived | Geographic region of the reporting institution (text) |
| `ansvarligregion_org_kode` | character | code | Organisational region of the reporting hospital (code) |
| `ansvarligregion_org_tekst` | character | derived | Organisational region of the reporting hospital (text) |
| [`ansvarliginstitution_kode`](#var-mfr_nyfoedte-ansvarliginstitution_kode) | character | code | Reporting institution (code) |
| `ansvarliginstitution_tekst` | character | derived | Reporting institution (text) |
| `ansvarliginstitution_kodetype` | character | code | Code type of AnsvarligInstitution_Kode |
| `sor_ejerenhedstype` | character | code | SOR owner type (public/private) of the reporting unit |
| `sor_sundhedsinstitution` | character | code | SOR health institution code |
| `sor_enhed` | character | code | SOR unit code |
| `shak_sygehus` | character | code | SHAK hospital code (4 characters) |
| `shak_afdeling` | character | code | SHAK department code (6 characters) |
| `shak_afsnit` | character | code | SHAK ward code (7 characters) |
| [`doedfoersteaar_barn`](#var-mfr_nyfoedte-doedfoersteaar_barn) | numeric | value | Days to the child's death within its first year of life |
| [`doedfoersteaar_mor`](#var-mfr_nyfoedte-doedfoersteaar_mor) | numeric | value | Days from birth to the mother's death within the first year after |
| [`ercprnummergyldigt_barn`](#var-mfr_nyfoedte-ercprnummergyldigt_barn) | character | code | Validity type of the child's CPR-number |
| [`koen_barn`](#var-mfr_nyfoedte-koen_barn) | character | code | Child's sex |
| `foedselstidspunkt` | character | value | Child's time of birth |
| [`kilde_barn`](#var-mfr_nyfoedte-kilde_barn) | character | code | Source of the child's birth record |
| [`indberetningssystem_barn`](#var-mfr_nyfoedte-indberetningssystem_barn) | character | code | Reporting system for the child's birth contact |
| [`dw_ek_kontakt_barn`](#var-mfr_nyfoedte-dw_ek_kontakt_barn) | character | code | Child's LPR birth contact key |
| `dw_id_hjem_barn` | character | code | Home/clinic birth paper-form key |
| `dw_id_doed_barn` | character | code | Stillbirth paper-form key |
| **[`cprnummer_mor`](#var-mfr_nyfoedte-cprnummer_mor)** | character | join key | Mother's CPR-number |
| [`ercprnummergyldigt_mor`](#var-mfr_nyfoedte-ercprnummergyldigt_mor) | character | code | Validity type of the mother's CPR-number |
| [`koen_mor`](#var-mfr_nyfoedte-koen_mor) | character | code | Sex on the mother's CPR-like number |
| `foedselsdato_mor` | date | date | Mother's date of birth |
| `alder_mor` | numeric | value | Mother's age at the child's birth |
| [`bopaelskommune_mor`](#var-mfr_nyfoedte-bopaelskommune_mor) | character | code | Mother's municipality of residence at the child's birth |
| [`bopaelsregion_mor`](#var-mfr_nyfoedte-bopaelsregion_mor) | character | code | Mother's region of residence at the child's birth |
| [`kilde_mor`](#var-mfr_nyfoedte-kilde_mor) | character | code | Source of the mother's record |
| `dw_ek_kontakt_mor` | character | code | Mother's LPR birth contact key |
| **`cprnummer_far`** | character | join key | Father's CPR-number |
| [`ercprnummergyldigt_far`](#var-mfr_nyfoedte-ercprnummergyldigt_far) | character | code | Validity type of the father's CPR-number |
| [`koen_far`](#var-mfr_nyfoedte-koen_far) | character | code | Sex on the father's CPR-like number |
| `foedselsdato_far` | date | date | Father's date of birth |
| `alder_far` | numeric | value | Father's age at the child's birth |
| [`kilde_far`](#var-mfr_nyfoedte-kilde_far) | character | code | Source of the father's record |

- []{#var-mfr_nyfoedte-foedsel}**`foedsel`:** Filter to `foedsel == 1` to count births instead of newborns: a twin birth otherwise contributes two rows to any count of "births".
- []{#var-mfr_nyfoedte-gestationsalderuger}**`gestationsalderuger`:** See: [Pregnancy and birth: gestational age and preterm birth](pregnancy-and-birth.qmd#gestational-age).
- []{#var-mfr_nyfoedte-foedested_faktisk}**`foedested_faktisk`:** [Codes: [Foedested_Faktisk (MFR 2019+, actual place of birth)](#cs-mfr_nyfoedte-mfr_foedested_faktisk).]{.col-codes}
- []{#var-mfr_nyfoedte-foedselsdiagnose_barn}**`foedselsdiagnose_barn`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_nyfoedte-icd10).]{.col-codes} D-prefixed like LPR (e.g. DZ389), not the plain WHO code cancer/ dodsaars use. See [ICD codes and the D-prefix](understand-lpr.qmd#d-prefix-not-everywhere).
- []{#var-mfr_nyfoedte-foedselsdiagnose_mor}**`foedselsdiagnose_mor`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_nyfoedte-icd10).]{.col-codes}
- []{#var-mfr_nyfoedte-kejsersnit}**`kejsersnit`:** An open SKS procedure code space, not a small enumerated set: no value set is listed here because the underlying classification is the general SKS procedure catalogue, not a birth-specific value list. A non-missing value means a caesarean happened; treat the specific KMCA* variant as a procedure detail, not a category to enumerate.
- []{#var-mfr_nyfoedte-igangsaettelse_medicinsk}**`igangsaettelse_medicinsk`:** Multiple induction methods can co-occur and are reported as separate indicator columns (this one, igangsaettelse_hsp, igangsaettelse_ballonkateter): they are not mutually exclusive categories of one variable.
- []{#var-mfr_nyfoedte-fosterpraesentation}**`fosterpraesentation`:** [Codes: [Fosterpraesentation (MFR, fetal presentation at birth)](#cs-mfr_nyfoedte-mfr_fosterpraesentation).]{.col-codes}
- []{#var-mfr_nyfoedte-antalboernifoedslen}**`antalboernifoedslen`:** See: [Pregnancy and birth: how multiple births appear](pregnancy-and-birth.qmd#multiples-records).
- []{#var-mfr_nyfoedte-barnsnummerifoedslen}**`barnsnummerifoedslen`:** See: [Pregnancy and birth: how multiple births appear](pregnancy-and-birth.qmd#multiples-records).
- []{#var-mfr_nyfoedte-apgarscore}**`apgarscore`:** -1 means not stated, not a real score - exclude or recode before computing a mean. Every stillbirth is set to 0 by definition, not -1: a naive "average Apgar score" across levendefoedtdoedfoedt values will be pulled down by stillbirths unless filtered first.
- []{#var-mfr_nyfoedte-laengde_barn}**`laengde_barn`:** -1 means not stated. Recode before analysis, the same trap as apgarscore above.
- []{#var-mfr_nyfoedte-hovedomfang}**`hovedomfang`:** -1 means not stated. Recode before analysis, the same trap as apgarscore above.
- []{#var-mfr_nyfoedte-abdominalomfang}**`abdominalomfang`:** -1 means not stated. Recode before analysis, the same trap as apgarscore above.
- []{#var-mfr_nyfoedte-placentavaegt}**`placentavaegt`:** -1 means not stated. Recode before analysis, the same trap as apgarscore above.
- []{#var-mfr_nyfoedte-vaegt_mor}**`vaegt_mor`:** -1 means not stated. Recode before analysis, the same trap as apgarscore above.
- []{#var-mfr_nyfoedte-hoejde_mor}**`hoejde_mor`:** -1 means not stated. Recode before analysis, the same trap as apgarscore above.
- []{#var-mfr_nyfoedte-bmi_mor}**`bmi_mor`:** -1.0 means not stated, and is computed from vaegt_mor/hoejde_mor: if either of those is itself -1 (not stated), this column will be too. In the older 1997-2018 table (mfr), the mother's BMI, height and weight only exist from 2003: DST's variable list for MFR has no BMI_MODER, HOEJDE_MODER or VAEGT_MODER for 1997-2002. So BMI before 2003 is missing because the field did not exist, which is a different kind of missing from this -1 sentinel.
- []{#var-mfr_nyfoedte-tobaksforbrug}**`tobaksforbrug`:** [Codes: [Tobaksforbrug / rygestatus (MFR, mother's smoking status in pregnancy)](#cs-mfr_nyfoedte-tobaksforbrug).]{.col-codes}
- []{#var-mfr_nyfoedte-ansvarligregion_geo_kode}**`ansvarligregion_geo_kode`:** Not the same numbering as DST's own `reg` code system (which uses 81-84): this is Sundhedsdatastyrelsen's organisational region code, a different value space, despite both being called "region". Do not join or compare against `reg` without confirming the mapping first. Missing for some home and clinic births.
- []{#var-mfr_nyfoedte-ansvarliginstitution_kode}**`ansvarliginstitution_kode`:** The code TYPE flips at the LPR3 cutover (Feb/March 2019): a SHAK hospital-department code before it, a SOR health-institution code after. ansvarliginstitution_kodetype says which one a given row holds - check it before comparing codes across the boundary, since a SHAK code and a SOR code for the same physical hospital do not look alike.
- []{#var-mfr_nyfoedte-doedfoersteaar_barn}**`doedfoersteaar_barn`:** NULL means no death within the first year, it is not a missing-data code.
- []{#var-mfr_nyfoedte-doedfoersteaar_mor}**`doedfoersteaar_mor`:** NULL means no death within that year, it is not a missing-data code.
- []{#var-mfr_nyfoedte-ercprnummergyldigt_barn}**`ercprnummergyldigt_barn`:** [Codes: [ErCPRnummerGyldigt (MFR 2019+, CPR-number validity type)](#cs-mfr_nyfoedte-mfr_er_cprnummer_gyldigt).]{.col-codes}
- []{#var-mfr_nyfoedte-koen_barn}**`koen_barn`:** [Codes: [Koen (MFR 2019+, letter code)](#cs-mfr_nyfoedte-mfr_koen).]{.col-codes}
- []{#var-mfr_nyfoedte-kilde_barn}**`kilde_barn`:** [Codes: [Kilde_Barn (MFR 2019+, source of the child's birth record)](#cs-mfr_nyfoedte-mfr_kilde_barn).]{.col-codes}
- []{#var-mfr_nyfoedte-indberetningssystem_barn}**`indberetningssystem_barn`:** No value set is listed: unlike `lprindberetningssystem` on the LPR3 tables, Sundhedsdatastyrelsen's own documentation gives only two examples here, not a closed list, and this column's values are not confirmed to be identical to lprindberetningssystem's ("LPR3", "MiniPAS", "LPR2", "LPR1") since this column also has to cover the non-LPR paper-form sources (kilde_barn = 2 or 3). Confirm with `count(indberetningssystem_barn)` before filtering on it.
- []{#var-mfr_nyfoedte-dw_ek_kontakt_barn}**`dw_ek_kontakt_barn`:** Only populated for LPR-sourced births (kilde_barn = 1): NULL for the home-birth and stillbirth paper-form cases, which have no LPR contact to key against. A join to lpr_a_kontakt on this column silently drops every paper-form birth.
- []{#var-mfr_nyfoedte-cprnummer_mor}**`cprnummer_mor`:** Since 2019, a birth counts even if the mother has no Danish CPR-number. Check ercprnummergyldigt_mor before joining this onward.
- []{#var-mfr_nyfoedte-ercprnummergyldigt_mor}**`ercprnummergyldigt_mor`:** [Codes: [ErCPRnummerGyldigt (MFR 2019+, CPR-number validity type)](#cs-mfr_nyfoedte-mfr_er_cprnummer_gyldigt).]{.col-codes}
- []{#var-mfr_nyfoedte-koen_mor}**`koen_mor`:** [Codes: [Koen (MFR 2019+, letter code)](#cs-mfr_nyfoedte-mfr_koen).]{.col-codes}
- []{#var-mfr_nyfoedte-bopaelskommune_mor}**`bopaelskommune_mor`:** [Codes: [Kommunekode (municipality code)](#cs-mfr_nyfoedte-kom).]{.col-codes}
- []{#var-mfr_nyfoedte-bopaelsregion_mor}**`bopaelsregion_mor`:** Same caution as ansvarligregion_geo_kode: this does not look like DST's own `reg` numbering (81-84). Not confirmed against `reg`, do not assume they are the same code space.
- []{#var-mfr_nyfoedte-kilde_mor}**`kilde_mor`:** [Codes: [Kilde_Mor / Kilde_Far (MFR 2019+, source of the parent's record)](#cs-mfr_nyfoedte-mfr_kilde_forael).]{.col-codes}
- []{#var-mfr_nyfoedte-ercprnummergyldigt_far}**`ercprnummergyldigt_far`:** [Codes: [ErCPRnummerGyldigt (MFR 2019+, CPR-number validity type)](#cs-mfr_nyfoedte-mfr_er_cprnummer_gyldigt).]{.col-codes}
- []{#var-mfr_nyfoedte-koen_far}**`koen_far`:** [Codes: [Koen (MFR 2019+, letter code)](#cs-mfr_nyfoedte-mfr_koen).]{.col-codes}
- []{#var-mfr_nyfoedte-kilde_far}**`kilde_far`:** [Codes: [Kilde_Mor / Kilde_Far (MFR 2019+, source of the parent's record)](#cs-mfr_nyfoedte-mfr_kilde_forael).]{.col-codes} "9 = Uoplyst" (unknown paternity) is a real, common value here, not a data-quality problem to filter out - see the `mfr_kilde_forael` code system.

</details>

*No published source gives a data type for 71 of these 71 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `cprnummer_barn`.

**Joins to other registers:**

- `cprnummer_barn` joins to **BEF** (many-to-one).
- `dw_ek_kontakt_barn` joins to **LPR_A_KONTAKT** (many-to-one).

<details>
<summary>Value sets for the coded columns (10)</summary>

| Code system | Values |
| --- | --- |
| `mfr_levendefoedt_doedfoedt` | `1` Levendefødt, `2` Dødfødt |
| `mfr_foedested_faktisk` | `1` Hospital, `2` Fødeklinik, `3` Hjem, `4` Uden for hospital, fødeklinik og hjem, `9` Uoplyst |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |
| `mfr_fosterpraesentation` | `DUP01` regelmæssig baghovedstilling, `RGAD01` regelmæssig baghovedstilling, `DUP02` uregelmæssig baghovedstilling, `RGAD02` uregelmæssig baghovedstilling, `DUP03` dyb tværstand, `RGAD03` dyb tværstand, `DUP04` forissepræsentation, `RGAD04` forissepræsentation, `DUP05` pandepræsentation, `RGAD05` pandepræsentation, `DUP06` ansigtspræsentation, `RGAD06` ansigtspræsentation, `DUP07` ren sædepræsentation, `RGAD07` ren sædepræsentation, `DUP08` fuldstændig sæde-fod-præsentation, `RGAD08` fuldstændig sæde-fod-præsentation, `DUP09` ufuldstændig sæde-fod-præsentation, `RGAD09` ufuldstændig sæde-fod-præsentation, `DUP10` fodpræsentation, `RGAD10` fodpræsentation, `DUP11` anden underkropspræsentation, `RGAD11` anden underkropspræsentation, `DUP12` tværleje/skråleje, `RGAD12` tværleje/skråleje, `DUP13` høj lige stand, `RGAD13` høj lige stand, `DUP14` asynklitisk hovedpræsentation, `RGAD14` asynklitisk hovedpræsentation, `DUP15` uspecificeret hovedpræsentation, `RGAD15` uspecificeret hovedpræsentation, `DUP16` uspecificeret underkropspræsentation, `RGAD16` uspecificeret underkropspræsentation, `DUP99` fosterpræsentation uden specifikation, `RGAD99` fosterpræsentation uoplyst |
| `tobaksforbrug` | `DUT00` Moder ryger ikke, `RGAB00` moder ryger ikke, `DUT10` Moder ophørt med rygning i 1. trimester, `RGAB10` moder ophørt med rygning i 1. trimester, `DUT11` Moder ophørt med rygning efter 1. trimester, `RGAB11` moder ophørt med rygning efter 1. trimester, `DUT20` Moder ryger op til 5 cigaretter dagligt, `RGAB20` moder ryger op til 5 cigaretter dagligt, `DUT21` Moder ryger fra 6-10 cigaretter dagligt, `RGAB21` moder ryger fra 6-10 cigaretter dagligt, `DUT22` Moder ryger fra 11-20 cigaretter dagligt, `RGAB22` moder ryger fra 11-20 cigaretter dagligt, `DUT23` Moder ryger over 20 cigaretter dagligt, `RGAB23` moder ryger over 20 cigaretter dagligt, `DUT29` Moder ryger, mængde ikke oplyst, `RGAB29` moder ryger, mængde ikke oplyst, `DUT99` Moders rygestatus uoplyst, `RGAB99` moders rygestatus uoplyst |
| `mfr_er_cprnummer_gyldigt` | `Gyldig hos CPR` Gyldig hos CPR, `Udgået hos CPR` Udgået hos CPR, `Erstatnings CPR` Erstatnings CPR, `Fiktivt` Fiktivt, `Andet CPR` Andet CPR |
| `mfr_koen` | `K` Kvinde, `M` Mand, `Ukendt` Ukendt |
| `mfr_kilde_barn` | `1` Landspatientregisteret (LPR), `2` Hjemmefødselsblanket, `3` Dødfødselsblanket |
| `kom` | Not listed here - see [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) |
| `mfr_kilde_forael` | `1` Landspatientregisteret (LPR), `2` Hjemmefødselsblanket, `3` Dødfødselsblanket, `4` CPR, `9` Uoplyst |

What these code systems are:

- []{#cs-mfr_nyfoedte-mfr_levendefoedt_doedfoedt}**`mfr_levendefoedt_doedfoedt`, LevendefoedtDoedfoedt (MFR 2019+, live birth vs stillbirth):** Whether the row in the 2019+ Medical Birth Register is a live birth or a stillbirth. For 1997-2018 DST titles its main MFR dataset "Levendefødte" (live births) and delivers extra detail on stillbirths in MFRDFOED ("Dødsfødsler"), one of several datasets DST cuts from the same register. DST does not say whether stillborn children also have rows in MFR. The 2019+ Nyfoedte table holds both outcomes in one table. A query written against the old 1997-2018 "Levendefødte" table may have relied on that table being DST's live-births dataset. The same query pointed at `mfr_nyfoedte` without `LevendefoedtDoedfoedt == 1` will silently pull in stillbirths too. Apgarscore is set to 0 for every stillbirth rather than left missing, which will also distort a naive mean/summary of Apgar scores computed without this filter.
- []{#cs-mfr_nyfoedte-mfr_foedested_faktisk}**`mfr_foedested_faktisk`, Foedested_Faktisk (MFR 2019+, actual place of birth):** Where the child was actually born (as opposed to which institution reported the birth). A DST-local derived classification, not a raw SKS code: Sundhedsdatastyrelsen computes it from a mix of the SKS result code RGAE* (rows reported through LPR3) and the birth diagnosis code (FoedselsDiagnose_Barn, DZ38*/DZ381*/etc, for older or paper-reported rows), with several source-specific rules layered on top. The derivation changes at the LPR3 cutover (Feb/March 2019) and again at a 2012 boundary within the pre-LPR3 period. Do not try to derive this yourself from FoedselsDiagnose_Barn alone: the mapping from birth-diagnosis code to actual birthplace changed at two different boundaries (2012, and the LPR3 cutover in Feb/March 2019), and Sundhedsdatastyrelsen has already resolved that history into this single column. Recomputing it from the diagnosis code with only the current (post-2019) mapping will misclassify pre-2012 home births as "outside hospital, birth clinic and home".
- []{#cs-mfr_nyfoedte-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- []{#cs-mfr_nyfoedte-mfr_fosterpraesentation}**`mfr_fosterpraesentation`, Fosterpraesentation (MFR, fetal presentation at birth):** The child's position in the uterus during birth, as coded in the Medical Birth Register (Nyfoedte.Fosterpraesentation, and the Barn satellite tables). Same dual-prefix pattern as `tobaksforbrug`: DUP* is a diagnosis add-on code used before the LPR3 cutover (Feb/March 2019), RGAD* is a result code (result type RDA34) used from that cutover on. The numeric suffix is identical across both, only the prefix changed. Recorded on the child's own fødselskontakt (or as an add-on to it before LPR3), not the mother's, even though fetal presentation is clinically a fact about the pregnancy and delivery. Join through DW_EK_Nyfoedt if cross-referencing against Barn_* satellite tables, not DW_EK_Foedsel.
- []{#cs-mfr_nyfoedte-tobaksforbrug}**`tobaksforbrug`, Tobaksforbrug / rygestatus (MFR, mother's smoking status in pregnancy):** The mother's tobacco use during pregnancy, as coded in the Medical Birth Register (Nyfoedte.Tobaksforbrug, and the Mor satellite tables). Two SKS code families cover the exact same nine categories: DUT* is a diagnosis add-on code, used for rows reported before the LPR3 cutover in Feb/March 2019; RGAB* is a result code (result type RDA25), used from that cutover on. The numeric suffix is identical across both (DUT20 and RGAB20 mean the same thing), only the prefix and reporting mechanism changed. Smoking in pregnancy went through three encodings in the Medical Birth Register, not one stable variable. 1991-1996: smoker or non-smoker only, recorded by the midwife at the first antenatal visit (Lindbo et al. 2022, Clin Epidemiol 14:901-910, doi:10.2147/CLEP.S368826). From 1997: the nine categories in this code system. In DST's 1997-2018 table they arrive as bare two-digit codes (see mfr_rygerstatus); in the 2019+ data as DUT* before the LPR3 cutover and RGAB* after it. When multiple smoking-status sources exist for the same birth, Sundhedsdatastyrelsen resolves them in a fixed order (result/add-on tied to the primary birth record over other records, "komplet" over "inkomplet" reporting status, then the heaviest smoking category over lighter ones) - see the MFR 2019+ documentation for the exact tie-break rules if you need to reproduce Tobaksforbrug from the underlying satellite tables yourself.
- []{#cs-mfr_nyfoedte-mfr_er_cprnummer_gyldigt}**`mfr_er_cprnummer_gyldigt`, ErCPRnummerGyldigt (MFR 2019+, CPR-number validity type):** What kind of number sits in CPRnummer_Barn / CPRnummer_Mor / CPRnummer_Far in the 2019+ Medical Birth Register: a real, currently active CPR-number, one that used to be valid, a stand-in issued for someone the CPR system cannot yet or can no longer resolve, a known test number, or something else. Shared code across all three person columns. Only "Gyldig hos CPR" is guaranteed to resolve when joining to `bef` or any other CPR-keyed register: an "Udgået hos CPR" number identifies a real person but under a number CPR itself has since retired (e.g. after a birth-date correction), while "Erstatnings CPR" and "Fiktivt" numbers were never real CPR-numbers at all and will join to nothing. Check this column before joining CPRnummer_Barn, _Mor, or _Far onwards, rather than assuming every value in those columns is a working key.
- []{#cs-mfr_nyfoedte-mfr_koen}**`mfr_koen`, Koen (MFR 2019+, letter code):** Sex as coded in the 2019+ Medical Birth Register (Nyfoedte.Koen_Barn, Koen_Mor, Koen_Far). Not the same encoding as `koen`: that is DST's numeric KOEN_V1_1980 classification (1/2/9), this is Sundhedsdatastyrelsen's own letter code for this register family. Same concept, different authority, different literal values - do not assume a column typed against one resolves against the other. For the child, this is derived from Dim.Borger.KoenID plus, for stillbirths reported on paper, the stillbirth form or the CPR-like number itself - not purely a CPR lookup, since a stillborn child may never receive one. For the mother and father, it is a straight lookup on their own CPR-derived sex, so Koen_Far being "Ukendt" or missing does not imply anything about the birth itself, only that paternal identity was not established.
- []{#cs-mfr_nyfoedte-mfr_kilde_barn}**`mfr_kilde_barn`, Kilde_Barn (MFR 2019+, source of the child's birth record):** Which of the three data sources produced this newborn's row in the 2019+ Medical Birth Register (Nyfoedte.Kilde_Barn): the hospital reporting system, or one of two paper forms for cases the reporting system does not reach. Narrower than the parents' Kilde_Mor/Kilde_Far code, which has two extra values ("from CPR" and "not stated") that do not apply to the child's own birth record - see `mfr_kilde_forael` for those. This value gates which other columns are populated at all. `DW_EK_Kontakt_Barn` is only set when this is "1"; `DW_ID_Hjem_Barn` only when this is "2"; and `DW_ID_Doed_Barn` when this is "3" (or when a paper stillbirth form supplements an LPR3 birth record). A join to `Barn_Kontakter` or any other LPR-sourced satellite table will silently return nothing for rows where Kilde_Barn is "2" or "3", since those children have no LPR contact at all.
- []{#cs-mfr_nyfoedte-kom}**`kom`, Kommunekode (municipality code):** Municipality of residence. Three-digit codes. 98 municipalities since the 2007 reform, which replaced the previous 271. Christiansø (411) is not under a municipality but administered directly by the state. These codes are valid from 1 January 2007. A study reaching further back needs the pre-reform classification, where the same number can mean a different municipality: 707 and 849 are reused, and today mean Norddjurs and Jammerbugt. The code list in this guide (on Find a variable) is the post-2007 set, the 98 municipalities plus Christiansø (411), which a `kom` column can hold although it is not a municipality. DST's classification has all 278 codes from both sides of the reform: use it for years before 2007.
- []{#cs-mfr_nyfoedte-mfr_kilde_forael}**`mfr_kilde_forael`, Kilde_Mor / Kilde_Far (MFR 2019+, source of the parent's record):** Which data source a parent's information came from in the 2019+ Medical Birth Register (Nyfoedte.Kilde_Mor, Kilde_Far). Shared code between mother and father: both columns document the identical five values. Wider than the child's own Kilde_Barn code, which lacks "from CPR" and "not stated" since a birth always has a determinable source but a parent's identity sometimes does not. "9 = Uoplyst" exists for a parent (most often the father) but has no counterpart on the child's own Kilde_Barn: a birth with no determinable source simply is not in the register at all. Treat Kilde_Far == "9" as a real, common case (unknown paternity), not a data-quality flag to filter out.

Where these values come from:

- **`mfr_levendefoedt_doedfoedt`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://www.digitalsundheddanmark.dk/assets-dsd/media/umro3ua3/dokumentation_foedselsregisteret_2019_og_frem.xlsx).
- **`mfr_foedested_faktisk`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://www.digitalsundheddanmark.dk/assets-dsd/media/umro3ua3/dokumentation_foedselsregisteret_2019_og_frem.xlsx).
- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`mfr_fosterpraesentation`:** [Sundhedsdatastyrelsen: SKS Browser, classification res.praesent / dia DUP (fosterpræsentation)](https://medinfo.dk/sks/brows.php).
- **`tobaksforbrug`:** [Sundhedsdatastyrelsen: SKS Browser, classification res.tobaksgrav / dia DUT (tobaksforbrug)](https://medinfo.dk/sks/brows.php).
- **`mfr_er_cprnummer_gyldigt`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://www.digitalsundheddanmark.dk/assets-dsd/media/umro3ua3/dokumentation_foedselsregisteret_2019_og_frem.xlsx).
- **`mfr_koen`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://www.digitalsundheddanmark.dk/assets-dsd/media/umro3ua3/dokumentation_foedselsregisteret_2019_og_frem.xlsx).
- **`mfr_kilde_barn`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://www.digitalsundheddanmark.dk/assets-dsd/media/umro3ua3/dokumentation_foedselsregisteret_2019_og_frem.xlsx).
- **`kom`:** [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e6e3c1d3-df3b-4e69-bc2b-c5d3f343833ccsv_da)).
- **`mfr_kilde_forael`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://www.digitalsundheddanmark.dk/assets-dsd/media/umro3ua3/dokumentation_foedselsregisteret_2019_og_frem.xlsx).

</details>
