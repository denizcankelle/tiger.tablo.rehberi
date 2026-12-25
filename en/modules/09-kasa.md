# Cash Desk

[← Home](../README.md) · [Türkçe](../../moduller/09-kasa.md) · 5 tables

| Table | Description |
|---|---|
| [`LG_XXX_KSCARD`](#lg_xxx_kscard) | Cash desk cards |
| [`LG_XXX_XX_KSLINES`](#lg_xxx_xx_kslines) | Cash desk transactions |
| [`LG_XXX_XX_CSHTOTS`](#lg_xxx_xx_cshtots) | Daily cash desk totals |
| [`LG_XXX_XX_GNTOTCSH`](#lg_xxx_xx_gntotcsh) | General cash desk totals |
| [`LG_XXX_XX_KSDISTDETLINES`](#lg_xxx_xx_ksdistdetlines) | G/L distribution details of cash desk transactions |

## LG_XXX_KSCARD

Cash desk cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 17 | Account code |
| `NAME` | varchar | 51 | Account name |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `EXPLAIN` | varchar | 51 | Description |
| `ADDR1` | varchar | 51 | Address line |
| `ADDR2` | varchar | 51 | Address line |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use |
| `WFSTATUS` | int |  | Not in use |
| `CCURRENCY` | smallint |  | Currency type |
| `CURRATETYPE` | smallint |  | Exchange rate type |
| `BRANCH` | smallint |  | Division number |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS, GUID`

## LG_XXX_XX_KSLINES

Cash desk transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Cash desk card reference |
| `VCARDREF` | int |  | Reference of the cash desk transferred to |
| `TRANSREF` | int |  | Transaction reference in the specified module |
| `ACCREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `CSACCREF` | int |  | G/L account reference of the offset cash desk |
| `CSCENTERREF` | int |  | Cost center reference of the offset cash desk |
| `DATE_` | datetime |  | Date |
| `HOUR_` | smallint |  | Time |
| `MINUTE_` | smallint |  | Minute |
| `TRCODE` | smallint |  | Transaction type (11, 12: Customer/vendor account; 21, 22: Bank; 31-39: Invoice; 61-64: Check/note; 71-74: Cash desk) |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `DESTBRANCH` | smallint |  | Destination division |
| `DESTDEPARTMENT` | smallint |  | Destination department |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `FICHENO` | varchar | 9 | Slip number |
| `CUSTTITLE` | varchar | 51 | Cash desk description |
| `LINEEXP` | varchar | 51 | Line description |
| `AMOUNT` | float |  | Amount |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTNET` | float |  | RC amount |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `TRNET` | float |  | Transaction currency amount |
| `TRCURR` | smallint |  | TC type |
| `SIGN` | smallint |  | Debit/credit sign |
| `ACCOUNTED` | smallint |  | Posted to G/L |
| `CANCELLED` | smallint |  | Canceled |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `PRINTCNT` | smallint |  | Number of times printed |
| `CANCELLEDACC` | smallint |  | G/L posting canceled (0: No, 1: Yes) |
| `GENEXCTYP` | smallint |  | Currency type (general) |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `WFSTATUS` | int |  | Not in use |
| `GPOPTYPE` | smallint |  | Expense voucher service type (0: Material, 1: Service) |
| `GPINCOMETACRAT` | float |  | Expense voucher withholding tax rate |
| `GPFUNDSHARERAT` | float |  | Expense voucher fund share rate |
| `GPPLATE` | varchar | 17 | Expense voucher |
| `GPTAXACC` | int |  | Expense voucher withholding tax G/L account reference |
| `GPFUNDACC` | int |  | Expense voucher fund share G/L account reference |
| `GPADDR` | varchar | 51 | Expense voucher address |
| `SMMVATRATE` | float |  | Self-employment receipt VAT rate |
| `SMMVATACREF` | int |  | Self-employment receipt VAT G/L account reference |
| `SMMVATCENTREF` | int |  | Self-employment receipt VAT cost center reference |
| `SMMDOCODE` | varchar | 9 | Self-employment receipt document number |
| `INFIDX` | float |  | Inflation index |
| `TRANGRPNO` | varchar | 9 | Transaction group no. |
| `TRANGRPLINENO` | smallint |  | Transaction group line no. |
| `ORGLOGOID` | varchar | 25 | Data center |
| `VATINC` | smallint |  | VAT included / excluded |
| `VATRAT` | float |  | VAT rate |
| `VATACCREF` | int |  | VAT G/L account reference |
| `VATTOT` | float |  | VAT amount |
| `PROJECTREF` | int |  | Project reference |
| `CSTRANSREF` | int |  | Cheque/promissory note transaction reference |
| `STATUS` | smallint |  | Status |
| `WFLOWCRDREF` | int |  | Workflow card reference |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk |
| `GRPFIRMTRANS` | smallint |  | Intercompany (group company) transaction |
| `TRANNO` | varchar | 17 | Transaction number |
| `DOCODE` | varchar | 33 | Document number |
| `AFFECTRISK` | smallint |  | Affects risk |
| `REFLECTED` | smallint |  | Reflected |
| `REFLACCFICHEREF` | int |  | Reflection accounting voucher reference |
| `CANCELLEDREFLACC` | smallint |  | Reflection accounting posting cancelled |
| `TAXNR` | varchar | 12 | Tax number |
| `APPROVE` | smallint |  | Approval status |
| `APPROVEDATE` | datetime |  | Approval date |
| `TCKNO` | varchar | 12 | Turkish national ID number |
| `ISPERSCOMP` | smallint |  | Sole proprietorship |
| `EXIMFILEREF` | int |  | Import/export file reference |
| `SALESMANREF` | int |  | Salesperson reference |
| `DOCDATE` | datetime |  | Document date |
| `OFFERREF` | int |  | Quotation reference |
| `EMFLINEREF` | int |  | Accounting voucher line reference |
| `CANDEDUCT` | smallint |  | Withholding applicable |
| `DEDUCTIONPART1` | smallint |  | Withholding rate (numerator) |
| `DEDUCTIONPART2` | smallint |  | Withholding rate (denominator) |
| `UNDERDEDUCTLIMIT` | smallint |  | Below the VAT withholding limit |
| `VATDEDUCTRATE` | float |  | VAT withholding rate |
| `VATDEDUCTACCREF` | int |  | Withholding VAT GL account reference |
| `VATDEDUCTCENREF` | int |  | Withholding VAT cost center reference |
| `CLTRCURR` | smallint |  | Account transaction currency |
| `CLTRRATE` | float |  | Account transaction currency rate |
| `CLTRNET` | float |  | Net amount in account transaction currency |
| `BRUTAMOUNT` | float |  | Gross amount |
| `NETAMOUNT` | float |  | Net amount |
| `BRUTAMOUNTTR` | float |  | Gross amount (transaction currency) |
| `NETAMOUNTTR` | float |  | Net amount in transaction currency |
| `BRUTAMOUNTREP` | float |  | Gross amount (reporting currency) |
| `NETAMOUNTREP` | float |  | Net amount in reporting currency |
| `SMMSERIALCODE` | varchar | 17 | Self-employment receipt serial code |
| `CASHACCREF` | int |  | Cash desk G/L account reference |
| `CASHCENREF` | int |  | Cash desk cost center reference |
| `PRINTDATE` | datetime |  | Print date |
| `AFFECTCOST` | smallint |  | Affects cost |
| `CUSTTITLE2` | varchar | 51 | Title (second line) |
| `EINVOICE` | smallint |  | E-Invoice |
| `DEDUCTCODE` | varchar | 11 | VAT withholding code |
| `TIME_` | int |  | Time |
| `ELECTDOC` | smallint |  | Electronic document |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, CAPIBLOCK_CREADEDDATE, RECSTATUS, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_KSCARD`](#lg_xxx_kscard) |  |
| `VCARDREF` | [`LG_XXX_KSCARD`](#lg_xxx_kscard) |  |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CSCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `GPTAXACC` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `GPFUNDACC` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `TRANSREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | TRCODE=61 - 64 |
| `TRANSREF` | [`LG_XXX_XX_CLFLINE`](03-cari.md#lg_xxx_xx_clfline) | TRCODE=11 - 12 |
| `TRANSREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | TRCODE=31 - 39 |
| `TRANSREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) | TRCODE=21 - 22 |
| `SMMVATACREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CSTRANSREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | * |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |
| `REFLACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `EMFLINEREF` | [`LG_XXX_XX_EMFLINE`](13-muhasebe.md#lg_xxx_xx_emfline) | * |
| `VATDEDUCTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATDEDUCTCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `CASHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CASHCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_CSHTOTS

Daily cash desk totals

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | KSCARD LOGICALREF |
| `TOTTYPE` | smallint |  | Cash total type |
| `DAY_` | smallint |  | Day |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `DATE_` | datetime |  | Date |
| `CURRTYP` | smallint |  | Currency type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_KSCARD`](#lg_xxx_kscard) |  |

## LG_XXX_XX_GNTOTCSH

General cash desk totals

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | KSCARD LOGICALREF |
| `TOTTYPE` | smallint |  | Cash total type |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |

## LG_XXX_XX_KSDISTDETLINES

G/L distribution details of cash desk transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | KSCARD LOGICALREF |
| `CASHTRANSREF` | int |  | KSLINES LOGICALREF |
| `LINENR` | smallint |  | Line number |
| `CSDISTTEMPLINE` | smallint |  | Cash desk account (0: Offset account; 1: Cash desk) |
| `ACCREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `PROJECTREF` | int |  | Project reference |
| `DISTRATE` | float |  | Distribution rate |
| `DATE_` | datetime |  | Date |
| `TRCODE` | smallint |  | Transaction type (11, 12: Customer/vendor account; 21, 22: Bank; 31-39: Invoice; 61-64: Check/note; 71-74: Cash desk) |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `AMOUNT` | float |  | Amount |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTNET` | float |  | RC amount |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `TRNET` | float |  | Transaction currency amount |
| `TRCURR` | smallint |  | TC type |
| `SIGN` | smallint |  | Debit/credit sign |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `WFSTATUS` | int |  | Not in use |
| `DISTTEMPLNTYP` | smallint |  | Cash desk G/L distribution line type (1: Cash desk; 2: Transaction; 3: VAT) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_KSCARD`](#lg_xxx_kscard) |  |
| `CASHTRANSREF` | [`LG_XXX_XX_KSLINES`](#lg_xxx_xx_kslines) |  |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
