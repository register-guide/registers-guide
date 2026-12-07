<!-- Generated from schema/registers/lpr_a_mor_barn_relation.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_MOR_BARN_RELATION in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_mor_barn_relation`** | character | join key | Mother-child relation identifier |
| **`pnr_barn`** | character | join key | Child's personal identification number |
| **`pnr_mor`** | character | join key | Mother's personal identification number |

<details>
<summary>All other columns (13)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`dw_ek_borger_barn`](#var-lpr_a_mor_barn_relation-dw_ek_borger_barn) | character | code | Child's citizen identifier |
| `dw_ek_borger_mor` | character | code | Mother's citizen identifier |
| [`borger_koen_barn`](#var-lpr_a_mor_barn_relation-borger_koen_barn) | character | code | Child's sex code |
| **[`dw_ek_forloeb_barn`](#var-lpr_a_mor_barn_relation-dw_ek_forloeb_barn)** | character | join key | Child's course identifier |
| **[`dw_ek_forloeb_mor`](#var-lpr_a_mor_barn_relation-dw_ek_forloeb_mor)** | character | join key | Mother's course identifier |
| [`forl_label_barn`](#var-lpr_a_mor_barn_relation-forl_label_barn) | character | code | Child's course label code |
| [`forl_label_barn_tekst`](#var-lpr_a_mor_barn_relation-forl_label_barn_tekst) | character | derived | Child's course label, text |
| `forl_label_mor` | character | code | Mother's course label code |
| `forl_label_mor_tekst` | character | derived | Mother's course label, text |
| [`forl_ref_type_barn`](#var-lpr_a_mor_barn_relation-forl_ref_type_barn) | character | code | Child's course reference type code |
| `forl_ref_type_barn_tekst` | character | derived | Child's course reference type, text |
| [`cprtjek`](#var-lpr_a_mor_barn_relation-cprtjek) | character | code | CPR check code |
| `cprtype` | character | code | CPR type code |

- []{#var-lpr_a_mor_barn_relation-dw_ek_borger_barn}**`dw_ek_borger_barn`:** A citizen data-warehouse key for the child, alongside the plain pnr_barn - LPR3's own internal identifier, not something to join other registers on directly.
- []{#var-lpr_a_mor_barn_relation-borger_koen_barn}**`borger_koen_barn`:** The child's sex. Not confirmed to share `koen`'s numeric or `mfr_koen`'s letter encoding - DST gives no value definition here.
- []{#var-lpr_a_mor_barn_relation-dw_ek_forloeb_barn}**`dw_ek_forloeb_barn`:** The child's LPR3 course-element key - joins to lpr_a_kontakt's own course-element references.
- []{#var-lpr_a_mor_barn_relation-dw_ek_forloeb_mor}**`dw_ek_forloeb_mor`:** The mother's LPR3 course-element key.
- []{#var-lpr_a_mor_barn_relation-forl_label_barn}**`forl_label_barn`:** An SKS course-label code for the child's course element, the same concept as mfr_barn_forloeb.yaml's own ForloebLabel.
- []{#var-lpr_a_mor_barn_relation-forl_label_barn_tekst}**`forl_label_barn_tekst`:** The text label for forl_label_barn - this _TEKST-suffix pattern (a code column plus its own derived-text sibling) recurs across most other columns in this register and the rest of the LPR_A_* family newly found in this same pass.
- []{#var-lpr_a_mor_barn_relation-forl_ref_type_barn}**`forl_ref_type_barn`:** How the child's course element is referenced, the same concept as mfr_barn_forloeb.yaml's own ForloebReferenceMaade.
- []{#var-lpr_a_mor_barn_relation-cprtjek}**`cprtjek`:** Same name as ftbarn.yaml's own cprtjek - not confirmed to share its meaning or values, DST documents neither.

</details>

*No published source gives a data type for 16 of these 16 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr_barn`, `pnr_mor`.

**Joins to other registers:**

- `pnr_barn` joins to **BEF** (many-to-one).
- `pnr_mor` joins to **BEF** (many-to-one).
- `pnr_barn` joins to **MFR_NYFOEDTE** (one-to-one).
