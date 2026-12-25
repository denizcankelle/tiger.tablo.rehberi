# Foreign Trade

[← Home](../README.md) · [Türkçe](../../moduller/23-dis-ticaret.md) · 26 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | Import/export operation slips |
| [`LG_XXX_XX_INVEXIMLINES`](#lg_xxx_xx_inveximlines) | Import/export invoice line information |
| [`LG_XXX_XX_EXIMWHFC`](#lg_xxx_xx_eximwhfc) | Import/export warehouse slips |
| [`LG_XXX_XX_EXIMWHTRANS`](#lg_xxx_xx_eximwhtrans) | Import/export warehouse transactions |
| [`LG_XXX_XX_EXIMDISTFC`](#lg_xxx_xx_eximdistfc) | Import distribution slips |
| [`LG_XXX_XX_EXIMDISTLN`](#lg_xxx_xx_eximdistln) | Import distribution lines |
| [`LG_XXX_XX_EXIMDISTPEG`](#lg_xxx_xx_eximdistpeg) | Transaction links of expenses distributed in imports |
| [`LG_XXX_XX_EXIMHISTORY`](#lg_xxx_xx_eximhistory) | Import/export transaction history |
| [`LG_XXX_XX_IMPSRVREL`](#lg_xxx_xx_impsrvrel) | Links between import invoices and services |
| [`LG_XXX_EXIMBUSTYP`](#lg_xxx_eximbustyp) | Foreign trade business types |
| [`LG_XXX_EXPCREDITCRD`](#lg_xxx_expcreditcrd) | Export loan cards |
| [`LG_XXX_EXPCREDITLN`](#lg_xxx_expcreditln) | Export loan lines |
| [`LG_XXX_XX_DIIB`](#lg_xxx_xx_diib) | Inward processing permits (DIIB) |
| [`LG_XXX_XX_DIIBLINE`](#lg_xxx_xx_diibline) | Inward processing permit (DIIB) lines |
| [`LG_XXX_XX_DIIBBOMLINE`](#lg_xxx_xx_diibbomline) | Inward processing permit (DIIB) BOM lines |
| [`LG_XXX_XX_TMPACASGN`](#lg_xxx_xx_tmpacasgn) | Closing matches between DIIB lines and foreign trade lines * |
| [`LG_XXX_GERMANYDEF`](#lg_xxx_germanydef) | Germany-specific definitions |
| [`L_CUSTOM`](#l_custom) | Customs offices |
| [`L_FREEZONE`](#l_freezone) | Free zones |
| [`L_FRGTYPES`](#l_frgtypes) | Transport types * |
| [`L_REGIMETYP`](#l_regimetyp) | Customs regime types |
| [`L_GTIP_CODE`](#l_gtip_code) | GTIP codes (Turkish customs tariff numbers) |
| [`L_GTIP_DEF`](#l_gtip_def) | GTIP code descriptions |
| [`L_CPA_CODE`](#l_cpa_code) | CPA (product classification) codes * |
| [`L_CPA_DEF`](#l_cpa_def) | CPA code descriptions * |
| [`L_CONSCODES`](#l_conscodes) | Consulate codes * |

## LG_XXX_XX_INVEXIMINFO

Import/export operation slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `EXIMGRPTYPE` | smallint |  | 1: Import 2: Export |
| `EXIMFCTYPE` | smallint |  | 1: Import transaction slip 2: Export transaction slip 3: Export to free zone slip |
| `EXIMFILECODE` | varchar | 25 | File code |
| `EXIMFILENAME` | varchar | 51 | File name |
| `INVOICEREF` | int |  | Invoice reference |
| `NOTIFYCLREF` | int |  | Customer/vendor account |
| `CONSULTCLREF` | int |  | Customer/vendor account |
| `FREIGHTCLREF` | int |  | Customer/vendor account |
| `COUNTRYTYPE` | smallint |  | Destination/origin country type (1: EU member, 2: ECSC member, 3: EFTA member, 4: Pan-European cumulation of origin, 5: Other) |
| `COUNTRYREF` | int |  | Country reference |
| `FREEZONEREF` | int |  | Free zone reference |
| `PAYTYPEREF` | int |  | Payment type reference |
| `BRBANKREF` | int |  | Intermediary bank reference * |
| `CUSTOMREF` | int |  | Customs office reference |
| `CUSTDOCNO` | varchar | 25 | Customs declaration no. (GÇB export / GGB import) |
| `CUSTDOCDATE` | datetime |  | Customs declaration date (GGB import / GÇB export) |
| `VEHICLENO` | varchar | 25 | Vehicle number |
| `RESULTDATE` | datetime |  | Date of actual export (intaç) |
| `SHPTYPREF` | int |  | Delivery method reference |
| `SHPAGNREF` | int |  | Carrier company reference |
| `CURRCREREF` | int |  | Export loan reference |
| `CURRCREPAR` | float |  | Currency parity |
| `TOTFREIGHT` | float |  | Freight |
| `TOTINSURANCE` | float |  | Insurance |
| `EXPRACCREF` | int |  | G/L accounts |
| `EXPRCNTRREF` | int |  | Cost center reference |
| `REGTYPREF` | int |  | Regime type reference * |
| `BANKREFNR` | varchar | 25 | Bank reference number |
| `PCKCODESREF` | int |  | Package type reference |
| `CAPEUNIT` | float |  | Number of packages * |
| `FILELINENR` | smallint |  | File line number * |
| `EXPRAACCREF` | int |  | Expense reflection account reference * |
| `EXPRACNTRREF` | int |  | Expense reflection cost center reference * |
| `RESULTDATE0` | datetime |  | Result date * |
| `CLOSEDDATE` | datetime |  | Closing date |
| `FILEREFNR` | varchar |  | File reference number * |
| `TRNSEXPDSTTYPE` | smallint |  | Freight expense distribution type * |
| `GCBETGB` | smallint |  | GÇB/ETGB (customs export declaration / e-commerce customs declaration) document type * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `EXPRCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXPRACNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_INVEXIMLINES

Import/export invoice line information

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `INVOICEREF` | int |  | Invoice reference |
| `STTRANSREF` | int |  | Material transaction reference |
| `DIIBLINEREF` | int |  | DIIB (inward processing permit) line reference |
| `EXIMCREDITREF` | int |  | Export loan reference |
| `PRODCLREF` | int |  | Customer/vendor account reference |
| `CUSTOMREF` | int |  | Customs office reference |
| `CUSTDOCNO` | varchar | 25 | GGB (customs import declaration) form number |
| `CUSTDOCDATE` | datetime |  | GGB (customs import declaration) form date |
| `EXIMCREPAR` | float |  | Eximbank parity |
| `DIIBPAR` | float |  | DIIB (inward processing permit) parity |
| `COUNTRYTYPE` | smallint |  | Destination/origin country type (1: EU member, 2: ECSC member, 3: EFTA member, 4: Pan-European cumulation of origin, 5: Other) |
| `COUNTRYREF` | int |  | Country reference |
| `PRESTATDOCNO` | varchar | 25 | Pre-status document no. |
| `FZONEOUTDOCNO` | varchar | 25 | Free zone document code |
| `ORIGINCNTRREF` | int |  | Country of origin reference |
| `CIFTOTAL` | float |  | CIF amount |
| `TMPALINEREF` | int |  | DIIB (inward processing permit) line reference |
| `TMPAPAR` | float |  | Temporary admission parity |
| `TMPAREF` | int |  | Temporary admission reference * |
| `LINEFREIGHT` | float |  | Line freight |
| `LINEINSURANCE` | float |  | Line insurance |
| `TAXRATE1 … TAXRATE5` | float |  | Tax rate (5 fields) |
| `TRACKNR` | varchar |  | Package/parcel no. |
| `PCKCODESREF` | int |  | Package type reference |
| `CAPEUNIT` | float |  | Number of packages * |
| `GTIPCODE` | varchar |  | GTIP code (Turkish customs tariff number) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TMPALINEREF` | [`LG_XXX_XX_DIIBLINE`](#lg_xxx_xx_diibline) |  |
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |

## LG_XXX_XX_EXIMWHFC

Import/export warehouse slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TRCODE` | smallint |  | 1: Material movement slip 2: Nationalization (customs clearance) slip |
| `FICHENO` | varchar | 17 | Slip number |
| `DATE_` | datetime |  | Slip date |
| `FTIME` | int |  | Time |
| `DOCODE` | varchar | 9 | Document number |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `EXIMFILEREF` | int |  | INVEXIMINFO reference |
| `EXIMPROCNR` | smallint |  | Transaction order |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `FACTORY` | smallint |  | Factory |
| `SOURCEINDEX` | smallint |  | Warehouse |
| `GENEXCTYPE` | smallint |  | General totals currency type |
| `LINEEXCTYPE` | smallint |  | Line totals currency type |
| `NETTOTAL` | float |  | Amount |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `REPORTRATE` | float |  | RC exchange rate |
| `ACCOUNTED` | smallint |  | 0: Being posted to G/L 1: Posted to G/L |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `ACCOUNTEDCNT` | smallint |  | G/L posting count |
| `PRINTCNT` | smallint |  | Number of times printed |
| `EXPTOTAL` | float |  | Total expense |
| `EXIMTOTAL` | float |  | Foreign trade total * |
| `APPROVE` | smallint |  | Lock/approval status |
| `APPROVEDATE` | datetime |  | Lock/approval date |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PROJECTREF` | int |  | Project reference |
| `EISRVDSTTYP` | smallint |  | Service distribution type |
| `PRINTDATE` | datetime |  | Print date |
| `STATUS` | smallint |  | Status |
| `FICIMPRATE` | float |  | Actual import exchange rate * |
| `FICIMPCURR` | smallint |  | Actual import currency * |
| `SHPAGNCOD` | varchar |  | Carrier code |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXIMFILEREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

## LG_XXX_XX_EXIMWHTRANS

Import/export warehouse transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `EXIMWHFCREF` | int |  | Import/export warehouse slip reference |
| `TRCODE` | smallint |  | Not in use |
| `ITEMREF` | int |  | Material card reference |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `FACTORY` | smallint |  | Factory |
| `SOURCEINDEX` | smallint |  | Warehouse |
| `DESTINDEX` | smallint |  | Destination warehouse number |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `AMOUNT` | float |  | Transaction quantity |
| `PRICE` | float |  | Unit price |
| `TOTAL` | float |  | Total amount |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | TC exchange rate |
| `REPORTRATE` | float |  | RC rate |
| `SPECODE` | varchar | 11 | Transaction special code |
| `LINEEXP` | varchar | 51 | Line description |
| `LINENO_` | smallint |  | Line number |
| `AVAMOUNT` | float |  | Available quantity |
| `UINFO1` | float |  | Conversion factor 1 |
| `UINFO2` | float |  | Conversion factor 2 |
| `UINFO3` | float |  | Dimension coefficient 3 |
| `UINFO4` | float |  | Dimension coefficient 4 |
| `UINFO5` | float |  | Dimension coefficient 5 |
| `UINFO6` | float |  | Dimension coefficient 6 |
| `UINFO7` | float |  | Dimension coefficient 7 |
| `UINFO8` | float |  | Dimension coefficient 8 |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 |
| `LINETYPE` | smallint |  | Line type (0: Material; 1: Promotion; 2: Discount; 3: Expense; 4: Service; 5: Deposit; 6: Mixed package; 7: Mixed package line; 8: Fixed asset; 9: Additional material; 10: Material class; 11: Subcontracting) |
| `PREVLINEREF` | int |  | Import/export warehouse transaction reference |
| `PREVLINENO` | smallint |  | Parent material class line number |
| `DETLINE` | smallint |  | Material class line detail (1: Yes, 0: No) |
| `PRCURR` | smallint |  | Pricing currency type |
| `PRRATE` | float |  | Pricing currency exchange rate |
| `PRPRICE` | float |  | Price (pricing currency) |
| `SRCACCREF` | int |  | Source G/L account reference |
| `SRCCENTERREF` | int |  | Cost center reference |
| `DSTACCREF` | int |  | G/L account reference |
| `DSTCENTERREF` | int |  | Cost center reference |
| `IMPPRICE` | float |  | Import price * |
| `UNITEXPENSE` | float |  | Unit expense |
| `IMPCURR` | smallint |  | Import currency * |
| `IMPRATE` | float |  | Import exchange rate * |
| `TEXTINC` | smallint |  | Has a detailed description |
| `VARIANTREF` | int |  | Variant reference |
| `FAREGREF` | int |  | Fixed asset record reference |
| `ADJPRICEUFRS` | float |  | IFRS difference |
| `ADJREPPRICEUFRS` | float |  | IFRS difference (RC) |
| `SPECODE2` | varchar |  | Special code 2 |
| `PROJECTREF` | int |  | Project reference |
| `EXIMFILEREF` | int |  | Foreign trade operation slip reference |
| `EXIMPROCNR` | smallint |  | Foreign trade transaction number |
| `ORIGINCNTRREF` | int |  | Country of origin reference |
| `STATUS` | smallint |  | Status |
| `SRCEXPACCREF` | int |  | Source expense account reference * |
| `SRCEXPCENREF` | int |  | Source cost center reference * |
| `DSTEXPACCREF` | int |  | Destination expense account reference * |
| `DSTEXPCENREF` | int |  | Destination cost center reference * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXIMWHFCREF` | [`LG_XXX_XX_EXIMWHFC`](#lg_xxx_xx_eximwhfc) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `SRCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `SRCCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `DSTCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `SRCEXPCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `DSTEXPCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_EXIMDISTFC

Import distribution slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar | 17 | Distribution slip number |
| `DATE_` | datetime |  | Distribution slip date |
| `FTIME` | int |  | Distribution slip time |
| `DOCODE` | varchar | 9 | Distribution slip document number |
| `SPECODE` | varchar | 11 | Distribution slip special code |
| `CYPHCODE` | varchar | 11 | Distribution slip authorization code |
| `SOURCEINDEX` | smallint |  | Distribution slip warehouse |
| `FACTORYNR` | smallint |  | Distribution slip factory number |
| `BRANCH` | smallint |  | Distribution slip division |
| `DEPARTMENT` | smallint |  | Distribution slip department |
| `EXIMINFOREF` | int |  | INVEXIMINFO reference |
| `PROCESSNR` | smallint |  | Transaction order |
| `ACCOUNTED` | smallint |  | 1: Being posted to G/L 0: Not posted to G/L |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `ACCOUNTEDCNT` | smallint |  | G/L posting count |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `WFSTATUS` | int |  | Not in use |
| `EISRVDSTTYP` | smallint |  | Service distribution type |
| `APPROVE` | smallint |  | Lock/approval status |
| `APPROVEDATE` | datetime |  | Lock/approval date |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTCNT` | smallint |  | Print count |
| `PRINTDATE` | datetime |  | Print date |
| `GENEXP1` | varchar |  | General description 1 |
| `GENEXP2` | varchar |  | General description 2 |
| `GENEXP3` | varchar |  | General description 3 |
| `GENEXP4` | varchar |  | General description 4 |
| `GENEXP5` | varchar |  | General description 5 |
| `GENEXP6` | varchar |  | General description 6 |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |

## LG_XXX_XX_EXIMDISTLN

Import distribution lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SRVREF` | int |  | Service card reference |
| `DATE_` | datetime |  | Slip date |
| `FTIME` | int |  | Slip time |
| `SOURCEINDEX` | smallint |  | Warehouse |
| `EXIMINFOREF` | int |  | INVEXIMINFO reference |
| `EXIMDISTFCREF` | int |  | EXIMDISTFC reference |
| `PROCESSNR` | smallint |  | Transaction order |
| `SRVTRANSREF` | int |  | Material transaction reference |
| `LINENR` | smallint |  | Line number |
| `SRVDISTTYPE` | smallint |  | Distribution type (1: Material value; 2: Material quantity; 3: Weight; 4: Volume; 5: Rate; 6: Amount) |
| `DISTTOTAL` | float |  | Total to be distributed |
| `SRVACCREF` | int |  | G/L account reference |
| `SRVCENTERREF` | int |  | Cost center reference |
| `WFSTATUS` | int |  | Not in use |
| `FICHETYPE` | smallint |  | Slip type |
| `DISTTOTALUFRS` | float |  | Total distributed (IFRS) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |
| `SRVCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_EXIMDISTPEG

Transaction links of expenses distributed in imports

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `EXIMINFOREF` | int |  | INVEXIMINFO reference |
| `EXIMDISTFCREF` | int |  | EXIMDISTFC reference |
| `EXIMDISTLNREF` | int |  | EXIMDISTLN reference |
| `PROCESSNR` | smallint |  | Transaction order |
| `SRVTRANSREF` | int |  | Material transaction reference |
| `STTRANSREF` | int |  | Material transaction reference |
| `LINENR` | smallint |  | Line number |
| `ITEMREF` | int |  | Material card reference |
| `TOTALAMNT` | float |  | Quantity |
| `UNITPRICE` | float |  | Unit price |
| `UNITRPPRICE` | float |  | Unit price (RC) |
| `ADDEXPENSE` | float |  | Distributed expense |
| `ADDRPEXPENSE` | float |  | Distributed expense (RC) |
| `ISDISTRIBUTED` | smallint |  | 0: Costs will not be distributed, 1: Costs will be distributed |
| `DISTRATE` | float |  | Distribution rate |
| `DISTTOTAL` | float |  | Distribution amount |
| `STACCREF` | int |  | G/L account reference |
| `STCENTERREF` | int |  | Cost center reference |
| `WFSTATUS` | int |  | Not in use |
| `IMPPRICE` | float |  | Import price * |
| `VARIANTREF` | int |  | Variant reference |
| `ADDEXPENSEUFRS` | float |  | Distributed expense (IFRS) |
| `ADDRPEXPENSEUFRS` | float |  | Distributed expense (IFRS, RC) |
| `DISTTOTALUFRS` | float |  | Total distributed (IFRS) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |
| `STCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_EXIMHISTORY

Import/export transaction history

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `EXIMINFOREF` | int |  | INVEXIMINFO reference |
| `SOURCETYPE` | smallint |  | 1: Import transaction slip 2: Movement slip 3: Nationalization (customs clearance) slip 4: Purchase invoice 5: Distribution slip |
| `SOURCEREF` | int |  | Source type reference |
| `PROCESSNR` | smallint |  | Transaction order |
| `WFSTATUS` | int |  | Not in use |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |

## LG_XXX_XX_IMPSRVREL

Links between import invoices and services

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SRVCRDREF` | int |  | Service card reference |
| `INVOICEREF` | int |  | Invoice reference |
| `DISTTYPE` | smallint |  | Distribution type (1: Material value; 2: Material quantity; 3: Weight; 4: Volume; 5: Rate; 6: Amount) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |

## LG_XXX_EXIMBUSTYP

Foreign trade business types

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Import/export business code |
| `DEFINITION_` | varchar | 51 | Import/export business description |

## LG_XXX_EXPCREDITCRD

Export loan cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `NAME_` | varchar | 51 | Name |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `CREDITTYPE` | smallint |  | Loan type (1: Foreign currency loan; 2: Eximbank loan) |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `TRCURR` | smallint |  | TC type |
| `TRTOTAL` | float |  | Credit (TC) |
| `TRRATE` | float |  | TC exchange rate |
| `REPORTRATE` | float |  | Exchange rate (reporting currency) |
| `STATUS` | smallint |  | Status (1: Closed; 2: In effect) |
| `INTRATE` | float |  | Interest rate |
| `INTTOTAL` | float |  | Interest amount |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `BANKACCREF` | int |  | Bank account reference |
| `BANKREF` | int |  | Bank reference |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](10-banka.md#lg_xxx_bncard) | * |

## LG_XXX_EXPCREDITLN

Export loan lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `EXCREDITREF` | int |  | Export loan reference |
| `GTIPCODE` | varchar | 25 | GTIP code (Turkish customs tariff number) |
| `UNITSETREF` | int |  | Unit set reference |
| `UOMREF` | int |  | Unit reference |
| `AMOUNT` | float |  | Amount |
| `TRCURR` | smallint |  | TC type |
| `TRTOTAL` | float |  | Credit (TC) |
| `TRRATE` | float |  | TC exchange rate |
| `REPORTRATE` | float |  | Exchange rate (reporting currency) |
| `LINENO_` | smallint |  | Line number |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |

## LG_XXX_XX_DIIB

Inward processing permits (DIIB)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar | 17 | Slip number |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `DOCODE` | varchar | 17 | Document number |
| `STATUS` | smallint |  | Status |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `TRCURR` | smallint |  | TC type |
| `CANCELLED` | smallint |  | Not in use |
| `PRINTCNT` | smallint |  | Number of times printed |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `FICHETYPE` | smallint |  | Slip type (0=DIIB inward processing permit; 1=Temporary admission) |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTDATE` | datetime |  | Print date |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_XX_DIIBLINE

Inward processing permit (DIIB) lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DIIBFICHEREF` | int |  | Inward processing permit reference |
| `LINETYPE` | smallint |  | Line type (1: Material permitted for import; 2: Material committed for export) |
| `LINENO_` | smallint |  | Line number |
| `GTIPCODE` | varchar | 25 | GTIP code (Turkish customs tariff number) |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `AMOUNT` | float |  | Amount |
| `TRNET` | float |  | Transaction currency amount (1: CIF import; 2: FOB amount) |
| `TRCURR` | smallint |  | TC type |
| `USAGEAMOUNT` | float |  | Quantity |
| `LINEEXP` | varchar | 31 | Line description |
| `SPECODE` | varchar | 11 | Special code |
| `DIIBLINECODE` | varchar |  | Inward processing permit (DIIB) line code |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |

## LG_XXX_XX_DIIBBOMLINE

Inward processing permit (DIIB) BOM lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DIIBFICHEREF` | int |  | Inward processing permit reference |
| `EXPLINEREF` | int |  | DIIB (inward processing permit) line reference |
| `IMPLINEREF` | int |  | DIIB (inward processing permit) line reference |
| `LINENO_` | smallint |  | Line number |
| `AMOUNT` | float |  | Usage quantity |
| `SCRAPPER` | float |  | Scrap factor |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_XX_TMPACASGN

Closing matches between DIIB lines and foreign trade lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DIIBLINEREF` | int |  | DIIB (inward processing permit) line reference |
| `INVEXIMLINEREF` | int |  | Foreign trade invoice line reference * |
| `CLSDAMOUNT` | float |  | Closed quantity * |
| `CLSDUOMREF` | int |  | Closed unit reference * |
| `CLSDUSREF` | int |  | Closed unit set reference * |
| `CLSDTOTAL` | float |  | Closed amount * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_GERMANYDEF

Germany-specific definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DEFTYPE` | smallint |  | Nature of trade (1: Nature of trade; 2: Mode of transport (Verkehrszweig); 3: Procedure (Verfahren, export/import)) |
| `DEFCODE` | varchar | 17 | Code |
| `DEFEXP1` | varchar | 51 | Description 1 |
| `DEFEXP2` | varchar | 51 | Description 2 |
| `DEFEXP3` | varchar | 51 | Description 3 |
| `DEFEXP4` | varchar | 51 | Description 4 |
| `DEFEXP5` | varchar |  | Definition description 5 |
| `DEFEXP6` | varchar |  | Definition description 6 |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_CUSTOM

Customs offices

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CNTRNR` | int |  | Country number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `EDICODE` | varchar |  | EDI code |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_FREEZONE

Free zones

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CNTRNR` | int |  | Country number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `EDICODE` | varchar |  | EDI code |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_FRGTYPES

Transport types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `NAME2` | varchar |  | Description 2 |

## L_REGIMETYP

Customs regime types

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `DEF` | varchar |  | Description |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_GTIP_CODE

GTIP codes (Turkish customs tariff numbers)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `LEVEL_` | smallint |  | Level |
| `CODEEMPTY` | smallint |  | Code is empty * |
| `SELECTABLE` | smallint |  | Selectable |
| `TAXRATE1 … TAXRATE5` | float |  | Tax rate (5 fields) |

## L_GTIP_DEF

GTIP code descriptions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `GTIPREF` | int |  | GTIP code reference * |
| `INDEX_` | int |  | Sequence * |
| `DESCRIPTION` | varchar |  | Description |

## L_CPA_CODE

CPA (product classification) codes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `LEVEL_` | smallint |  | Level |
| `CODEEMPTY` | smallint |  | Code is empty * |
| `SELECTABLE` | smallint |  | Selectable |

## L_CPA_DEF

CPA code descriptions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CPAREF` | int |  | CPA code reference * |
| `INDEX_` | int |  | Sequence * |
| `DESCRIPTION` | varchar |  | Description |
| `SCOPE` | varchar |  | Scope * |
| `OUTOFSCOPE` | varchar |  | Out of scope * |
| `ALSOSCOPE` | varchar |  | Also covers * |

## L_CONSCODES

Consulate codes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDTYPE` | smallint |  | Card type |
| `CODE` | varchar |  | Code |
| `DEFINITION_` | varchar |  | Description |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`
