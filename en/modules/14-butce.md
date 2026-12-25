# Budget

[← Home](../README.md) · [Türkçe](../../moduller/14-butce.md) · 10 tables

| Table | Description |
|---|---|
| [`LG_XXX_ANBUDGET`](#lg_xxx_anbudget) | Budget cards |
| [`LG_XXX_ANBUDGETLN`](#lg_xxx_anbudgetln) | Budget lines |
| [`LG_XXX_ANBUDGETPRD`](#lg_xxx_anbudgetprd) | Period amounts of budget lines |
| [`LG_XXX_ABUDGETPRD`](#lg_xxx_abudgetprd) | Budget periods |
| [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | Budget transfer slips |
| [`LG_XXX_XX_ANBDGTALLOCLN`](#lg_xxx_xx_anbdgtallocln) | Budget transfer lines |
| [`LG_XXX_XX_ANBDGTALLOCPRD`](#lg_xxx_xx_anbdgtallocprd) | Period amounts of budget transfers |
| [`LG_XXX_XX_ANBDGTREVFC`](#lg_xxx_xx_anbdgtrevfc) | Budget revision slips |
| [`LG_XXX_XX_ANBDGTREVLN`](#lg_xxx_xx_anbdgtrevln) | Budget revision lines |
| [`LG_XXX_XX_ANBDGTREVPRD`](#lg_xxx_xx_anbdgtrevprd) | Period amounts of budget revisions |

## LG_XXX_ANBUDGET

Budget cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `DEFINITION_` | varchar |  | Description |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `DOCODE` | varchar |  | Document number |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `STATUS` | smallint |  | Status |
| `BDGTTYPE` | smallint |  | Budget type * |
| `BDGTPRDREF` | int |  | Budget period reference * |
| `BDGTREVFCREF` | int |  | Budget revision slip reference * |
| `BDGTREVNO` | smallint |  | Budget revision number |
| `PARBDGTREF` | int |  | Parent budget reference |
| `LOWLEVELCODES1 … LOWLEVELCODES10` | int |  | Low-level code * (10 fields) |
| `TOTALDEBIT` | float |  | Total debit |
| `TOTALCREDIT` | float |  | Total credit |
| `ORGLOGOID` | varchar |  | Source data center record |
| `TEXTINC` | smallint |  | Has a detailed description |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTCNT` | smallint |  | Print count |
| `PRINTDATE` | datetime |  | Print date |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BDGTREVFCREF` | [`LG_XXX_XX_ANBDGTREVFC`](#lg_xxx_xx_anbdgtrevfc) | * |

## LG_XXX_ANBUDGETLN

Budget lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BDGTREF` | int |  | Budget reference |
| `BDGTPRDREF` | int |  | Budget period reference * |
| `SPECODE` | varchar |  | Special code |
| `LINEEXP` | varchar |  | Line description |
| `LINENO_` | smallint |  | Line number |
| `ACCREF` | int |  | G/L account reference |
| `CRSACCREF` | int |  | G/L account reference of the closed account |
| `CRSRACCREF` | int |  | Offset reflection account reference * |
| `ACCCORPCODE1` | varchar |  | Institutional code 1 |
| `ACCCORPCODE2` | varchar |  | Institutional code 2 |
| `ACCCORPCODE3` | varchar |  | Institutional code 3 |
| `ACCCORPCODE4` | varchar |  | Institutional code 4 |
| `ACCFUNCCODE1` | varchar |  | Functional code 1 |
| `ACCFUNCCODE2` | varchar |  | Functional code 2 |
| `ACCFUNCCODE3` | varchar |  | Functional code 3 |
| `ACCFUNCCODE4` | varchar |  | Functional code 4 |
| `ACCFINCODE` | varchar |  | Financing code |
| `ACCECOCODE1` | varchar |  | Economic code 1 |
| `ACCECOCODE2` | varchar |  | Economic code 2 |
| `ACCECOCODE3` | varchar |  | Economic code 3 |
| `ACCECOCODE4` | varchar |  | Economic code 4 |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `BDGTREVFCREF` | int |  | Budget revision slip reference * |
| `BDGTREVNO` | smallint |  | Budget revision number |
| `ORGLOGOID` | varchar |  | Source data center record |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BDGTREVFCREF` | [`LG_XXX_XX_ANBDGTREVFC`](#lg_xxx_xx_anbdgtrevfc) | * |

## LG_XXX_ANBUDGETPRD

Period amounts of budget lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BDGTREF` | int |  | Budget reference |
| `BDGTLNREF` | int |  | Budget line reference * |
| `BDGTPRDREF` | int |  | Budget period reference * |
| `PRDNO` | smallint |  | Period number |
| `PRDBEGDATE` | datetime |  | Period start date |
| `PRDENDDATE` | datetime |  | Period end date |
| `ACCREF` | int |  | G/L account reference |
| `CRSACCREF` | int |  | G/L account reference of the closed account |
| `CRSRACCREF` | int |  | Offset reflection account reference * |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `BDGTREVFCREF` | int |  | Budget revision slip reference * |
| `BDGTREVNO` | smallint |  | Budget revision number |
| `ORGLOGOID` | varchar |  | Source data center record |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BDGTREVFCREF` | [`LG_XXX_XX_ANBDGTREVFC`](#lg_xxx_xx_anbdgtrevfc) | * |

## LG_XXX_ABUDGETPRD

Budget periods

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `APPROVED` | smallint |  | Approval status |
| `SUBPRDNUM` | int |  | Number of subperiods |
| `SUBPRDTYPE` | smallint |  | Subperiod type |
| `ORGLOGOID` | varchar |  | Source data center record |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_XX_ANBDGTALLOCFC

Budget transfer slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar |  | Slip number |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `STATUS` | smallint |  | Status |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `DOCODE` | varchar |  | Document number |
| `SRCBDGTREF` | int |  | Source budget reference |
| `ORGLOGOID` | varchar |  | Source data center record |
| `TEXTINC` | smallint |  | Has a detailed description |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTCNT` | smallint |  | Print count |
| `PRINTDATE` | datetime |  | Print date |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_XX_ANBDGTALLOCLN

Budget transfer lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `STATUS` | smallint |  | Status |
| `SRCBDGTREF` | int |  | Source budget reference |
| `DSTBDGTREF` | int |  | Destination budget reference * |
| `BDALLOCFCREF` | int |  | Budget transfer slip reference * |
| `LINENO_` | smallint |  | Line number |
| `SRCACCREF` | int |  | Source G/L account reference |
| `SRCCRSACCREF` | int |  | Source offset account reference * |
| `SRCCRSRACCREF` | int |  | Source offset reflection account reference * |
| `SACCCORPCODE1` | varchar |  | Source institutional code 1 |
| `SACCCORPCODE2` | varchar |  | Source institutional code 2 |
| `SACCCORPCODE3` | varchar |  | Source institutional code 3 |
| `SACCCORPCODE4` | varchar |  | Source institutional code 4 |
| `SACCFUNCCODE1` | varchar |  | Source functional code 1 |
| `SACCFUNCCODE2` | varchar |  | Source functional code 2 |
| `SACCFUNCCODE3` | varchar |  | Source functional code 3 |
| `SACCFUNCCODE4` | varchar |  | Source functional code 4 |
| `SACCFINCODE` | varchar |  | Source financing code |
| `SACCECOCODE1` | varchar |  | Source economic code 1 |
| `SACCECOCODE2` | varchar |  | Source economic code 2 |
| `SACCECOCODE3` | varchar |  | Source economic code 3 |
| `SACCECOCODE4` | varchar |  | Source economic code 4 |
| `DSTACCREF` | int |  | Destination G/L account reference |
| `DSTCRSACCREF` | int |  | Destination offset account reference * |
| `DSTCRSRACCREF` | int |  | Destination offset reflection account reference * |
| `DACCCORPCODE1` | varchar |  | Destination institutional code 1 * |
| `DACCCORPCODE2` | varchar |  | Destination institutional code 2 * |
| `DACCCORPCODE3` | varchar |  | Destination institutional code 3 * |
| `DACCCORPCODE4` | varchar |  | Destination institutional code 4 * |
| `DACCFUNCCODE1` | varchar |  | Destination functional code 1 * |
| `DACCFUNCCODE2` | varchar |  | Destination functional code 2 * |
| `DACCFUNCCODE3` | varchar |  | Destination functional code 3 * |
| `DACCFUNCCODE4` | varchar |  | Destination functional code 4 * |
| `DACCFINCODE` | varchar |  | Destination financing code * |
| `DACCECOCODE1` | varchar |  | Destination economic code 1 * |
| `DACCECOCODE2` | varchar |  | Destination economic code 2 * |
| `DACCECOCODE3` | varchar |  | Destination economic code 3 * |
| `DACCECOCODE4` | varchar |  | Destination economic code 4 * |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `LINEEXP` | varchar |  | Line description |
| `ORGLOGOID` | varchar |  | Source data center record |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |
| `SRCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `DSTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

## LG_XXX_XX_ANBDGTALLOCPRD

Period amounts of budget transfers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `STATUS` | smallint |  | Status |
| `SRCBDGTREF` | int |  | Source budget reference |
| `DSTBDGTREF` | int |  | Destination budget reference * |
| `BDALLOCFCREF` | int |  | Budget transfer slip reference * |
| `BDALLOCLNREF` | int |  | Budget transfer line reference * |
| `SRCACCREF` | int |  | Source G/L account reference |
| `SRCCRSACCREF` | int |  | Source offset account reference * |
| `SRCCRSRACCREF` | int |  | Source offset reflection account reference * |
| `DSTACCREF` | int |  | Destination G/L account reference |
| `DSTCRSACCREF` | int |  | Destination offset account reference * |
| `DSTCRSRACCREF` | int |  | Destination offset reflection account reference * |
| `LINENO_` | smallint |  | Line number |
| `PRDNO` | smallint |  | Period number |
| `PRDBEGDATE` | datetime |  | Period start date |
| `PRDENDDATE` | datetime |  | Period end date |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `ORGLOGOID` | varchar |  | Source data center record |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |
| `SRCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `DSTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

## LG_XXX_XX_ANBDGTREVFC

Budget revision slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar |  | Slip number |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `STATUS` | smallint |  | Status |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `DOCODE` | varchar |  | Document number |
| `BDGTREF` | int |  | Budget reference |
| `BDALLOCFCREF` | int |  | Budget transfer slip reference * |
| `DIFFACCFCCRE` | smallint |  | Difference G/L slip created * |
| `PRVBDRVFCREF` | int |  | Previous budget revision slip reference |
| `PRVBDRVNO` | smallint |  | Previous budget revision number |
| `ORGLOGOID` | varchar |  | Source data center record |
| `TEXTINC` | smallint |  | Has a detailed description |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTCNT` | smallint |  | Print count |
| `PRINTDATE` | datetime |  | Print date |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |

## LG_XXX_XX_ANBDGTREVLN

Budget revision lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `STATUS` | smallint |  | Status |
| `BDGTREF` | int |  | Budget reference |
| `BDALLOCFCREF` | int |  | Budget transfer slip reference * |
| `BDREVFCREF` | int |  | Budget revision slip reference * |
| `LINENO_` | smallint |  | Line number |
| `ACCREF` | int |  | G/L account reference |
| `CRSACCREF` | int |  | G/L account reference of the closed account |
| `CRSRACCREF` | int |  | Offset reflection account reference * |
| `ACCCORPCODE1` | varchar |  | Institutional code 1 |
| `ACCCORPCODE2` | varchar |  | Institutional code 2 |
| `ACCCORPCODE3` | varchar |  | Institutional code 3 |
| `ACCCORPCODE4` | varchar |  | Institutional code 4 |
| `ACCFUNCCODE1` | varchar |  | Functional code 1 |
| `ACCFUNCCODE2` | varchar |  | Functional code 2 |
| `ACCFUNCCODE3` | varchar |  | Functional code 3 |
| `ACCFUNCCODE4` | varchar |  | Functional code 4 |
| `ACCFINCODE` | varchar |  | Financing code |
| `ACCECOCODE1` | varchar |  | Economic code 1 |
| `ACCECOCODE2` | varchar |  | Economic code 2 |
| `ACCECOCODE3` | varchar |  | Economic code 3 |
| `ACCECOCODE4` | varchar |  | Economic code 4 |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `LINEEXP` | varchar |  | Line description |
| `ORGLOGOID` | varchar |  | Source data center record |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

## LG_XXX_XX_ANBDGTREVPRD

Period amounts of budget revisions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `STATUS` | smallint |  | Status |
| `BDGTREF` | int |  | Budget reference |
| `BDALLOCFCREF` | int |  | Budget transfer slip reference * |
| `BDREVFCREF` | int |  | Budget revision slip reference * |
| `BDREVLNREF` | int |  | Budget revision line reference * |
| `ACCREF` | int |  | G/L account reference |
| `CRSACCREF` | int |  | G/L account reference of the closed account |
| `CRSRACCREF` | int |  | Offset reflection account reference * |
| `LINENO_` | smallint |  | Line number |
| `PRDNO` | smallint |  | Period number |
| `PRDBEGDATE` | datetime |  | Period start date |
| `PRDENDDATE` | datetime |  | Period end date |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `ORGLOGOID` | varchar |  | Source data center record |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
