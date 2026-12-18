<!-- Generated from schema/registers/boernemaaling.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [BOERNEMAALING in documentation on digitalsundheddanmark.dk](https://www.digitalsundheddanmark.dk/sundhedsdata/registre-og-databaser/nationale-sundhedsregistre/boernedatabasen/)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`cprnummer_encrypted`](#var-boernemaaling-cprnummer_encrypted)** | character | join key | Personal identifier |
| [`alder_maaned`](#var-boernemaaling-alder_maaned) | integer | value | Age in months at measurement |
| [`maaling_dato`](#var-boernemaaling-maaling_dato) | date | date | Measurement date |
| [`hoejde`](#var-boernemaaling-hoejde) | numeric | value | Height (cm) |
| [`vaegt`](#var-boernemaaling-vaegt) | integer | value | Weight (grams) |
| `bmi` | numeric | value | BMI |
| [`skolefase`](#var-boernemaaling-skolefase) | integer | code | School stage |

**Worth knowing about the columns above:**

- []{#var-boernemaaling-cprnummer_encrypted}**`cprnummer_encrypted`:** The child's CPR number, under this name in the order sheet for Sundhedsdatastyrelsen's own research machine; a delivery elsewhere may name it differently, so check with colnames(). The sheet says it can be a replacement CPR number (erstatnings-CPR) as well as a real one. Rename it to `pnr` before joining to DST's registers.
- []{#var-boernemaaling-alder_maaned}**`alder_maaned`:** Age on `maaling_dato`. `skolefase` is computed from this age, not from the child's school grade.
- []{#var-boernemaaling-maaling_dato}**`maaling_dato`:** The date height and weight were measured. Together with the CPR number it identifies a row.
- []{#var-boernemaaling-hoejde}**`hoejde`:** Before school age, the health visitor may report only height or only weight, so 0 occurs and means not measured. Sundhedsdatastyrelsen removes rows where age, height and weight together look unrealistic, using fixed limits per age group (for 5-8 years: 65-170 cm and 10-100 kg).
- []{#var-boernemaaling-vaegt}**`vaegt`:** In grams, not kilograms. Before school age, 0 occurs and means not measured; see `hoejde`.
- []{#var-boernemaaling-skolefase}**`skolefase`:** [Codes: [Skolefase (Børnedatabasen)](#cs-boernemaaling-bdb_skolefase).]{.col-codes} Computed from age at measurement, not from the child's grade: 1 from 60 to under 120 months, 2 from 120 to under 156, 3 from 156 to under 198. 0 marks a row that is not a school measurement, such as a breastfeeding or smoke-exposure record for a small child. A child can have more than one measurement in the same stage.

<details>
<summary>All other columns (24)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`koen`](#var-boernemaaling-koen) | character | code | Sex |
| [`foedselsdato`](#var-boernemaaling-foedselsdato) | date | date | Date of birth |
| `foedselsaargang` | integer | value | Birth year |
| `alder_aar` | integer | value | Age in years at measurement |
| [`bopael_region_foedsel`](#var-boernemaaling-bopael_region_foedsel) | character | code | Region of residence at birth |
| [`bopael_region_amningslut`](#var-boernemaaling-bopael_region_amningslut) | character | code | Region of residence when full breastfeeding ended |
| [`bopael_region_maaling`](#var-boernemaaling-bopael_region_maaling) | character | code | Region of residence at measurement |
| [`amningslut_dato`](#var-boernemaaling-amningslut_dato) | date | date | End of full breastfeeding |
| [`amning_antaldage`](#var-boernemaaling-amning_antaldage) | integer | value | Days of full breastfeeding |
| [`passivrygning`](#var-boernemaaling-passivrygning) | integer | code | Exposure to tobacco smoke at home |
| [`vaegtkategori`](#var-boernemaaling-vaegtkategori) | integer | code | Weight category |
| [`flag_undervaegt`](#var-boernemaaling-flag_undervaegt) | integer | value | Underweight flag |
| `flag_normalvaegt` | integer | value | Normal weight flag |
| `flag_moderatovervaegt` | integer | value | Moderate overweight flag |
| `flag_svaerovervaegt` | integer | value | Severe overweight flag |
| [`uddannelsesinstitution_kode`](#var-boernemaaling-uddannelsesinstitution_kode) | character | code | School code |
| `uddannelsesinstitution_navn` | character | value | School name |
| `uddannelsesinstitution_type` | character | code | School type |
| `uddannelsesinstitution_gyldigfra` | date | date | School code valid from |
| `uddannelsesinstitution_gyldigtil` | date | date | School code valid to |
| `flag_indskoling` | integer | value | Indskoling flag |
| `flag_mellemtrin` | integer | value | Mellemtrin flag |
| `flag_udskoling` | integer | value | Udskoling flag |
| [`sorkode`](#var-boernemaaling-sorkode) | character | code | Reporting unit (SOR code) |

- []{#var-boernemaaling-koen}**`koen`:** [Codes: [Koen (MFR 2019+, letter code)](#cs-boernemaaling-mfr_koen).]{.col-codes} The child's current sex as a letter (M, K or Ukendt), also on older rows. Not DST's numeric `koen` (1/2).
- []{#var-boernemaaling-foedselsdato}**`foedselsdato`:** The child's current date of birth, also on older rows.
- []{#var-boernemaaling-bopael_region_foedsel}**`bopael_region_foedsel`:** The order sheet does not give the code list, so check the values with count() before labelling them. Can be missing when the CPR office does not know where the child lived at birth.
- []{#var-boernemaaling-bopael_region_amningslut}**`bopael_region_amningslut`:** The order sheet does not give the code list, so check the values with count() before labelling them.
- []{#var-boernemaaling-bopael_region_maaling}**`bopael_region_maaling`:** The order sheet does not give the code list, so check the values with count() before labelling them.
- []{#var-boernemaaling-amningslut_dato}**`amningslut_dato`:** One value per child, with no history. Unknown is 9999-12-31, not NA. Dates more than 12 months after birth, or before birth, are set to unknown, because Sundhedsstyrelsen judged longer full breastfeeding unrealistic. Filter out 9999-12-31 before computing durations.
- []{#var-boernemaaling-amning_antaldage}**`amning_antaldage`:** Days from birth to `amningslut_dato`, at most 12 months.
- []{#var-boernemaaling-passivrygning}**`passivrygning`:** [Codes: [Passiv rygning (Børnedatabasen)](#cs-boernemaaling-bdb_passivrygning).]{.col-codes}
- []{#var-boernemaaling-vaegtkategori}**`vaegtkategori`:** Computed by Sundhedsdatastyrelsen from BMI against Sundhedsstyrelsen's 2014 reference curves for children (3rd percentile, IOTF-25 and IOTF-30): underweight, normal weight, moderate overweight or severe overweight. Only for children aged 5 or older, and not when height or weight look unrealistic. The codes are in the lookup table `dimboernemaalingegenskaber`, which the order sheet lists without its values.
- []{#var-boernemaaling-flag_undervaegt}**`flag_undervaegt`:** Whether `vaegtkategori` is underweight on this measurement. The order sheet does not give the values; check them with count().
- []{#var-boernemaaling-uddannelsesinstitution_kode}**`uddannelsesinstitution_kode`:** The school as reported, valid between `uddannelsesinstitution_gyldigfra` and `uddannelsesinstitution_gyldigtil`.
- []{#var-boernemaaling-sorkode}**`sorkode`:** The unit's code in the Sundhedsvæsenets Organisationsregister (SOR).

</details>

*No published source gives a data type for 31 of these 31 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `cprnummer_encrypted`.

**Joins to other registers:**

- `cprnummer_encrypted` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (3)</summary>

| Code system | Values |
| --- | --- |
| `mfr_koen` | `K` Kvinde, `M` Mand, `Ukendt` Ukendt |
| `bdb_passivrygning` | `0` Ukendt/Missing, `1` Ja, `2` Nej, `3` Vil ikke oplyse |
| `bdb_skolefase` | `0` Ukendt, `1` Indskoling, `2` Mellemtrin, `3` Udskoling |

What these code systems are:

- []{#cs-boernemaaling-mfr_koen}**`mfr_koen`, Koen (MFR 2019+, letter code):** Sex as coded in the 2019+ Medical Birth Register (Nyfoedte.Koen_Barn, Koen_Mor, Koen_Far). Not the same encoding as `koen`: that is DST's numeric KOEN_V1_1980 classification (1/2/9), this is Sundhedsdatastyrelsen's own letter code for this register family. Same concept, different authority, different literal values - do not assume a column typed against one resolves against the other. For the child, this is derived from Dim.Borger.KoenID plus, for stillbirths reported on paper, the stillbirth form or the CPR-like number itself - not purely a CPR lookup, since a stillborn child may never receive one. For the mother and father, it is a straight lookup on their own CPR-derived sex, so Koen_Far being "Ukendt" or missing does not imply anything about the birth itself, only that paternal identity was not established.
- []{#cs-boernemaaling-bdb_passivrygning}**`bdb_passivrygning`, Passiv rygning (Børnedatabasen):** Whether a child is exposed to tobacco smoke at home, as recorded in the Danish National Child Health Register.
- []{#cs-boernemaaling-bdb_skolefase}**`bdb_skolefase`, Skolefase (Børnedatabasen):** The school stage a child is in at a height and weight measurement in the Danish National Child Health Register. Sundhedsdatastyrelsen computes it from the child's age on the measurement date, not from the grade the child is in: indskoling from 60 to under 120 months, mellemtrin from 120 to under 156, udskoling from 156 to under 198. Code 0 marks a row that is not a school measurement, such as a breastfeeding or smoke-exposure record for a small child.

Where these values come from:

- **`mfr_koen`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://www.digitalsundheddanmark.dk/assets-dsd/media/umro3ua3/dokumentation_foedselsregisteret_2019_og_frem.xlsx).
- **`bdb_passivrygning`:** [Sundhedsdatastyrelsen: Bestillingsark - Forskermaskinen, sheet BDB](https://filer.sundhedsdata.dk/fskupload/Bestillingsark%20-%20Forskermaskinen.xlsx).
- **`bdb_skolefase`:** [Sundhedsdatastyrelsen: Bestillingsark - Forskermaskinen, sheet BDB](https://filer.sundhedsdata.dk/fskupload/Bestillingsark%20-%20Forskermaskinen.xlsx).

</details>
