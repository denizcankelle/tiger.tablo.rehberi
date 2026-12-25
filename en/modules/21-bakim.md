# Maintenance

[← Home](../README.md) · [Türkçe](../../moduller/21-bakim.md) · 8 tables

| Table | Description |
|---|---|
| [`LG_XXX_MNTTEMPLATE`](#lg_xxx_mnttemplate) | Maintenance templates |
| [`LG_XXX_MNTTEMPLATELINE`](#lg_xxx_mnttemplateline) | Maintenance template lines |
| [`LG_XXX_MNTTEMPLATEASGN`](#lg_xxx_mnttemplateasgn) | Maintenance template assignments |
| [`LG_XXX_MNTDEMANDFICHE`](#lg_xxx_mntdemandfiche) | Maintenance request slips |
| [`LG_XXX_MNTDEMANDLINE`](#lg_xxx_mntdemandline) | Maintenance request lines |
| [`LG_XXX_MNTORDERFICHE`](#lg_xxx_mntorderfiche) | Maintenance orders |
| [`LG_XXX_MNTORDERLINE`](#lg_xxx_mntorderline) | Maintenance order lines |
| [`LG_XXX_MNTLIFEHIST`](#lg_xxx_mntlifehist) | Maintenance/usage life history |

## LG_XXX_MNTTEMPLATE

Maintenance templates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `FACTORYNR` | smallint |  | Factory number |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `TEXTINC` | smallint |  | Has a detailed description |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_MNTTEMPLATELINE

Maintenance template lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TEMPLATEREF` | int |  | Template reference |
| `TMPLGROUPNR` | smallint |  | Template group number * |
| `TMPLCODE` | varchar |  | Template line code * |
| `TMPLNAME` | varchar |  | Template line name * |
| `TMPLDEF` | varchar |  | Template line description * |
| `TMPLDURATION` | float |  | Template duration * |
| `TMPLDURATIONTYPE` | smallint |  | Template duration unit * |
| `ITEMREF` | int |  | Material card reference |
| `VARIANTREF` | int |  | Variant reference |
| `AMOUNT` | float |  | Quantity/amount |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `UINFO1` | float |  | Unit conversion factor 1 |
| `UINFO2` | float |  | Unit conversion factor 2 |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) |
| `LINENO_` | smallint |  | Line number |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |

## LG_XXX_MNTTEMPLATEASGN

Maintenance template assignments

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference |
| `FAREGREF` | int |  | Fixed asset record reference |
| `TEMPLATEREF` | int |  | Template reference |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `MNTPREVENTIVE` | smallint |  | Preventive maintenance |
| `MNTINCIDENTAL` | smallint |  | Breakdown maintenance |
| `MNTPERIODICAL` | smallint |  | Periodic maintenance |
| `FACTORYNR` | smallint |  | Factory number |
| `PRIORITY` | smallint |  | Priority |
| `LINENR` | smallint |  | Line number |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |

## LG_XXX_MNTDEMANDFICHE

Maintenance request slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar |  | Slip number |
| `DATE_` | datetime |  | Date |
| `TIME_` | int |  | Time |
| `DOCODE` | varchar |  | Document number |
| `STATUS` | smallint |  | Status |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `FACTORYNR` | smallint |  | Factory number |
| `WFSTATUS` | int |  | Workflow status |
| `PRINTCNT` | smallint |  | Print count |
| `TEXTINC` | smallint |  | Has a detailed description |
| `USERNO` | smallint |  | User number |
| `WFLOWCRDREF` | int |  | Workflow card reference |
| `PROJECTREF` | int |  | Project reference |
| `PERREF` | int |  | Employee reference * |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTDATE` | datetime |  | Print date |
| `FROMWHERE` | smallint |  | Source |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |

## LG_XXX_MNTDEMANDLINE

Maintenance request lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DEMANDFICHEREF` | int |  | Demand slip reference |
| `ITEMREF` | int |  | Material card reference |
| `FAREGREF` | int |  | Fixed asset record reference |
| `WSREF` | int |  | Workstation reference |
| `MAINTTYPE` | smallint |  | Maintenance type |
| `LINETYPE` | smallint |  | Line type |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `FACTORYNR` | smallint |  | Factory number |
| `SPECODE` | varchar |  | Special code |
| `LINEEXP` | varchar |  | Line description |
| `STATUS` | smallint |  | Status |
| `WFSTATUS` | int |  | Workflow status |
| `CYPHCODE` | varchar |  | Authorization code |
| `LINENO_` | smallint |  | Line number |
| `PERREF` | int |  | Employee reference * |
| `FICHEDATE` | datetime |  | Slip date |
| `PROJECTREF` | int |  | Project reference |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

## LG_XXX_MNTORDERFICHE

Maintenance orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar |  | Slip number |
| `DATE_` | datetime |  | Date |
| `TIME_` | int |  | Time |
| `DOCODE` | varchar |  | Document number |
| `STATUS` | smallint |  | Status |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `FACTORYNR` | smallint |  | Factory number |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `GENEXP1` | varchar |  | General description 1 |
| `DEMANDLREF` | int |  | Demand line reference * |
| `MAINTITEMREF` | int |  | Maintained material reference |
| `MAINTFAREGREF` | int |  | Maintained fixed asset reference |
| `MAINTWSREF` | int |  | Maintained workstation reference |
| `MAINTTYPE` | smallint |  | Maintenance type |
| `MAINTITEMTYPE` | smallint |  | Maintained material type * |
| `MAINTTMPLREF` | int |  | Maintenance template reference |
| `MAINTDURATION` | float |  | Maintenance duration |
| `MAINTDURATIONTYPE` | smallint |  | Maintenance duration unit * |
| `PLNBEGDATE` | datetime |  | Planned start date |
| `PLNBEGTIME` | int |  | Planned start time |
| `PLNENDDATE` | datetime |  | Planned end date |
| `PLNENDTIME` | int |  | Planned end time |
| `ACTBEGDATE` | datetime |  | Actual start date |
| `ACTBEGTIME` | int |  | Actual starting time |
| `ACTENDDATE` | datetime |  | Actual end date |
| `ACTENDTIME` | int |  | Actual end time |
| `ISEXPENSE` | smallint |  | Is an expense * |
| `ACTMTRLCOST` | float |  | Actual material cost |
| `ACTSRVCOST` | float |  | Actual service cost |
| `ACTEMPCOST` | float |  | Actual employee cost |
| `WFSTATUS` | int |  | Workflow status |
| `PRINTCNT` | smallint |  | Print count |
| `TEXTINC` | smallint |  | Has a detailed description |
| `WFLOWCRDREF` | int |  | Workflow card reference |
| `PROJECTREF` | int |  | Project reference |
| `PERREF` | int |  | Employee reference * |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTDATE` | datetime |  | Print date |
| `APPROVE` | smallint |  | Lock/approval status |
| `APPROVEDATE` | datetime |  | Lock/approval date |
| `CANCELLED` | smallint |  | Canceled |
| `ACTMTRLRPCOST` | float |  | Actual material cost (RC) |
| `ACTSRVRPCOST` | float |  | Actual service cost (RC) |
| `ACTEMPRPCOST` | float |  | Actual employee cost (RC) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |

## LG_XXX_MNTORDERLINE

Maintenance order lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ORDERFICHEREF` | int |  | Maintenance order reference |
| `TMPLGROUPNR` | smallint |  | Template group number * |
| `TMPLCODE` | varchar |  | Template line code * |
| `TMPLNAME` | varchar |  | Template line name * |
| `TMPLDEF` | varchar |  | Template line description * |
| `TMPLDURATION` | float |  | Template duration * |
| `TMPLDURATIONTYPE` | smallint |  | Template duration unit * |
| `ITEMREF` | int |  | Material card reference |
| `VARIANTREF` | int |  | Variant reference |
| `AMOUNT` | float |  | Quantity/amount |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `UINFO1` | float |  | Unit conversion factor 1 |
| `UINFO2` | float |  | Unit conversion factor 2 |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) |
| `USAGESLIP` | smallint |  | Consumption slip * |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `FACTORYNR` | smallint |  | Factory number |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `SPECODE` | varchar |  | Special code |
| `STATUS` | smallint |  | Status |
| `WFSTATUS` | int |  | Workflow status |
| `LINENO_` | smallint |  | Line number |
| `PERREF` | int |  | Employee reference * |
| `FICHEDATE` | datetime |  | Slip date |
| `PROJECTREF` | int |  | Project reference |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `CANCELLED` | smallint |  | Canceled |
| `OVERLAPPER` | float |  | Overlap rate |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

## LG_XXX_MNTLIFEHIST

Maintenance/usage life history

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference |
| `FAREGREF` | int |  | Fixed asset record reference |
| `WSREF` | int |  | Workstation reference |
| `ORDERFICHEREF` | int |  | Maintenance order reference |
| `DATE_` | datetime |  | Date |
| `LIFETRACKTYPE` | smallint |  | Life tracking type * |
| `LIFETYPE` | smallint |  | Life type * |
| `LIFEVALUE` | float |  | Life value * |
| `OLDUSAGELIFE` | float |  | Old usage life |
| `NEWUSAGELIFE` | float |  | New usage life |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |
