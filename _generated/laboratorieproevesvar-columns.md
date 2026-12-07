<!-- Generated from schema/registers/laboratorieproevesvar.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LABORATORIEPROEVESVAR in documentation on filer.sundhedsdata.dk](https://filer.sundhedsdata.dk/fskupload/Bestillingsark%20-%20Andet%20databehandlingssted.xlsx)

**More in this guide:** [Laboratory results: which table you have](laboratory-results.qmd#one-delivery-several-names); [Laboratory results: extract results for your cohort](laboratory-results.qmd#the-pattern).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`cprnummer`](#var-laboratorieproevesvar-cprnummer)** | character | join key | Personal identifier |
| [`analysiscode`](#var-laboratorieproevesvar-analysiscode) | character | code | Analyte code |
| [`samplevalue`](#var-laboratorieproevesvar-samplevalue) | character | value | Result |
| [`unit`](#var-laboratorieproevesvar-unit) | character | code | Unit |
| [`samplingdate`](#var-laboratorieproevesvar-samplingdate) | date | date | Sampling date |

**Worth knowing about the columns above:**

- []{#var-laboratorieproevesvar-cprnummer}**`cprnummer`:** The person the sample was taken from. Called `patient_cpr` in `lab_dm_forsker`. Rename it to `pnr` before joining to DST's registers.
- []{#var-laboratorieproevesvar-analysiscode}**`analysiscode`:** Which analysis was done. The lookup table `dimnpu`, which a project can order with this table, describes each NPU code (Nomenclature for Properties and Units). For `lab_dm_forsker`, Sundhedsdatastyrelsen's documentation (version 4) says only NPU- and DNK-coded results reach the table.
- []{#var-laboratorieproevesvar-samplevalue}**`samplevalue`:** The result, as a number or as text: only numeric values and approved text values are carried into the research table. as.numeric() turns every text value into NA. Called `value` in `lab_dm_forsker`. See: [Laboratory results: results are text, convert with care](laboratory-results.qmd#value-is-text).
- []{#var-laboratorieproevesvar-unit}**`unit`:** The unit of `samplevalue`. Keep it in the extract: the same analysis code can be reported on a different scale by different laboratories.
- []{#var-laboratorieproevesvar-samplingdate}**`samplingdate`:** When the sample was taken, not when the result was reported.

<details>
<summary>All other columns (10)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`resulttype`](#var-laboratorieproevesvar-resulttype) | character | code | Result type |
| [`resultvalidation`](#var-laboratorieproevesvar-resultvalidation) | character | code | Result validation |
| [`referenceinterval_lowerlimit`](#var-laboratorieproevesvar-referenceinterval_lowerlimit) | character | value | Reference interval, lower limit |
| [`referenceinterval_upperlimit`](#var-laboratorieproevesvar-referenceinterval_upperlimit) | character | value | Reference interval, upper limit |
| [`operator`](#var-laboratorieproevesvar-operator) | character | code | Operator |
| `samplingtime` | character | value | Sampling time |
| [`labinternalproduction_id`](#var-laboratorieproevesvar-labinternalproduction_id) | character | identifier | Laboratory's internal reference |
| [`laboratorium_idcode`](#var-laboratorieproevesvar-laboratorium_idcode) | character | code | Laboratory identifier |
| [`rekvirent_id`](#var-laboratorieproevesvar-rekvirent_id) | character | code | Requester identifier |
| [`rekvirent_id_type`](#var-laboratorieproevesvar-rekvirent_id_type) | character | code | Requester identifier type |

- []{#var-laboratorieproevesvar-resulttype}**`resulttype`:** Whether the result is numeric or alphanumeric. Use it to split the two before converting anything.
- []{#var-laboratorieproevesvar-resultvalidation}**`resultvalidation`:** Flags the result in `samplevalue` as too high, too low or abnormal.
- []{#var-laboratorieproevesvar-referenceinterval_lowerlimit}**`referenceinterval_lowerlimit`:** Empty while the upper limit is filled means there is no lower limit: a result is normal when it is below the upper limit.
- []{#var-laboratorieproevesvar-referenceinterval_upperlimit}**`referenceinterval_upperlimit`:** Empty while the lower limit is filled means there is no upper limit: a result is normal when it is above the lower limit.
- []{#var-laboratorieproevesvar-operator}**`operator`:** Says whether the result in `samplevalue` is "greater than" or "less than" the number given. Ignoring it turns a censored value into an exact one.
- []{#var-laboratorieproevesvar-labinternalproduction_id}**`labinternalproduction_id`:** Not orderable: the order sheet lists it but marks it as one a project cannot order, so a delivery does not have it. The laboratory's own reference for the event, most often the requisition ID.
- []{#var-laboratorieproevesvar-laboratorium_idcode}**`laboratorium_idcode`:** The MedCom code of the laboratory that produced the result. The lookup table `dimlaboratoriekoder` gives its name, specialty and region. Count results per laboratory and quarter to see when each laboratory starts in your extract.
- []{#var-laboratorieproevesvar-rekvirent_id}**`rekvirent_id`:** Who received the result, for example a SOR code (the health-care organisation register) or a provider number (ydernummer). `rekvirent_id_type` says which.
- []{#var-laboratorieproevesvar-rekvirent_id_type}**`rekvirent_id_type`:** The code system `rekvirent_id` uses, for example "ydernummer". Called `rekvirent_idtype` in `lab_dm_forsker`.

</details>

*No published source gives a data type for 15 of these 15 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `cprnummer`.

**Joins to other registers:**

- `cprnummer` joins to **BEF** (many-to-one).
