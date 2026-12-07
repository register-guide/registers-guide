<!-- Generated from schema/registers/mfrhjmfo.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRHJMFO in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/MFRHJMFO%20-%20Hjemmef%C3%B8dsler%20fra%20det%20medicinske%20f%C3%B8dselsregister.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`fk_mfr`](#var-mfrhjmfo-fk_mfr)** | character | join key |  |

**Worth knowing about the columns above:**

- []{#var-mfrhjmfo-fk_mfr}**`fk_mfr`:** By its name, a foreign key back to mfr.yaml's own row for this birth. The exact column it matches on mfr.yaml's side (assumed here to be cpr_barn, mfr.yaml's own join_keys) is not confirmed by either variable list, since neither page documents the join.

<details>
<summary>All other columns (31)</summary>

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| **`cpr_moder`** | character | join key |  |  |
| `foedselsdato` | date | date |  |  |
| `foedselsklokkeslaet` | character | value |  |  |
| [`koen_barn`](#var-mfrhjmfo-koen_barn) | character | code |  |  |
| `levende_eller_doedfoedt` | character | code |  |  |
| `enkelt_eller_flerfoldsfoedsel` | character | code |  |  |
| [`barnsnummer_flerfoldsfoedsel`](#var-mfrhjmfo-barnsnummer_flerfoldsfoedsel) | numeric | value |  | 1997 to 2008 |
| `gestationsalder_uger` | numeric | value |  |  |
| [`gestationsalder_dage_efter_uger`](#var-mfrhjmfo-gestationsalder_dage_efter_uger) | numeric | value |  |  |
| [`terminsdato`](#var-mfrhjmfo-terminsdato) | date | date |  |  |
| `paritet` | numeric | value |  |  |
| `normal_graviditet` | character | code |  | 2002 to 2018 |
| [`risikofaktorer`](#var-mfrhjmfo-risikofaktorer) | character | value |  |  |
| [`rygerstatus_moder`](#var-mfrhjmfo-rygerstatus_moder) | character | code |  |  |
| `vaegt_barn` | numeric | value |  |  |
| `laengde_barn` | numeric | value |  |  |
| `hovedomfang` | numeric | value |  |  |
| `abdominalomfang` | numeric | value |  |  |
| `placentavaegt` | numeric | value |  |  |
| `apgarscore_efter5minutter` | numeric | value |  |  |
| [`tegn_paa_asphxi`](#var-mfrhjmfo-tegn_paa_asphxi) | character | code |  |  |
| [`fosterpraesentation`](#var-mfrhjmfo-fosterpraesentation) | character | code |  |  |
| [`misdannelser`](#var-mfrhjmfo-misdannelser) | character | code |  |  |
| [`amnitomi_under_foedsel_hsp`](#var-mfrhjmfo-amnitomi_under_foedsel_hsp) | character | code | AMNITOMI_UNDER_FOEDSEL_HSP |  |
| `episiotomi` | character | code |  |  |
| [`foedselskoder`](#var-mfrhjmfo-foedselskoder) | character | code |  |  |
| [`besoeghosjordemoder`](#var-mfrhjmfo-besoeghosjordemoder) | character | value |  |  |
| [`besoeghoslaege`](#var-mfrhjmfo-besoeghoslaege) | character | value |  |  |
| [`besoeghosspeciallaege`](#var-mfrhjmfo-besoeghosspeciallaege) | character | value |  |  |
| `institution_intern` | character | code |  |  |
| [`times`](#var-mfrhjmfo-times) | numeric | value |  |  |

- []{#var-mfrhjmfo-koen_barn}**`koen_barn`:** Value codes not given by DST's page - not confirmed to share `koen` or `mfr_koen`'s encoding.
- []{#var-mfrhjmfo-barnsnummer_flerfoldsfoedsel}**`barnsnummer_flerfoldsfoedsel`:** Not continuously available across its own 1997-2008 window: check per-year before assuming this column exists for a given year.
- []{#var-mfrhjmfo-gestationsalder_dage_efter_uger}**`gestationsalder_dage_efter_uger`:** The remainder days beyond gestationsalder_uger's whole weeks, by the variable name.
- []{#var-mfrhjmfo-terminsdato}**`terminsdato`:** Estimated due date, by the variable name. Not available for year 2000 specifically.
- []{#var-mfrhjmfo-risikofaktorer}**`risikofaktorer`:** Not available for year 2003 specifically.
- []{#var-mfrhjmfo-rygerstatus_moder}**`rygerstatus_moder`:** The mother's smoking status for home births specifically. Not confirmed to share `tobaksforbrug`'s DUT*/RGAB* SKS coding: this register predates the 2019+ restructuring entirely and DST's page gives no value definitions to check against.
- []{#var-mfrhjmfo-tegn_paa_asphxi}**`tegn_paa_asphxi`:** Signs of asphyxia (birth asphyxia), by the variable name.
- []{#var-mfrhjmfo-fosterpraesentation}**`fosterpraesentation`:** Fetal presentation for home births specifically. Not confirmed to share `mfr_fosterpraesentation`'s DUP*/RGAD* SKS coding: this register predates the 2019+ restructuring entirely.
- []{#var-mfrhjmfo-misdannelser}**`misdannelser`:** Congenital malformations, by the variable name.
- []{#var-mfrhjmfo-amnitomi_under_foedsel_hsp}**`amnitomi_under_foedsel_hsp`:** Membrane rupture during labour (HSP), by the variable name - the same induction method mfr_nyfoedte.yaml's Igangsaettelse_HSP describes for the 2019+ era.
- []{#var-mfrhjmfo-foedselskoder}**`foedselskoder`:** Plural in name; likely holds more than one delivery-related code per row rather than a single simple value, but this is not confirmed.
- []{#var-mfrhjmfo-besoeghosjordemoder}**`besoeghosjordemoder`:** Visit(s) to a midwife, by the variable name.
- []{#var-mfrhjmfo-besoeghoslaege}**`besoeghoslaege`:** Visit(s) to a doctor (general practitioner), by the variable name.
- []{#var-mfrhjmfo-besoeghosspeciallaege}**`besoeghosspeciallaege`:** Visit(s) to a specialist doctor, by the variable name.
- []{#var-mfrhjmfo-times}**`times`:** Hours, by the variable name - possibly labour duration, not confirmed.

</details>

*No published source gives a data type for 32 of these 32 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `fk_mfr`.

**Joins to other registers:**

- `fk_mfr` joins to **MFR** (one-to-one).
- `cpr_moder` joins to **BEF** (many-to-one).
