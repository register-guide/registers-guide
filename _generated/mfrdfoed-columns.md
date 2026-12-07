<!-- Generated from schema/registers/mfrdfoed.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRDFOED in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`fk_mfr`](#var-mfrdfoed-fk_mfr)** | character | join key |  |
| [`levende_eller_doedfoedt`](#var-mfrdfoed-levende_eller_doedfoedt) | character | code |  |

**Worth knowing about the columns above:**

- []{#var-mfrdfoed-fk_mfr}**`fk_mfr`:** Foreign key back to mfr.yaml, same pattern as mfrhjmfo.yaml - not confirmed to match mfr's own cpr_barn specifically.
- []{#var-mfrdfoed-levende_eller_doedfoedt}**`levende_eller_doedfoedt`:** Present here too even though this register is specifically the stillbirth detail table - presumably always "stillbirth" for every row, but not confirmed as a constant by DST's documentation.

<details>
<summary>All other columns (17)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`cpr_moder`** | character | join key |  |
| **[`cpr_fader`](#var-mfrdfoed-cpr_fader)** | character | join key |  |
| `foedselsdato` | date | date |  |
| `foedselsklokkeslaet` | character | value |  |
| [`koen_barn`](#var-mfrdfoed-koen_barn) | character | code |  |
| [`barnsnummer_flerfoldsfoedsel`](#var-mfrdfoed-barnsnummer_flerfoldsfoedsel) | numeric | value |  |
| `gestationsalder_uger` | numeric | value |  |
| `gestationsalder_dage_efter_uger` | numeric | value |  |
| [`fosterpraesentation`](#var-mfrdfoed-fosterpraesentation) | character | code |  |
| `vaegt_barn` | numeric | value |  |
| `laengde_barn` | numeric | value |  |
| `hovedomfang` | numeric | value |  |
| `abdominalomfang` | numeric | value |  |
| `placentavaegt` | numeric | value |  |
| [`misdannelser`](#var-mfrdfoed-misdannelser) | character | code |  |
| [`sygehus`](#var-mfrdfoed-sygehus) | character | code |  |
| [`bemaerkning`](#var-mfrdfoed-bemaerkning) | character | value |  |

- []{#var-mfrdfoed-cpr_fader}**`cpr_fader`:** The father's CPR-number - a column mfr.yaml and mfrhjmfo.yaml do not carry, specific to this stillbirth-detail table.
- []{#var-mfrdfoed-koen_barn}**`koen_barn`:** Value codes not given by DST's page - not confirmed to share `koen` or `mfr_koen`'s encoding.
- []{#var-mfrdfoed-barnsnummer_flerfoldsfoedsel}**`barnsnummer_flerfoldsfoedsel`:** The child's number within a multiple birth, by the variable name - matching mfrhjmfo.yaml's own barnsnummer_flerfoldsfoedsel.
- []{#var-mfrdfoed-fosterpraesentation}**`fosterpraesentation`:** Not confirmed to share mfr_fosterpraesentation.yaml's DUP*/RGAD* SKS coding - this register predates the 2019+ restructuring entirely.
- []{#var-mfrdfoed-misdannelser}**`misdannelser`:** Congenital malformations, by the variable name - matching mfrhjmfo.yaml's own misdannelser.
- []{#var-mfrdfoed-sygehus}**`sygehus`:** A hospital identifier, unencoded by name - not confirmed whether this is a SHAK code or something else, DST's page does not say.
- []{#var-mfrdfoed-bemaerkning}**`bemaerkning`:** A free-text remark field, by the variable name (bemærkning = remark/comment).

</details>

*No published source gives a data type for 19 of these 19 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `fk_mfr`.

**Joins to other registers:**

- `fk_mfr` joins to **MFR** (one-to-one).
- `cpr_moder` joins to **BEF** (many-to-one).
