# Costing and Overheads

[← Home](../README.md) · [Türkçe](../../moduller/19-maliyet.md) · 28 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_PRDCOST`](#lg_xxx_xx_prdcost) | Cost period closing records |
| [`LG_XXX_XX_STLINECOST`](#lg_xxx_xx_stlinecost) | Cost components of material transactions |
| [`LG_XXX_STDCOST`](#lg_xxx_stdcost) | Standard costs of resources |
| [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) | Standard cost periods |
| [`LG_XXX_STDUNITCOST`](#lg_xxx_stdunitcost) | Standard unit costs |
| [`LG_XXX_STDBOMCOST`](#lg_xxx_stdbomcost) | Standard BOM costs |
| [`LG_XXX_DISPLINECOST`](#lg_xxx_displinecost) | Work order costs |
| [`LG_XXX_XX_COSTDISTFC`](#lg_xxx_xx_costdistfc) | Cost distribution slips |
| [`LG_XXX_XX_COSTDISTLN`](#lg_xxx_xx_costdistln) | Cost distribution lines |
| [`LG_XXX_XX_COSTDISTPEG`](#lg_xxx_xx_costdistpeg) | Transaction links of distributed costs |
| [`LG_XXX_UCOSTCONTROL`](#lg_xxx_ucostcontrol) | Cost control definitions * |
| [`LG_XXX_OVERHEADS`](#lg_xxx_overheads) | Overhead cards |
| [`LG_XXX_OVRHDACCREF`](#lg_xxx_ovrhdaccref) | Links between overheads and G/L accounts |
| [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) | Overhead locations |
| [`LG_XXX_OVRHDCENTERLN`](#lg_xxx_ovrhdcenterln) | Overhead location lines |
| [`LG_XXX_OVHDTRANS`](#lg_xxx_ovhdtrans) | Standard overhead transactions |
| [`LG_XXX_OVHCDISTRATE`](#lg_xxx_ovhcdistrate) | Service card distribution rates |
| [`LG_XXX_ACTOVRHDDIST`](#lg_xxx_actovrhddist) | Actual overhead loads |
| [`LG_XXX_ACTIVITYAMNT`](#lg_xxx_activityamnt) | Activity quantities |
| [`LG_XXX_WSOVHCASGN`](#lg_xxx_wsovhcasgn) | Links between workstations and overhead locations |
| [`LG_XXX_REFLECT`](#lg_xxx_reflect) | Reflection definitions |
| [`LG_XXX_REFLECTTRANS`](#lg_xxx_reflecttrans) | Reflection transactions |
| [`LG_XXX_XX_REFLECTASGN`](#lg_xxx_xx_reflectasgn) | Links between reflections and G/L slips |
| [`LG_XXX_AVGCURRS`](#lg_xxx_avgcurrs) | Period average exchange rates |
| [`LG_XXX_FAANNCOST`](#lg_xxx_faanncost) | Annual costs of fixed assets |
| [`LG_XXX_XX_STLNINFCOEF`](#lg_xxx_xx_stlninfcoef) | Inflation adjustment coefficients of material transactions |
| [`LG_XXX_ROFMMAIN`](#lg_xxx_rofmmain) | Non-real financing cost (ROFM) headers * |
| [`LG_XXX_ROFMSUB`](#lg_xxx_rofmsub) | Non-real financing cost (ROFM) lines * |

## LG_XXX_XX_PRDCOST

Cost period closing records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRDENDDATE` | datetime |  | Period closing date |
| `PRDENDTIME` | int |  | Period closing date |
| `PRDCOSTTYPE` | smallint |  | Cost type |
| `ITEMREF` | int |  | Material card reference |
| `LINENR` | smallint |  | Line number |
| `INVENCOSTTYPE` | smallint |  | Source type |
| `INVENCOSTGRPNR` | smallint |  | Warehouse cost group |
| `INVENCOSTWSREF` | int |  | Workstation reference |
| `STTRANSREF` | int |  | Material transaction reference |
| `TOTAMNT` | float |  | Total quantity |
| `TOTVAL` | float |  | Total value |
| `TOTCURR` | float |  | RC value |
| `TOTDIFFVAL` | float |  | Price difference quantity |
| `TOTDIFFCURR` | float |  | RC price difference amount |
| `MAINUNITREF` | int |  | Main unit reference |
| `TOTATAXVAL` | float |  | Additional tax total |
| `TOTATAXCURR` | float |  | Additional tax total (reporting currency) |
| `TOTINF` | float |  | Total inflation value |
| `TOTDIFFINF` | float |  | Total price difference index value |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `INVENCOSTWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) |  |
| `MAINUNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_STLINECOST

Cost components of material transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STTRANSREF` | int |  | Material transaction reference |
| `ROLLUPMATERIALCOST` | float |  | Cumulative material cost * |
| `ROLLUPWSCOST` | float |  | Cumulative workstation cost * |
| `ROLLUPLABORCOST` | float |  | Cumulative labor cost * |
| `ROLLUPOVERHCOST` | float |  | Cumulative overhead cost * |
| `ROLLUPTOTALCOST` | float |  | Cumulative total cost * |
| `ROLLUPMATERIALRPCOST` | float |  | Cumulative material cost (RC) * |
| `ROLLUPWSRPCOST` | float |  | Cumulative workstation cost (RC) * |
| `ROLLUPLABORRPCOST` | float |  | Cumulative labor cost (RC) * |
| `ROLLUPOVERHRPCOST` | float |  | Cumulative overhead cost (RC) * |
| `ROLLUPTOTALRPCOST` | float |  | Cumulative total cost (RC) * |
| `ROLLUPOVERHCOSTG1 … ROLLUPOVERHCOSTG10` | float |  | Cumulative overhead cost, group * (10 fields) |
| `ROLLUPOVERHRPCOSTG1 … ROLLUPOVERHRPCOSTG10` | float |  | Cumulative overhead cost, group (RC) * (10 fields) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) | * |

## LG_XXX_STDCOST

Standard costs of resources

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `RESTYPE` | smallint |  | Resource type (1: Employee; 8: Workstation) |
| `RESREF` | int |  | Resource reference (employee or workstation) |
| `BEGDATE` | datetime |  | Start date |
| `UNITREF` | int |  | Unit reference |
| `HOURLYSTDCOST` | float |  | Hourly standard cost |
| `HOURLYSTDRPCOST` | float |  | Hourly standard cost (RC) |
| `APPROVED` | smallint |  | Approval status |
| `ACTIVE` | smallint |  | Usage status |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `RESREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | RESTYPE = 8 |
| `RESREF` | [`LG_XXX_EMPLOYEE`](16-uretim-tanimlari.md#lg_xxx_employee) | RESTYPE = 1 |

## LG_XXX_STDCOSTPERIOD

Standard cost periods

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `NAME` | varchar | 51 | Description |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `APPROVED` | smallint |  | Approval status |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_STDUNITCOST

Standard unit costs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDTYPE` | smallint |  | Card type |
| `CARDREF` | int |  | Card reference |
| `PERIODREF` | int |  | Period reference |
| `FACTORYNR` | smallint |  | Factory number |
| `UNITCOST` | float |  | Unit cost |
| `REPUNITCOST` | float |  | RC unit cost |
| `TRUNITCOST` | float |  | TC unit cost |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `REPORTRATE` | float |  | RC exchange rate |
| `LINENO_` | int |  | Line number |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | CARDTYPE = 1 |
| `CARDREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | CARDTYPE = 2 |
| `CARDREF` | [`LG_XXX_EMPLOYEE`](16-uretim-tanimlari.md#lg_xxx_employee) | CARDTYPE = 3 |
| `PERIODREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |

## LG_XXX_STDBOMCOST

Standard BOM costs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FACTORYNR` | smallint |  | Factory number |
| `PERIODREF` | int |  | Period reference |
| `STOCKREF` | int |  | Material card reference |
| `BOMREF` | int |  | Product BOM reference |
| `BOMREVREF` | int |  | Product BOM revision reference |
| `REPORTRATE` | float |  | RC exchange rate |
| `CRTYPE` | smallint |  | Not in use |
| `TRCURRDATE` | float |  | Not in use |
| `STDMTRCOSTLOCAL` | float |  | Standard material cost (local currency) |
| `STDMTRCOSTTRCURR` | float |  | Standard material cost (TC) |
| `STDMTRCOSTREPCURR` | float |  | Standard material cost (RC) |
| `STDLBRCOSTLOCAL` | float |  | Standard employee cost (local currency) |
| `STDLBRCOSTTRCURR` | float |  | Standard employee cost (TC) |
| `STDLBRCOSTREPCURR` | float |  | Standard employee cost (RC) |
| `STDWSCOSTLOCAL` | float |  | Standard workstation cost (local currency) |
| `STDWSCOSTTRCURR` | float |  | Standard workstation cost (TC) |
| `STDWSCOSTREPCURR` | float |  | Standard workstation cost (RC) |
| `STDOVHDCOSTLOCAL` | float |  | Standard overhead cost (local currency) |
| `STDOVHDCOSTTRCURR` | float |  | Standard overhead cost (TC) |
| `STDOVHDCOSTREPCURR` | float |  | Standard overhead cost (RC) |
| `OVHDCOSTFORMULA` | varchar | 121 | Overhead cost formula |
| `OVHDCOSTREPFORMULA` | varchar | 121 | Overhead cost formula (RC) |
| `STDUNITCOSTLOCAL` | float |  | Standard unit cost (local currency) |
| `STDUNITCOSTTRCURR` | float |  | Standard unit cost (TC) |
| `STDUNITCOSTREPCURR` | float |  | Standard unit cost (RC) |
| `VARIANTREF` | int |  | Variant reference |
| `STDOVHDCOSTLOCAL2 … STDOVHDCOSTLOCAL10` | float |  | Standard overhead (local currency) (9 fields) |
| `STDOVHDCOSTTRCURR2 … STDOVHDCOSTTRCURR10` | float |  | Standard overhead (transaction currency) (9 fields) |
| `STDOVHDCOSTREPCURR2 … STDOVHDCOSTREPCURR10` | float |  | Standard overhead (RC) (9 fields) |
| `OVHDCOSTFORMULA2 … OVHDCOSTFORMULA10` | varchar |  | Overhead cost formula (9 fields) |
| `OVHDCOSTREPFORMULA2 … OVHDCOSTREPFORMULA10` | varchar |  | Overhead cost formula (RC) (9 fields) |
| `BOMTYPE` | smallint |  | BOM type |
| `AMOUNT` | float |  | Quantity/amount |
| `UOMREF` | int |  | Unit reference |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERIODREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `BOMREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |

## LG_XXX_DISPLINECOST

Work order costs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `DISPLINEREF` | int |  | Work order reference |
| `PRDREF` | int |  | Period reference * |
| `COSTTYPE` | smallint |  | Cost type * |
| `MATERIALCOST` | float |  | Material cost |
| `EQUIPTCOST` | float |  | Equipment cost |
| `WSCOST` | float |  | Workstation cost |
| `LABORCOST` | float |  | Labor cost |
| `OVERHCOST` | float |  | Overhead cost |
| `TOTALCOST` | float |  | Total cost |
| `MATERIALRPCOST` | float |  | Material cost (RC) |
| `EQUIPTRPCOST` | float |  | Equipment cost (RC) |
| `WSRPCOST` | float |  | Workstation cost (RC) |
| `LABORRPCOST` | float |  | Labor cost (RC) |
| `OVERHRPCOST` | float |  | Overhead cost (RC) |
| `TOTALRPCOST` | float |  | Total cost (RC) |
| `OVERHCOSTG1 … OVERHCOSTG10` | float |  | Overhead cost, group (10 fields) |
| `OVERHRPCOSTG1 … OVERHRPCOSTG10` | float |  | Overhead cost, group (RC) (10 fields) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) | * |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) | * |

## LG_XXX_XX_COSTDISTFC

Cost distribution slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar |  | Slip number |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `DOCODE` | varchar |  | Document number |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `ACCOUNTED` | smallint |  | Posted to G/L |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `ACCOUNTEDCNT` | smallint |  | G/L posting count |
| `TEXTINC` | smallint |  | Has a detailed description |
| `WFSTATUS` | int |  | Workflow status |
| `APPROVE` | smallint |  | Lock/approval status |
| `APPROVEDATE` | datetime |  | Lock/approval date |
| `TRCODE` | smallint |  | Transaction type |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PARENTFCTYPE` | smallint |  | Parent slip type |
| `PARENTFCREF` | int |  | Parent slip reference |
| `PROJECTREF` | int |  | Project reference |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

## LG_XXX_XX_COSTDISTLN

Cost distribution lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SRVREF` | int |  | Service card reference |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `COSTDISTFCREF` | int |  | Cost distribution slip reference |
| `SRVFICHEREF` | int |  | Service slip reference * |
| `SRVTRANSREF` | int |  | Material transaction reference |
| `LINENR` | smallint |  | Line number |
| `SRVDISTTYPE` | smallint |  | Distribution type (1: Material value, 2: Material quantity, 3: Weight) |
| `DISTTOTAL` | float |  | Total to be distributed |
| `SRVACCREF` | int |  | G/L account reference |
| `SRVCENTERREF` | int |  | Cost center reference |
| `WFSTATUS` | int |  | Workflow status |
| `TRCODE` | smallint |  | Transaction type |
| `DISTTOTALUFRS` | float |  | Total distributed (IFRS) |
| `FICHETYPE` | smallint |  | Slip type |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SRVCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_COSTDISTPEG

Transaction links of distributed costs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `COSTDISTFCREF` | int |  | Cost distribution slip reference |
| `COSTDISTLNREF` | int |  | Cost distribution line reference |
| `SRVFICHEREF` | int |  | Service slip reference * |
| `SRVTRANSREF` | int |  | Material transaction reference |
| `INVOICEREF` | int |  | Invoice reference |
| `STFICHEREF` | int |  | Material slip reference |
| `STTRANSREF` | int |  | Material transaction reference |
| `PARENTSTTRREF` | int |  | Parent material transaction reference * |
| `EXIMWHFCREF` | int |  | Import/export warehouse slip reference |
| `EXIMWHLNREF` | int |  | Import/export warehouse transaction reference |
| `LINENR` | smallint |  | Line number |
| `ITEMREF` | int |  | Material card reference |
| `TOTALAMNT` | float |  | Quantity |
| `UNITPRICE` | float |  | Unit price |
| `UNITRPPRICE` | float |  | Unit price (RC) |
| `ADDEXPENSE` | float |  | Distributed expense |
| `ADDRPEXPENSE` | float |  | Distributed expense (RC) |
| `ISDISTRIBUTED` | smallint |  | 0: Costs will not be distributed, 1: Costs will be distributed |
| `DISTRATE` | float |  | Distribution rate |
| `DISTTOTAL` | float |  | Total to be distributed |
| `STACCREF` | int |  | G/L account reference |
| `STCENTERREF` | int |  | Cost center reference |
| `WFSTATUS` | int |  | Workflow status |
| `RECVSTTRANSREF` | int |  | Reference of the material transaction receiving the distribution * |
| `VARIANTREF` | int |  | Variant reference |
| `TRCODE` | smallint |  | Transaction type |
| `ADDEXPENSEUFRS` | float |  | Distributed expense (IFRS) |
| `ADDRPEXPENSEUFRS` | float |  | Distributed expense (IFRS, RC) |
| `DISTTOTALUFRS` | float |  | Total distributed (IFRS) |
| `PRDCOSTTRREF` | int |  | Production cost transaction reference * |
| `TRANTYPE` | smallint |  | Type |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) | * |
| `EXIMWHFCREF` | [`LG_XXX_XX_EXIMWHFC`](23-dis-ticaret.md#lg_xxx_xx_eximwhfc) | * |
| `EXIMWHLNREF` | [`LG_XXX_XX_EXIMWHTRANS`](23-dis-ticaret.md#lg_xxx_xx_eximwhtrans) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `STCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_UCOSTCONTROL

Cost control definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CONTROLTYPE` | smallint |  | Control type * |
| `PRIORITY` | smallint |  | Priority |
| `METHODNAME` | varchar |  | Method name * |
| `CATEGORYNAME` | varchar |  | Category name |
| `SUCCESSTYPE` | smallint |  | Success status * |
| `ACTIONTYPE` | smallint |  | Transaction |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |
| `LDATA` | image |  | Binary data content |

## LG_XXX_OVERHEADS

Overhead cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `DEFINITION` | varchar | 51 | Description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `UNITCODE` | varchar | 11 | Unit code |
| `ACTIVE` | smallint |  | Usage status |
| `ACTIVITY` | smallint |  | Overhead type activity |
| `REFLECTACCREF` | int |  | Reflected G/L account reference |
| `BUDGETDIFACCREF` | int |  | Budget variance G/L account reference |
| `CPCTYDIFACCREF` | int |  | Capacity variance G/L account reference |
| `PRDCTVDIFACCREF` | int |  | Efficiency variance G/L account reference |
| `REFLECTCENTER` | int |  | Reflection cost center reference |
| `BUDGETCENTER` | int |  | Budget variance cost center reference |
| `CPCTYCENTER` | int |  | Capacity variance cost center reference |
| `PRDCTVCENTER` | int |  | Efficiency variance cost center reference |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `WFSTATUS` | int |  | Not in use |
| `GRPCODENR` | smallint |  | Group code number * |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REFLECTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `BUDGETDIFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CPCTYDIFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRDCTVDIFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `REFLECTCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `BUDGETCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CPCTYCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRDCTVCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |

## LG_XXX_OVRHDACCREF

Links between overheads and G/L accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Overhead reference |
| `ACCOUNTREF` | int |  | Overhead - G/L account reference |
| `TYP` | smallint |  | Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

## LG_XXX_OVRHDCENTER

Overhead locations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `DEFINITION` | varchar | 51 | Description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `EXPCENTERREF` | int |  | Cost center account reference |
| `CENTERTYPE` | smallint |  | Overhead material type |
| `CPCTYDRIVER` | smallint |  | Capacity unit |
| `ACTIVE` | smallint |  | Usage status |
| `DISTRATE` | float |  | Service distribution rate |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `WFSTATUS` | int |  | Not in use |
| `PRINTCNT` | smallint |  | Number of printed copies |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTDATE` | datetime |  | Print date |
| `EXPCENTERSPECODE` | varchar |  | Cost center special code |
| `EXPBRANCH` | smallint |  | Expense division * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXPCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |

## LG_XXX_OVRHDCENTERLN

Overhead location lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `OVRHDCENTERREF` | int |  | Overhead - material reference |
| `COSTPRDREF` | int |  | Cost period reference |
| `OVERHEADREF` | int |  | Overhead (issue) card reference |
| `CAPACITY` | float |  | Capacity |
| `TOTAL` | float |  | Total |
| `REPORTRATE` | float |  | RC exchange rate |
| `ACTIVITYAMOUNT` | float |  | Activity capacity |
| `OVHDSTDUNITCOST` | float |  | Overhead standard unit cost |
| `PRDLINENR` | smallint |  | Period line number |
| `LINENR` | smallint |  | Line number |
| `LINETYPE` | smallint |  | Line type (0: Direct, 1: Indirect) |
| `INDIRECTREF` | int |  | Parent line reference |
| `DISTRATEREF` | int |  | Service distribution reference |
| `RDTOTAL` | float |  | Reporting currency - total |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OVRHDCENTERREF` | [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) |  |
| `COSTPRDREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |
| `OVERHEADREF` | [`LG_XXX_OVERHEADS`](#lg_xxx_overheads) |  |
| `INDIRECTREF` | [`LG_XXX_OVRHDCENTERLN`](#lg_xxx_ovrhdcenterln) |  |
| `DISTRATEREF` | [`LG_XXX_OVHCDISTRATE`](#lg_xxx_ovhcdistrate) |  |

## LG_XXX_OVHDTRANS

Standard overhead transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `WORKORDREF` | int |  | Work order reference |
| `OVHDCLNREF` | int |  | Overhead - material line reference |
| `OPACTIVITYREF` | int |  | Operation requirement activity reference |
| `ACCOUNTED` | smallint |  | Posted to G/L |
| `ACTIVITY` | smallint |  | Activity |
| `TRANTYPE` | smallint |  | Type |
| `TRANBEGDATE` | datetime |  | Transaction start date |
| `TRANENDDATE` | datetime |  | Transaction end date |
| `AMOUNT` | float |  | Amount |
| `UNITCOST` | float |  | Unit cost |
| `TOTAL` | float |  | Total |
| `RDTOTAL` | float |  | Reporting currency - total |
| `CREATEDBYACT` | smallint |  | Created by |
| `TYP` | smallint |  | Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) |  |
| `WORKORDREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `OVHDCLNREF` | [`LG_XXX_OVRHDCENTERLN`](#lg_xxx_ovrhdcenterln) |  |
| `OPACTIVITYREF` | [`LG_XXX_OPREQACTIVITY`](16-uretim-tanimlari.md#lg_xxx_opreqactivity) |  |

## LG_XXX_OVHCDISTRATE

Service card distribution rates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Overhead centre reference |
| `COSTPRDREF` | int |  | Cost period reference |
| `CENTERREF` | int |  | Overhead centre that receives the share |
| `DISTRATE` | float |  | Distribution rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) |  |
| `CENTERREF` | [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) |  |
| `COSTPRDREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |

## LG_XXX_ACTOVRHDDIST

Actual overhead loads

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `EXPCENTERREF` | int |  | Cost center reference |
| `ACCOUNTREF` | int |  | G/L account reference |
| `OVHDCLNREF` | int |  | Overhead - material line reference |
| `LINETYPE` | smallint |  | Line type (0: Direct, 1: Indirect) |
| `PARENTREF` | int |  | Parent line reference |
| `TOTAL` | float |  | Total |
| `RDTOTAL` | float |  | Reporting currency - total |
| `REALCAPACITY` | float |  | Actual capacity |
| `ACTUNITCOST` | float |  | Actual unit cost |
| `POSTEDPRDREF` | int |  | Load period reference |
| `LOADRATE` | float |  | Load rate |
| `ACCOUNTED` | smallint |  | Posted to G/L |
| `TYP` | smallint |  | Type |
| `EXPCENTERSPECODE` | varchar |  | Cost center special code |
| `EXPBRANCH` | smallint |  | Expense division * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXPCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `OVHDCLNREF` | [`LG_XXX_OVRHDCENTERLN`](#lg_xxx_ovrhdcenterln) |  |
| `POSTEDPRDREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |
| `PARENTREF` | [`LG_XXX_ACTOVRHDDIST`](#lg_xxx_actovrhddist) |  |

## LG_XXX_ACTIVITYAMNT

Activity quantities

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `DISPLINEREF` | int |  | Work order reference |
| `OVHDTRREF` | int |  | Standard overhead reference |
| `DATE_` | datetime |  | Date |
| `AMOUNT` | float |  | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `OVHDTRREF` | [`LG_XXX_OVHDTRANS`](#lg_xxx_ovhdtrans) |  |

## LG_XXX_WSOVHCASGN

Links between workstations and overhead locations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `WSREF` | int |  | Workstation reference |
| `OVHDCENTERREF` | int |  | Cost center reference |
| `HASACTIVITYRIGHT` | smallint |  | Is the activity correct? (Yes / No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `OVHDCENTERREF` | [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) |  |

## LG_XXX_REFLECT

Reflection definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 9 | Reflection code |
| `DEFINITION` | varchar | 51 | Reflection description |
| `EXPACCREF` | int |  | Period profit/loss account reference |
| `EXPACCCODE` | varchar | 25 | Period profit/loss account code |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `MODULENO` | smallint |  | Module number |
| `BFIRSTFICHE` | smallint |  | First slip created |
| `BSECONDFICHE` | smallint |  | Second slip created |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXPACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |

## LG_XXX_REFLECTTRANS

Reflection transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHEREF` | int |  | Reflection reference |
| `LINENR` | smallint |  | Line number |
| `PERLINENR` | smallint |  | Parent line no. |
| `LINEREF` | int |  | Parent line reference |
| `EXBEGACCREF` | int |  | Start expense account reference * |
| `EXBEGACCCODE` | varchar | 25 | Start expense account code * |
| `EXENDACCREF` | int |  | End expense account reference * |
| `EXENDACCCODE` | varchar | 25 | End expense account code * |
| `EXRATIO` | float |  | Outgoing account rate |
| `YHACCREF` | int |  | Outgoing reflection account reference |
| `YHACCCODE` | varchar | 25 | Outgoing reflection account code |
| `YHRATIO` | float |  | Outgoing reflection account rate |
| `INACCREF` | int |  | Reflection account reference |
| `INACCCODE` | varchar | 25 | Reflection account code |
| `INRATIO` | float |  | Reflection account rate |
| `PROJECTREF` | int |  | Project reference |
| `CENTERREF` | int |  | Cost center reference |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FICHEREF` | [`LG_XXX_REFLECT`](#lg_xxx_reflect) |  |
| `LINEREF` | [`LG_XXX_REFLECTTRANS`](#lg_xxx_reflecttrans) |  |
| `EXBEGACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `EXENDACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `YHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `INACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_REFLECTASGN

Links between reflections and G/L slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `REFLECTREF` | int |  | Reflection reference |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `FICHETYPE` | smallint |  | Slip type (1: Reflection 1; 2: Reflection 2; 3: Expense closing slip; 4: Income closing slip) |
| `BRANCH` | smallint |  | Division |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `DEPARTMENT` | smallint |  | Department |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |

## LG_XXX_AVGCURRS

Period average exchange rates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CURRTYPE` | smallint |  | Currency type |
| `PERIODREF` | int |  | Period reference |
| `AVGCURRVAL` | float |  | Average currency value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERIODREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |

## LG_XXX_FAANNCOST

Annual costs of fixed assets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FREGREF` | int |  | Fixed asset record reference |
| `DT` | datetime |  | Date |
| `ANNVAL` | float |  | Annual cost |
| `ROFMVAL` | float |  | ROFM |
| `TABLETY` | smallint |  | Table type (0: Normal; 1: Alternative) |

## LG_XXX_XX_STLNINFCOEF

Inflation adjustment coefficients of material transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHEREF` | int |  | Not in use |
| `INVREF` | int |  | Not in use |
| `LINEREF` | int |  | Not in use |
| `FICHEDATE` | datetime |  | Not in use |
| `COEFARR0 … COEFARR13` | float |  | Not in use (14 fields) |

## LG_XXX_ROFMMAIN

Non-real financing cost (ROFM) headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `YEAR_` | smallint |  | Year |
| `MONTH_` | smallint |  | Month |
| `GENEXP` | varchar |  | General description |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_ROFMSUB

Non-real financing cost (ROFM) lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ROFMMAINREF` | int |  | ROFM header reference * |
| `LINENO_` | smallint |  | Line number |
| `DATE_` | datetime |  | Date |
| `FAREGREF` | int |  | Fixed asset record reference |
| `ROFMVAL` | float |  | ROFM |
| `ANNVAL` | float |  | Annual cost |
| `INFIDX` | float |  | Inflation index |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
