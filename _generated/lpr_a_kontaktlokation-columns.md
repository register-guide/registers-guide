<!-- Generated from schema/registers/lpr_a_kontaktlokation.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_KONTAKTLOKATION in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`kont_lok_enh`](#var-lpr_a_kontaktlokation-kont_lok_enh) | character | code | Location SOR unit code |

**Worth knowing about the columns above:**

- []{#var-lpr_a_kontaktlokation-kont_lok_enh}**`kont_lok_enh`:** The specific SOR (Sundhedsvaesenets Organisationsregister) unit the citizen physically stayed at. If only the RESPONSIBLE unit for the whole contact is needed rather than the physical location, use sorenhed_ans on lpr_a_kontakt/lpr_a_forloeb instead (LPR3_F guidance, section 3.2) - this table is not needed for that simpler question.

<details>
<summary>All other columns (10)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`dw_ek_kontakt`** | character | join key | Contact identifier |
| `dw_ek_kontaktlokation` | character | identifier | Contact location identifier |
| [`flag_fravaer`](#var-lpr_a_kontaktlokation-flag_fravaer) | character | code | Absence flag |
| `kont_lok_enh_hovedspec` | character | code | Location unit main specialty code |
| `kont_lok_fravaer` | character | code | Location absence/leave code |
| `kont_lok_fravaer_tekst` | character | derived | Location absence/leave, text |
| `kont_lok_indb_tidspunkt` | datetime | date | Location reporting time |
| `kont_lok_inst` | character | code | Location institution code |
| `kont_lok_sluttidspunkt` | datetime | date | Location end |
| `kont_lok_starttidspunkt` | datetime | date | Location start |

- []{#var-lpr_a_kontaktlokation-flag_fravaer}**`flag_fravaer`:** Whether this location row represents an absence/leave rather than a physical stay - see kont_lok_fravaer for the specific absence code.

</details>

*No published source gives a data type for 11 of these 11 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_kontakt`.

**Joins to other registers:**

- `dw_ek_kontakt` joins to **LPR_A_KONTAKT** (many-to-one).
