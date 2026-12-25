# Production Definitions

[← Home](../README.md) · [Türkçe](../../moduller/16-uretim-tanimlari.md) · 43 tables

| Table | Description |
|---|---|
| [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) | Product bills of materials (BOMs) |
| [`LG_XXX_BOMLINE`](#lg_xxx_bomline) | Product BOM lines |
| [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) | Product BOM revisions |
| [`LG_XXX_BOMPARAM`](#lg_xxx_bomparam) | BOM parameters |
| [`LG_XXX_BOMVRNTFORMULA`](#lg_xxx_bomvrntformula) | BOM line variant formulas |
| [`LG_XXX_COPRDBOM`](#lg_xxx_coprdbom) | By-products/co-products from the BOM |
| [`LG_XXX_ENGCLINE`](#lg_xxx_engcline) | Engineering change operations |
| [`LG_XXX_ITMBOMAS`](#lg_xxx_itmbomas) | Links between materials and BOMs |
| [`LG_XXX_ITMFACTP`](#lg_xxx_itmfactp) | Factory-level production and planning parameters of the material |
| [`LG_XXX_ITMWSDEF`](#lg_xxx_itmwsdef) | Stock levels of the material by workstation |
| [`LG_XXX_ROUTING`](#lg_xxx_routing) | Production routings |
| [`LG_XXX_RTNGLINE`](#lg_xxx_rtngline) | Production routing lines |
| [`LG_XXX_OPERTION`](#lg_xxx_opertion) | Operation definitions |
| [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) | Workstation and time requirements of operations |
| [`LG_XXX_OPREQACTIVITY`](#lg_xxx_opreqactivity) | Activities linked to an operation requirement |
| [`LG_XXX_OPATTASG`](#lg_xxx_opattasg) | Workstation characteristics of an operation requirement |
| [`LG_XXX_PRVOPASG`](#lg_xxx_prvopasg) | Links to previous operations in routings |
| [`LG_XXX_LNOPASGN`](#lg_xxx_lnopasgn) | Mapping of BOM lines and operations |
| [`LG_XXX_LABORREQ`](#lg_xxx_laborreq) | Employee requirements of operations |
| [`LG_XXX_TOOLREQ`](#lg_xxx_toolreq) | Tool requirements of operations |
| [`LG_XXX_MOLDREQ`](#lg_xxx_moldreq) | Mold requirements of workstations * |
| [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | Workstations |
| [`LG_XXX_WSTATPART`](#lg_xxx_wstatpart) | Workstation sections * |
| [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) | Workstation groups |
| [`LG_XXX_WSGRPASS`](#lg_xxx_wsgrpass) | Links between workstations and groups |
| [`LG_XXX_WSCHCODE`](#lg_xxx_wschcode) | Workstation characteristics |
| [`LG_XXX_WSCHVAL`](#lg_xxx_wschval) | Workstation characteristic values |
| [`LG_XXX_WSATTASG`](#lg_xxx_wsattasg) | Characteristics assigned to a workstation |
| [`LG_XXX_WSATTVAS`](#lg_xxx_wsattvas) | Characteristic values assigned to a workstation |
| [`LG_XXX_PRODUCTLINE`](#lg_xxx_productline) | Production lines |
| [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) | Employees |
| [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) | Employee groups |
| [`LG_XXX_EMGRPASS`](#lg_xxx_emgrpass) | Links between employees and groups |
| [`LG_XXX_SHIFT`](#lg_xxx_shift) | Shifts |
| [`LG_XXX_SHFTTIME`](#lg_xxx_shfttime) | Shift hours |
| [`LG_XXX_SHFTASGN`](#lg_xxx_shftasgn) | Shift assignments |
| [`LG_XXX_WORKDAY`](#lg_xxx_workday) | Working days |
| [`LG_XXX_EXCEPT`](#lg_xxx_except) | Work calendar exceptions |
| [`LG_XXX_STOPCAUSE`](#lg_xxx_stopcause) | Downtime reasons |
| [`LG_XXX_STOPASGN`](#lg_xxx_stopasgn) | Downtime reasons assigned to a workstation |
| [`LG_XXX_FRMPRDPARAM`](#lg_xxx_frmprdparam) | Company production parameters |
| [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) | Distribution templates |
| [`LG_XXX_DISTLINE`](#lg_xxx_distline) | Distribution template lines |

## LG_XXX_BOMASTER

Product bills of materials (BOMs)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 17 | Product BOM code |
| `NAME` | varchar | 51 | Product BOM description |
| `VALIDREVREF` | int |  | Valid revision reference |
| `MAINPRODREF` | int |  | Main product reference |
| `APPROVED` | smallint |  | Approval status |
| `ACTIVE` | smallint |  | Status (0: In use, 1: Not in use) |
| `DEMONTAJ` | smallint |  | Is disassembly (0: No, 1: Yes) |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `WFSTATUS` | int |  | Not in use |
| `ROUTINGREF` | int |  | Production routing reference |
| `PRODUCTLINEREF` | int |  | Production line reference |
| `PRINTCNT` | smallint |  | Number of printed copies |
| `VARIABLEDEFS1 … VARIABLEDEFS10` | varchar | 251 | Variable definition (10 fields) |
| `BOMTYPE` | smallint |  | Bill of materials type |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `PRINTDATE` | datetime |  | Print date |
| `SPECODE2` | varchar | 11 | Special code 2 |
| `IMAGE2INC` | smallint |  | Has a second image |
| `IMAGEINC` | smallint |  | Has an image |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VALIDREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `MAINPRODREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `PRODUCTLINEREF` | [`LG_XXX_PRODUCTLINE`](#lg_xxx_productline) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## LG_XXX_BOMLINE

Product BOM lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BOMREVREF` | int |  | Product BOM revision reference |
| `LINETYPE` | smallint |  | Line type |
| `LINENO_` | smallint |  | Line number |
| `OUTITEMREF` | int |  | Condition material (class) reference |
| `ITEMREF` | int |  | Material card reference |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `UINFO1` | float |  | Conversion factor |
| `UINFO2` | float |  | Conversion factor |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) |
| `AMOUNT` | float |  | Quantity |
| `SCRAPFACT` | float |  | Scrap factor |
| `SCRAPCALC` | smallint |  | Scrap calculation method |
| `SCALABLE` | smallint |  | Scalable |
| `ALTITEMUSE` | smallint |  | Use of alternative materials |
| `TEMPINUSE` | smallint |  | Consignment usage |
| `NEXTLEVELBOMREF` | int |  | Product BOM reference |
| `SPECODE` | varchar | 11 | Special code |
| `BOMLINEEXP` | varchar | 51 | Product BOM line description |
| `INVENNO` | smallint |  | Warehouse number |
| `ENGINEERING` | smallint |  | Engineering |
| `PRODUCTION` | smallint |  | Production |
| `COST` | smallint |  | Cost |
| `COSTRATE` | float |  | Cost rate |
| `FORMULA` | varchar | 121 | Formula |
| `WFSTATUS` | int |  | Not in use |
| `BOMMASTERREF` | int |  | Product BOM reference |
| `LINECLSTYPE` | smallint |  | Line type (0: Material, 10: Material class) |
| `DETLINE` | smallint |  | Detail line |
| `PREVLINEREF` | int |  | Parent material line reference |
| `ROUTLINEREF` | int |  | Production routing line reference |
| `OPERATIONREF` | int |  | Operation reference |
| `FORMULAITEMREF` | int |  | Formula material reference |
| `NEXTLEVREVREF` | int |  | BOM revision reference of the next level |
| `EFFECTOPTIME` | smallint |  | Affects operation time |
| `DREF` | int |  | Distribution template reference |
| `BYDEFAULTEXISTS` | smallint |  | Exists by default * |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 |
| `USESTDCOST` | smallint |  | Standard cost usage |
| `OVERLAPTYPE` | smallint |  | Overlap type |
| `OVERLAPVALUE` | float |  | Overlapping value |
| `OVERLAPUNIT` | smallint |  | Overlapping unit |
| `BOMTYPE` | smallint |  | Bill of materials type |
| `VARIANTREF` | int |  | Variant reference |
| `OPTIONAL` | smallint |  | Optional |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `OUTITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `NEXTLEVELBOMREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `PREVLINEREF` | [`LG_XXX_BOMLINE`](#lg_xxx_bomline) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](#lg_xxx_rtngline) |  |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |
| `FORMULAITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `NEXTLEVREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `DREF` | [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_BOMREVSN

Product BOM revisions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Product BOM revision code |
| `NAME` | varchar | 51 | Product BOM revision description |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use |
| `BOMMASTERREF` | int |  | Product BOM reference |
| `ROUTINGREF` | int |  | Production routing reference |
| `ENGCHGREF` | int |  | Engineering change transaction reference |
| `REVDATE` | datetime |  | Validity date |
| `WFSTATUS` | int |  | Not in use |
| `QTYDEPTTIME` | int |  | Not in use |
| `QTYUNDEPTTIME` | int |  | Not in use |
| `STDOVHDFORMULA` | varchar | 121 | Standard overhead cost formula |
| `STDOVHDRPFORMULA` | varchar | 121 | Standard overhead cost formula (RC) |
| `QTYDEPDURATION` | float |  | Time-dependent quantity (hours) |
| `QTYINDEPDURATION` | float |  | Time-independent quantity (hours) |
| `OVERLAPTYPE` | smallint |  | Overlap type |
| `OVERLAPAMNT` | float |  | Overlap quantity |
| `OVERLAPPERC` | float |  | Overlap rate |
| `STDOVHDFORMULA2 … STDOVHDFORMULA10` | varchar | 121 | Standard overhead cost formula (9 fields) |
| `STDOVHDRPFORMULA2 … STDOVHDRPFORMULA10` | varchar | 121 | Standard overhead cost formula (reporting currency) (9 fields) |
| `BOMTYPE` | smallint |  | Bill of materials type |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `WSREF` | int |  | Workstation reference |
| `OPREQREF` | int |  | Operation requirement reference |
| `PRINTCNT` | smallint |  | Print count |
| `PRINTDATE` | datetime |  | Print date |

System fields: `SITEID, ORGLOGICREF, RECSTATUS, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `ENGCHGREF` | [`LG_XXX_ENGCLINE`](#lg_xxx_engcline) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | * |

## LG_XXX_BOMPARAM

BOM parameters

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PARAMREF` | int |  | Parameter reference |
| `BOMMASTERREF` | int |  | Product BOM reference |
| `LINENR` | smallint |  | Line number |
| `PARAMDEFAULT` | float |  | Product BOM constant default |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARAMREF` | [`LG_XXX_FRMPRDPARAM`](#lg_xxx_frmprdparam) |  |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |

## LG_XXX_BOMVRNTFORMULA

BOM line variant formulas

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BOMLREF` | int |  | BOM line reference * |
| `TYP` | smallint |  | Type |
| `LINENR` | smallint |  | Line number |
| `MAINITEMREF` | int |  | Main material reference |
| `MAINCHARREF` | int |  | Main characteristic reference * |
| `OPERATOR` | smallint |  | Operator |
| `ASGTYP` | smallint |  | Assignment type * |
| `CARDREF` | int |  | Card reference |
| `LOGICOP` | smallint |  | Logical operator * |
| `ISITEMREFCBOML` | smallint |  | Is the material reference taken from the BOM line * |
| `MAINVALREF` | int |  | Main characteristic value reference * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MAINITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |

## LG_XXX_COPRDBOM

By-products/co-products from the BOM

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BOMMASTERREF` | int |  | Product BOM reference |
| `BOMREVREF` | int |  | Product BOM revision reference |
| `COPRODREF` | int |  | Co-product reference |
| `WFSTATUS` | int |  | Not in use |
| `COPRODVRNTREF` | int |  | Co-product variant reference |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `COPRODREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

## LG_XXX_ENGCLINE

Engineering change operations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar | 17 | Slip number |
| `DATE_` | datetime |  | Date |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `APPSTATUS` | smallint |  | Status |
| `REASON` | varchar | 51 | Reason |
| `BOMMASTERREF` | int |  | Product BOM reference |
| `OLDREVREF` | int |  | Old BOM revision reference |
| `NEWREVREF` | int |  | New BOM revision reference |
| `METHOD` | smallint |  | Method (0: Date, 1: Depletion, 2: Lot/batch serial no.) |
| `DATEFROM` | datetime |  | Validity date |
| `SERILOTFROM` | varchar | 25 | Lot/serial number |
| `BOMLINEREF` | int |  | Product BOM line reference |
| `ITEMREF` | int |  | Material card reference |
| `VALIDDATE` | datetime |  | Validity date |
| `VALIDSTATUS` | smallint |  | Validity status |
| `APPROVED` | smallint |  | Approval status |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use |
| `CLIENTREF` | int |  | Customer/vendor account reference |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `OLDREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `NEWREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `BOMLINEREF` | [`LG_XXX_BOMLINE`](#lg_xxx_bomline) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## LG_XXX_ITMBOMAS

Links between materials and BOMs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference |
| `BOMREF` | int |  | Product BOM reference |
| `RELTYPE` | smallint |  | Material-product BOM relation type (0: General, 1: Engineering, 2: Production, 3: Costing) |
| `FACTORYNR` | smallint |  | Factory number |
| `PRIORITY` | smallint |  | Priority |
| `LINENR` | smallint |  | Line number |
| `MAXQUANTITY` | float |  | Maximum quantity |
| `MINQUANTITY` | float |  | Minimum quantity |
| `BEGDATE` | datetime |  | Start date |
| `STDCOSTFLAG` | smallint |  | This BOM is used for the standard material cost |
| `FORMRP` | smallint |  | To be used for MRP |
| `ENDDATE` | datetime |  | End date |
| `REVREF` | int |  | Bill of materials revision reference |
| `BOMTYPE` | smallint |  | Bill of materials type |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `BOMREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |

## LG_XXX_ITMFACTP

Factory-level production and planning parameters of the material

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FACTORYNR` | smallint |  | Factory number |
| `ITEMREF` | int |  | Material card reference |
| `SPECIALIZED` | smallint |  | (0: No, 1: Yes) |
| `PROCURECLASS` | smallint |  | Supply method (0: Purchase, 1: Production) |
| `LOWLEVELCODE` | int |  | Low-level code |
| `DIVLOTSIZE` | smallint |  | Divisible lot size |
| `MRPCNTRL` | smallint |  | Currently not used |
| `PLANPOLICY` | smallint |  | Planning method |
| `LOTSIZINGMTD` | smallint |  | Lot sizing method |
| `FIXEDLOTSIZE` | float |  | Fixed lot size |
| `YIELD` | float |  | Yield |
| `MINORDERQTY` | float |  | Minimum order quantity |
| `MAXORDERQTY` | float |  | Maximum order quantity |
| `MULTORDERQTY` | float |  | Order multiple |
| `MINORDERDAY` | float |  | Minimum order (days) |
| `MAXORDERDAY` | float |  | Maximum order (in days) |
| `REORDERPOINT` | float |  | Reorder point |
| `AUTOMTRISSUE` | smallint |  | Automatic material issue |
| `PLANNERREF` | varchar | 25 | Planner reference |
| `BUYERREF` | varchar | 25 | Customer reference |
| `SELADMINREF` | varchar | 25 | Sales management reference |
| `CSTANALYSTREF` | varchar | 25 | Cost analysis reference |
| `DEFSERILOTNO` | varchar | 25 | Lot/serial number initial value |
| `AUTOLOTOUTMTD` | smallint |  | Lot/serial selection method for consumption and scrap (0: FIFO, 1: LIFO) |
| `LOTPARTY` | smallint |  | Receipt from production lot size |
| `OUTLOTSIZE` | float |  | Issue lot size |
| `COUNTFORMPS` | smallint |  | Included in MPS |
| `LOTSIZINGMTD2` | smallint |  | Lot sizing method 2 |
| `FIXEDLOTSIZE2` | float |  | Fixed lot size 2 |
| `YIELD2` | float |  | Yield 2 |
| `MINORDERQTY2` | float |  | Minimum order quantity 2 |
| `MAXORDERQTY2` | float |  | Maximum order quantity 2 |
| `MULTORDERQTY2` | float |  | Order multiple 2 |
| `CHECKALLINVENS` | smallint |  | Check all warehouses |
| `PRODUCTIONFACT` | smallint |  | Production factory |
| `PROCUREINVEN` | smallint |  | Supply warehouse |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_ITMWSDEF

Stock levels of the material by workstation

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference |
| `WSREF` | int |  | Workstation reference |
| `MINLEVEL` | float |  | Minimum stock level |
| `MAXLEVEL` | float |  | Maximum stock level |
| `SAFELEVEL` | float |  | Safety stock level |
| `MINLEVELCTRL` | smallint |  | Minimum stock level control |
| `MAXLEVELCTRL` | smallint |  | Maximum stock level control |
| `SAFELEVELCTRL` | smallint |  | Safety stock level control |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |

## LG_XXX_ROUTING

Production routings

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Production routing code |
| `NAME` | varchar | 51 | Production routing description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `APPROVED` | smallint |  | Approval status. The source says 0: approved, 1: not approved; this may be reversed, please verify |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `WFSTATUS` | int |  | Not in use |
| `PRINTCNT` | smallint |  | Number of printed copies |
| `PRINTDATE` | datetime |  | Print date |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS, GUID`

## LG_XXX_RTNGLINE

Production routing lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ROUTINGREF` | int |  | Production routing reference |
| `LINENO_` | smallint |  | Line number |
| `OPERATIONREF` | int |  | Operation reference |
| `SPECODE` | varchar | 11 | Special code |
| `COSTRELATED` | smallint |  | Cost will be calculated (0: No, 1: Yes) |
| `PLANRELATED` | smallint |  | Will be planned (0: No, 1: Yes) |
| `OUTITEMREF` | int |  | Condition material (class) reference |
| `LINEEXP` | varchar | 51 | Line description |
| `WFSTATUS` | int |  | Not in use |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |
| `OUTITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

## LG_XXX_OPERTION

Operation definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Operation code |
| `NAME` | varchar | 51 | Operation description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `APPROVED` | smallint |  | Approval status |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use |
| `QCCSETREF` | int |  | Quality control set reference |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `WFSTATUS` | int |  | Not in use |
| `PRINTCNT` | smallint |  | Number of printed copies |
| `DISTTYPE` | smallint |  | Distribution type |
| `PRINTDATE` | datetime |  | Print date |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QCCSETREF` | [`LG_XXX_QCSET`](20-kalite-kontrol.md#lg_xxx_qcset) |  |

## LG_XXX_OPRTREQ

Workstation and time requirements of operations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `OPERATIONREF` | int |  | Operation card reference |
| `LINENO_` | int |  | Line number |
| `GROUP_` | smallint |  | Workstation group code |
| `WSREF` | int |  | Workstation reference |
| `BEGDATE` | datetime |  | Start date |
| `FIXEDSETUPTIME` | int |  | Setup time |
| `BATCHQUANTITY` | float |  | Operation batch |
| `RUNTIME` | int |  | Operation time |
| `TRANSBATCHQTY` | float |  | Transfer batch |
| `TRANSBATCHTIME` | int |  | Transfer time |
| `INSPTIME` | int |  | Inspection time |
| `QUETIME` | int |  | Queue time |
| `HEADTIME` | int |  | Waiting time before the operation |
| `TAILTIME` | int |  | Waiting time after the operation |
| `USAGEPER` | float |  | Active employees |
| `EFFICIENCY` | float |  | Yield |
| `PRIORITY` | smallint |  | Priority |
| `MINAMOUNT` | float |  | Minimum quantity |
| `MAXAMOUNT` | float |  | Maximum quantity |
| `CONDITION` | varchar | 251 | Condition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OPERATIONREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |

## LG_XXX_OPREQACTIVITY

Activities linked to an operation requirement

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `OPREQREF` | int |  | Operation requirement reference |
| `OVHDREF` | int |  | Overhead (issue) reference |
| `FORMULA` | varchar | 121 | Formula |
| `AMOUNT` | float |  | Amount |
| `WHENHAPPEN` | smallint |  | Activity time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OPREQREF` | [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) |  |
| `OVHDREF` | [`LG_XXX_OVERHEADS`](19-maliyet.md#lg_xxx_overheads) |  |

## LG_XXX_OPATTASG

Workstation characteristics of an operation requirement

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `WSATTASGREF` | int |  | Workstation characteristic assignment reference |
| `WSATTVALREF` | int |  | Workstation characteristic value assignment reference |
| `OPREQREF` | int |  | Operation requirement reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WSATTASGREF` | [`LG_XXX_WSATTASG`](#lg_xxx_wsattasg) |  |
| `WSATTVALREF` | [`LG_XXX_WSATTVAS`](#lg_xxx_wsattvas) |  |
| `OPREQREF` | [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) |  |

## LG_XXX_PRVOPASG

Links to previous operations in routings

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ROUTINGREF` | int |  | Production routing reference |
| `ROUTLINEREF` | int |  | Routing line reference |
| `LINEOPREF` | int |  | Line operation reference |
| `PREVOPREF` | int |  | Previous operation reference |
| `OVERLAPPER` | float |  | Overlap rate |
| `OVERLAPTYPE` | smallint |  | Overlap type |
| `OVERLAPAMNT` | float |  | Overlap quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](#lg_xxx_rtngline) |  |
| `LINEOPREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |
| `PREVOPREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |

## LG_XXX_LNOPASGN

Mapping of BOM lines and operations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BOMREVREF` | int |  | Product BOM revision reference |
| `BOMLINEREF` | int |  | Product BOM line reference |
| `ROUTINGREF` | int |  | Production routing reference |
| `ROUTLINEREF` | int |  | Production routing line reference |
| `ITEMREF` | int |  | Material card reference |
| `UOMREF` | int |  | Unit reference |
| `AMOUNT` | float |  | Quantity |
| `WFSTATUS` | int |  | Not in use |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `BOMLINEREF` | [`LG_XXX_BOMLINE`](#lg_xxx_bomline) |  |
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](#lg_xxx_rtngline) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

## LG_XXX_LABORREQ

Employee requirements of operations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `OPREQREF` | int |  | Operation requirement reference |
| `LINENO_` | int |  | Line number |
| `GROUP_` | smallint |  | Employee group |
| `EMPREF` | int |  | Employee card reference |
| `AMOUNT` | float |  | Number of employees |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OPREQREF` | [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) |  |
| `EMPREF` | [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) |  |

## LG_XXX_TOOLREQ

Tool requirements of operations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `OPREQREF` | int |  | Operation requirement reference |
| `LINENO_` | int |  | Line number |
| `TOOLREF` | int |  | Tool reference |
| `AMOUNT` | float |  | Quantity |
| `UOMREF` | int |  | Unit reference |
| `OPERATIONREF` | int |  | Operation reference |
| `REVREF` | int |  | Bill of materials revision reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OPREQREF` | [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) |  |
| `TOOLREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

## LG_XXX_MOLDREQ

Mold requirements of workstations *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `WSREF` | int |  | Workstation reference |
| `MOLDREF` | int |  | Mold reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | * |

## LG_XXX_WORKSTAT

Workstations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Workstation code |
| `NAME` | varchar | 51 | Workstation description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `FACTORYDIVNR` | smallint |  | Factory division number |
| `FACTORYNR` | smallint |  | Factory number |
| `CALENDARREF` | int |  | Calendar reference |
| `APPROVED` | smallint |  | Approval status. The source says 0: approved, 1: not approved; this may be reversed, please verify |
| `OPERATIONTIME` | int |  | Daily working hours |
| `HOURLYSTDCOST` | float |  | Hourly cost |
| `HOURLYSTDRPCOST` | float |  | Hourly cost (RC) |
| `ACCOUNTREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |
| `TEXTINC` | smallint |  | Has a detailed description (0: No, 1: Yes) |
| `IMAGEINC` | smallint |  | Contains an image |
| `WFSTATUS` | int |  | Not in use |
| `ININVENNR` | smallint |  | Finished/semi-finished goods warehouse number |
| `OUTINVENNR` | smallint |  | Raw material warehouse number |
| `SHFTGRPREF` | int |  | Reference of the workstation group used by the shift |
| `HOURDIFFACCREF` | int |  | Time variance G/L account reference |
| `HOURDIFFCENTER` | int |  | Time variance cost center reference |
| `PAYDIFFACCREF` | int |  | Payment variance account reference |
| `PAYDIFFCENTER` | int |  | Payment variance cost center reference |
| `PROJECTREF` | int |  | Project reference |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SHFTGRPREF` | [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) |  |
| `HOURDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `HOURDIFFCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PAYDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PAYDIFFCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |

## LG_XXX_WSTATPART

Workstation sections *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `NAME` | varchar | 51 | Name |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `WORKSTATREF` | int |  | Workstation reference |
| `ACTIVE` | smallint |  | Usage status |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_WSGRPF

Workstation groups

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Workstation group code |
| `NAME` | varchar | 51 | Workstation group description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `PLANTNR` | smallint |  | Factory no. |
| `APPROVED` | smallint |  | Approval status. The source says 0: approved, 1: not approved; this may be reversed, please verify |
| `OPERATIONTIME` | int |  | Daily working hours |
| `HOURLYSTDCOST` | float |  | Hourly cost |
| `HOURLYSTDRPCOST` | float |  | Hourly cost (RC) |
| `ACCOUNTREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |
| `TEXTINC` | smallint |  | Has a detailed description (0: No, 1: Yes) |
| `FACTORYNR` | smallint |  | Factory number |
| `IMAGEINC` | smallint |  | Contains an image |
| `WFSTATUS` | int |  | Not in use |
| `HOURDIFFACCREF` | int |  | G/L account reference |
| `HOURDIFFCENTER` | int |  | Time variance cost center |
| `PAYDIFFACCREF` | int |  | G/L account reference |
| `PAYDIFFCENTER` | int |  | Wage variance (cost center) |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `HOURDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `PAYDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

## LG_XXX_WSGRPASS

Links between workstations and groups

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `WSGRPREF` | int |  | Workstation group reference |
| `PRIORITY` | smallint |  | Priority |
| `WSREF` | int |  | Workstation reference |
| `DOMINSHFTGRP` | smallint |  | Shift to be used |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WSGRPREF` | [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |

## LG_XXX_WSCHCODE

Workstation characteristics

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Workstation characteristic code |
| `NAME` | varchar | 51 | Workstation characteristic description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `APPROVED` | smallint |  | Approval status. The source says 0: approved, 1: not approved; this may be reversed, please verify |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |
| `TEXTINC` | smallint |  | Has a detailed description (0: No, 1: Yes) |
| `WFSTATUS` | int |  | Not in use |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS, GUID`

## LG_XXX_WSCHVAL

Workstation characteristic values

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CHARCODEREF` | int |  | Characteristic code reference |
| `VALNO` | smallint |  | Value number |
| `CODE` | varchar | 25 | Value code |
| `NAME` | varchar | 51 | Value description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CHARCODEREF` | [`LG_XXX_WSCHCODE`](#lg_xxx_wschcode) |  |

## LG_XXX_WSATTASG

Characteristics assigned to a workstation

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | smallint |  | Record number |
| `WSREF` | smallint |  | Workstation reference |
| `WSATTRIBREF` | smallint |  | Characteristic code reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |
| `WSATTRIBREF` | [`LG_XXX_WSCHCODE`](#lg_xxx_wschcode) |  |

## LG_XXX_WSATTVAS

Characteristic values assigned to a workstation

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | smallint |  | Record number |
| `WSATTRIBASGNREF` | smallint |  | Workstation characteristic assignment reference |
| `WSATTRIBVALREF` | smallint |  | Characteristic value reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WSATTRIBASGNREF` | [`LG_XXX_WSATTASG`](#lg_xxx_wsattasg) |  |
| `WSATTRIBVALREF` | [`LG_XXX_WSCHVAL`](#lg_xxx_wschval) |  |

## LG_XXX_PRODUCTLINE

Production lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `FACTORYNR` | smallint |  | Factory number |
| `FACTORYDIVNR` | smallint |  | Factory division number |
| `DAILYCAPACHRS` | float |  | Daily capacity (hours) |
| `MAXCAPACHRS` | float |  | Maximum capacity (hours) |
| `MINCAPACHRS` | float |  | Minimum capacity (hours) |
| `WFSTATUS` | int |  | Workflow status |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_EMPLOYEE

Employees

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Employee code |
| `NAME` | varchar | 51 | Employee description |
| `FACTORYDIVNR` | smallint |  | Factory division |
| `FACTORYNR` | smallint |  | Factory number |
| `CALENDARREF` | int |  | Calendar reference |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `PERSCARDREF` | int |  | Employee card reference (HR) |
| `APPROVED` | smallint |  | Approval status |
| `OPERATIONTIME` | int |  | Daily working hours |
| `HOURLYSTDCOST` | float |  | Hourly cost |
| `HOURLYSTDRPCOST` | float |  | Hourly cost (RC) |
| `ACCOUNTREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `IMAGEINC` | smallint |  | Contains an image |
| `WFSTATUS` | int |  | Not in use |
| `SHFTGRPREF` | int |  | Reference of the employee group used by the shift |
| `EMPNAME` | varchar | 51 | Employee first name |
| `EMPSURNAME` | varchar | 51 | Employee surname |
| `TCKNO` | varchar | 16 | Turkish national ID number |
| `BIRTHDATE` | datetime |  | Date of birth |
| `BLOODGRP` | varchar | 9 | Blood group |
| `REGISTERCODE` | varchar | 17 | Employee number |
| `SOCIALSECNO` | varchar | 21 | Social security number |
| `ADDR1` | varchar | 51 | Address line 1 |
| `ADDR2` | varchar | 51 | Address line 2 |
| `DISTRICT` | varchar | 51 | Neighborhood |
| `DISTRICTCODE` | varchar | 13 | District code |
| `TOWN` | varchar | 51 | District |
| `TOWNCODE` | varchar | 13 | District code |
| `CITY` | varchar | 21 | City |
| `CITYCODE` | varchar | 13 | City code |
| `COUNTRY` | varchar | 41 | Country |
| `COUNTRYCODE` | varchar | 13 | Country code |
| `TELNRS1` | varchar | 16 | Phone number 1 |
| `TELNRS2` | varchar | 16 | Phone number 2 |
| `EMAILADDR` | varchar | 251 | E-mail address |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SHFTGRPREF` | [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) |  |

## LG_XXX_EMPGROUP

Employee groups

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Employee group code |
| `NAME` | varchar | 51 | Employee group description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `FACTORYNR` | smallint |  | Factory number |
| `APPROVED` | smallint |  | Approval status |
| `OPERATIONTIME` | int |  | Daily working hours |
| `HOURLYSTDCOST` | float |  | Hourly cost |
| `HOURLYSTDRPCOST` | float |  | Hourly cost (RC) |
| `ACCOUNTREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `IMAGEINC` | smallint |  | Contains an image |
| `WFSTATUS` | int |  | Not in use |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |

## LG_XXX_EMGRPASS

Links between employees and groups

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `EMPGRPREF` | int |  | Employee group reference |
| `PRIORITY` | smallint |  | Priority |
| `EMPREF` | int |  | Employee reference |
| `DOMINSHFTGRP` | smallint |  | Shift to be used |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EMPGRPREF` | [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) |  |
| `EMPREF` | [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) |  |

## LG_XXX_SHIFT

Shifts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `NAME` | varchar | 51 | Description |
| `ACTIVE` | smallint |  | Status |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `COSTFACTOR` | float |  | Cost coefficient |
| `WHOLEDAY` | smallint |  | Full day * |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `CARDTYPE` | smallint |  | Card type |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREADEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS`

## LG_XXX_SHFTTIME

Shift hours

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SHIFTREF` | int |  | Shift reference |
| `BEGTIME` | int |  | Start time |
| `ENDTIME` | int |  | End date |
| `COSTFACTOR` | float |  | Cost coefficient |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIFTREF` | [`LG_XXX_SHIFT`](#lg_xxx_shift) |  |

## LG_XXX_SHFTASGN

Shift assignments

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SOURCETYPE` | smallint |  | Source type (0: Employee; 1: Employee group; 2: Workstation; 3: Workstation group) |
| `SOURCEREF` | int |  | Source reference |
| `SHIFTREF` | int |  | Shift reference |
| `BEGDATE` | datetime |  | Start day |
| `LINENR` | smallint |  | Line number |
| `SHIFTTREF` | int |  | Shift time reference |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SOURCEREF` | [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) | SOURCETYPE = 0 |
| `SOURCEREF` | [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) | SOURCETYPE = 1 |
| `SOURCEREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | SOURCETYPE = 2 |
| `SOURCEREF` | [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) | SOURCETYPE = 3 |
| `SHIFTREF` | [`LG_XXX_SHIFT`](#lg_xxx_shift) |  |
| `SHIFTTREF` | [`LG_XXX_SHFTTIME`](#lg_xxx_shfttime) |  |

## LG_XXX_WORKDAY

Working days

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `USERNO` | smallint |  | User number |
| `FACTORYNR` | smallint |  | Factory number |
| `FACTORYDIVNR` | smallint |  | Factory division number |
| `BEGDATE` | datetime |  | Start date |
| `BEGTIME` | int |  | Start time |
| `ENDTIME` | int |  | End date |
| `WORKINGDAY` | smallint |  | Working day |
| `EXPLAIN` | varchar | 51 | Description |
| `WSREF` | int |  | Workstation reference |
| `CAUSEREF` | int |  | Downtime reason reference |
| `RESTYPE` | smallint |  | Source type |

System fields: `SITEID, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | * |

## LG_XXX_EXCEPT

Work calendar exceptions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `BEGTIME` | int |  | Start time |
| `ENDTIME` | int |  | End date |
| `WORKINGDAY` | smallint |  | Working day |
| `LINEEXP` | varchar | 51 | Line description |
| `SOURCETYPE` | smallint |  | Source type (0: Employee; 1: Employee group; 2: Workstation; 3: Workstation group) |
| `SOURCEREF` | int |  | Source reference |
| `LINENR` | smallint |  | Line number |
| `COSTFACTOR` | float |  | Cost coefficient |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SOURCEREF` | [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) | SOURCETYPE = 0 |
| `SOURCEREF` | [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) | SOURCETYPE = 1 |
| `SOURCEREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | SOURCETYPE = 2 |
| `SOURCEREF` | [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) | SOURCETYPE = 3 |

## LG_XXX_STOPCAUSE

Downtime reasons

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `NAME` | varchar | 51 | Description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `AFFECTSCOST` | smallint |  | Affects cost |
| `AFFECTSPLAN` | smallint |  | Affects the plan |
| `WFSTATUS` | int |  | Not in use |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_STOPASGN

Downtime reasons assigned to a workstation

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `WSREF` | int |  | Workstation reference |
| `CAUSEREF` | int |  | Reason reference |
| `AFFECTSCOST` | smallint |  | Affects cost |
| `AFFECTSPLAN` | smallint |  | Affects the plan |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |
| `CAUSEREF` | [`LG_XXX_STOPCAUSE`](#lg_xxx_stopcause) |  |

## LG_XXX_FRMPRDPARAM

Company production parameters

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FIRMNR` | smallint |  | Company number |
| `PARAMCODE` | varchar | 11 | Parameter code |
| `PARAMNAME` | varchar | 51 | Parameter description |
| `PARAMDEFAULT` | float |  | Parameter default |
| `WFSTATUS` | int |  | Not in use |
| `SETCODE` | varchar | 17 | Company production constant set code |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_DISTTEMP

Distribution templates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Distribution template code |
| `NAME` | varchar | 51 | Distribution template description |
| `ITEMREF` | int |  | Material card reference |
| `UOMREF` | int |  | Unit reference |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

## LG_XXX_DISTLINE

Distribution template lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DISTTEMPREF` | int |  | Distribution template reference |
| `ITEMREF` | int |  | Material card reference |
| `DISTFACT` | float |  | Distribution factor |
| `LINENO_` | smallint |  | Line number |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
