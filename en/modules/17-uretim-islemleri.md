# Production Operations

[← Home](../README.md) · [Türkçe](../../moduller/17-uretim-islemleri.md) · 14 tables

| Table | Description |
|---|---|
| [`LG_XXX_PRODORD`](#lg_xxx_prodord) | Production orders |
| [`LG_XXX_DISPLINE`](#lg_xxx_displine) | Work orders |
| [`LG_XXX_PREVDISPLINE`](#lg_xxx_prevdispline) | Precedence links between work orders |
| [`LG_XXX_POLINE`](#lg_xxx_poline) | Production order lines |
| [`LG_XXX_PARAMASGN`](#lg_xxx_paramasgn) | Production order parameters |
| [`LG_XXX_PEGGING`](#lg_xxx_pegging) | Links between production orders and orders |
| [`LG_XXX_XX_PROCUREMENT`](#lg_xxx_xx_procurement) | Material fulfillment records of production |
| [`LG_XXX_OCCUPATION`](#lg_xxx_occupation) | Resource usage of work orders |
| [`LG_XXX_OCCUPATN`](#lg_xxx_occupatn) | Employees and tools assigned to work orders |
| [`LG_XXX_DSPLNOPCMPPG`](#lg_xxx_dsplnopcmppg) | Work order operation completion records * |
| [`LG_XXX_STOPTRANS`](#lg_xxx_stoptrans) | Work order downtime transactions |
| [`LG_XXX_ITMWSTOT`](#lg_xxx_itmwstot) | Workstation totals of materials |
| [`LG_XXX_XX_ITMWSTOT`](#lg_xxx_xx_itmwstot) | Workstation totals of materials (by period) |
| [`LG_XXX_POACCREF`](#lg_xxx_poaccref) | Production order G/L links |

## LG_XXX_PRODORD

Production orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHETYPE` | smallint |  | Slip type |
| `FICHENO` | varchar | 17 | Slip number |
| `DATE_` | datetime |  | Date |
| `GENEXP1` | varchar | 51 | General description 1 |
| `GENEXP2` | varchar | 51 | General description 2 |
| `GENEXP3` | varchar | 51 | General description 3 |
| `GENEXP4` | varchar | 51 | General description 4 |
| `RELEASED` | smallint |  | Released (0: No, 1: Yes) |
| `CANCELLED` | smallint |  | Canceled |
| `PRIORITY` | smallint |  | Priority |
| `METHOD` | smallint |  | Method (0: Backward 1: Forward) |
| `SCHEDULED` | smallint |  | Scheduled |
| `PARTIALDEL` | smallint |  | Partial material issue from the warehouse |
| `DIFFWHOUSEUSE` | smallint |  | Use of a different warehouse |
| `AUTOMTRISSUE` | smallint |  | Automatic material issue |
| `REWORK` | smallint |  | Rework possible |
| `ROUTINGREF` | int |  | Production routing reference |
| `MASTERREF` | int |  | Product BOM reference |
| `REVREF` | int |  | Product BOM revision reference |
| `FACTORYNR` | smallint |  | Factory number |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `ACCOUNTREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `ITEMREF` | int |  | Material card reference |
| `UOMREF` | int |  | Unit reference |
| `USETREF` | int |  | Unit set reference |
| `UINFO1` | float |  | Conversion factor |
| `UINFO2` | float |  | Conversion factor |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) |
| `PLNAMOUNT` | float |  | Planned quantity |
| `ACTAMOUNT` | float |  | Actual quantity |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `DUEDATE` | datetime |  | Due date |
| `STOPDATE` | datetime |  | Stop date |
| `STARTDATE` | datetime |  | Restart date |
| `PLNBEGDATE` | datetime |  | Planned start date |
| `PLNENDDATE` | datetime |  | Planned end date |
| `PLNDURATION` | float |  | Planned duration |
| `ACTBEGDATE` | datetime |  | Actual start time |
| `ACTENDDATE` | datetime |  | Actual end date |
| `ACTDURATION` | float |  | Actual duration |
| `STATUS` | smallint |  | Status |
| `STDMATERIALCOST` | float |  | Standard material cost |
| `STDEQUIPTCOST` | float |  | Standard tool cost |
| `STDWSCOST` | float |  | Standard workstation cost |
| `STDLABORCOST` | float |  | Standard labor cost |
| `STDOVERHCOST` | float |  | Standard overhead share |
| `STDTOTALCOST` | float |  | Standard total cost |
| `ACTMATERIALCOST` | float |  | Actual material cost |
| `ACTEQUIPTCOST` | float |  | Actual tool cost |
| `ACTWSCOST` | float |  | Actual workstation cost |
| `ACTLABORCOST` | float |  | Actual employee cost |
| `ACTOVERHCOST` | float |  | Actual overhead share |
| `ACTTOATLCOST` | float |  | Actual total cost |
| `APPROVED` | smallint |  | Approval status |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use |
| `STDMATERIALRPCOST` | float |  | RC standard material cost |
| `STDEQUIPTRPCOST` | float |  | RC standard tool cost |
| `STDWSRPCOST` | float |  | RC standard workstation cost |
| `STDLABORRPCOST` | float |  | RC standard labor cost |
| `STDOVERHRPCOST` | float |  | RC standard overhead share |
| `STDTOTALRPCOST` | float |  | RC standard total cost |
| `ACTTOTALCOST` | float |  | Actual total cost |
| `ACTMATERIALRPCOST` | float |  | Reporting currency actual material cost |
| `ACTEQUIPTRPCOST` | float |  | Reporting currency actual tool cost |
| `ACTWSRPCOST` | float |  | Reporting currency actual warehouse cost |
| `ACTLABORRPCOST` | float |  | Reporting currency actual labor cost |
| `ACTOVERHRPCOST` | float |  | Reporting currency actual overhead share |
| `ACTTOTALRPCOST` | float |  | Reporting currency actual total cost |
| `WFSTATUS` | int |  | Not in use |
| `NEEDRELEASE` | smallint |  | Release status required |
| `NEEDPROCURE` | smallint |  | Supply status required |
| `PROCURED` | smallint |  | Supplied |
| `BEGTIME` | int |  | Start time |
| `ENDTIME` | int |  | End date |
| `PLNBEGTIME` | int |  | Planned start time |
| `PLNENDTIME` | int |  | Planned end time |
| `ACTBEGTIME` | int |  | Actual starting time |
| `ACTENDTIME` | int |  | Actual end time |
| `PRINTCNT` | smallint |  | Number of printed copies |
| `STDACCOUNTED` | smallint |  | Planned slips (posted to G/L) |
| `ACTACCOUNTED` | smallint |  | Calculated actual slips |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `CHKRESCAP` | smallint |  | Resource usage is considered / not considered |
| `PROJECTREF` | int |  | Project reference |
| `GENEXP5` | varchar | 51 | General description 5 |
| `GENEXP6` | varchar | 51 | General description 6 |
| `DUETIME` | int |  | Due time |
| `APPROVE` | smallint |  | Approval status |
| `APPROVEDATE` | datetime |  | Approval date |
| `UFRSMATERIALCOST` | float |  | IFRS material cost |
| `UFRSEQUIPTCOST` | float |  | IFRS tool cost |
| `UFRSWSCOST` | float |  | IFRS workstation cost |
| `UFRSLABORCOST` | float |  | IFRS labor cost |
| `UFRSOVERHCOST` | float |  | IFRS overhead share |
| `UFRSTOTALCOST` | float |  | IFRS total cost |
| `UFRSMATERIALRPCOST` | float |  | IFRS material cost in reporting currency |
| `UFRSEQUIPTRPCOST` | float |  | IFRS tool cost in reporting currency |
| `UFRSWSRPCOST` | float |  | IFRS workstation cost in reporting currency |
| `UFRSLABORRPCOST` | float |  | IFRS labor cost in reporting currency |
| `UFRSOVERHRPCOST` | float |  | IFRS overhead share in reporting currency |
| `UFRSTOTALRPCOST` | float |  | IFRS total cost in reporting currency |
| `UFRSACCOUNTED` | smallint |  | Posted to accounting (IFRS) |
| `STDOVERHCOSTG1 … STDOVERHCOSTG10` | float |  | Standard overhead share (10 fields) |
| `STDOVERHRPCOSTG1 … STDOVERHRPCOSTG10` | float |  | Standard overhead share (reporting currency) (10 fields) |
| `ACTCOSTCALCULATED` | smallint |  | Actual cost calculated |
| `PRINTDATE` | datetime |  | Print date |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ROUTINGREF` | [`LG_XXX_ROUTING`](16-uretim-tanimlari.md#lg_xxx_routing) |  |
| `MASTERREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `REVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |

## LG_XXX_DISPLINE

Work orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `LINENO_` | varchar | 25 | Line number |
| `ROUTLINEREF` | int |  | Production routing line reference |
| `OPERATIONREF` | int |  | Operation reference |
| `QCOPOK` | smallint |  | Quality control result is conforming |
| `OPREQREF` | int |  | Operation requirement reference |
| `WSREF` | int |  | Workstation reference |
| `WSDAILYOPTIME` | int |  | Workstation daily working hours |
| `WSWORKINGDAYS` | smallint |  | Workstation working days |
| `SCHEDULED` | smallint |  | Scheduled |
| `RELEASED` | smallint |  | Released |
| `OPBEGDATE` | datetime |  | Planned operation start date |
| `OPBEGTIME` | int |  | Planned operation start time |
| `OPDUEDATE` | datetime |  | Planned operation end date |
| `OPDUETIME` | int |  | Planned operation end time |
| `SETUPTIME` | float |  | Setup duration |
| `RUNTIME` | float |  | Operation time |
| `ACTBEGDATE` | datetime |  | Actual operation start date |
| `ACTBEGTIME` | int |  | Actual operation start time |
| `ACTDUEDATE` | datetime |  | Actual operation end date |
| `ACTDUETIME` | int |  | Actual operation end time |
| `ACTDURATION` | float |  | Actual duration |
| `LINESTATUS` | smallint |  | Status (0: Not started, 1: In progress, 2: Stopped, 3: Completed, 4: Closed) |
| `STDMATERIALCOST` | float |  | Standard material cost |
| `STDEQUIPTCOST` | float |  | Standard tool cost |
| `STDWSCOST` | float |  | Standard workstation cost |
| `STDLABORCOST` | float |  | Standard labor cost |
| `STDOVERHCOST` | float |  | Standard overhead share |
| `STDTOTALCOST` | float |  | Standard total cost |
| `ACTMATERIALCOST` | float |  | Actual material cost |
| `ACTEQUIPTCOST` | float |  | Actual tool cost |
| `ACTWSCOST` | float |  | Actual workstation cost |
| `ACTLABORCOST` | float |  | Actual employee cost |
| `ACTOVERHCOST` | float |  | Actual overhead share |
| `ACTTOTALCOST` | float |  | Actual total cost |
| `BOMLEVEL` | smallint |  | Product BOM level |
| `REVREF` | int |  | Product BOM revision reference |
| `QUEUETIME` | int |  | Queue time |
| `RUNBATCH` | float |  | Operation batch |
| `MOVEBATCH` | float |  | Transfer batch |
| `MOVETIME` | int |  | Transfer time |
| `INSPTIME` | int |  | Inspection time |
| `HEADTIME` | int |  | Waiting time before the operation |
| `TAILTIME` | int |  | Waiting time after the operation |
| `PLNDURATION` | float |  | Planned duration |
| `STDMATERIALRPCOST` | float |  | RC standard material cost |
| `STDEQUIPTRPCOST` | float |  | RC standard tool cost |
| `STDWSRPCOST` | float |  | RC standard workstation cost |
| `STDLABORRPCOST` | float |  | RC standard labor cost |
| `STDOVERHRPCOST` | float |  | RC standard overhead share |
| `STDTOTALRPCOST` | float |  | RC standard total cost |
| `ACTMATERIALRPCOST` | float |  | Reporting currency actual material cost |
| `ACTEQUIPTRPCOST` | float |  | Reporting currency actual tool cost |
| `ACTWSRPCOST` | float |  | Reporting currency actual warehouse cost |
| `ACTLABORRPCOST` | float |  | Reporting currency actual labor cost |
| `ACTOVERHRPCOST` | float |  | Reporting currency actual overhead share |
| `ACTTOTALRPCOST` | float |  | Reporting currency actual total cost |
| `STDOVHDFORMULA` | varchar | 121 | Standard overhead formula |
| `STDOVHDRPFORMULA` | varchar | 121 | RC standard overhead formula |
| `ACTOVHDFORMULA` | varchar | 121 | Actual overhead formula |
| `ACTOVHDRPFORMULA` | varchar | 121 | Reporting currency actual overhead formula |
| `ITEMREF` | int |  | Material card reference |
| `OPWSBEGDATE` | datetime |  | Workstation start date |
| `BOMMASTERREF` | int |  | Product BOM reference |
| `STPDURATION` | float |  | Downtime |
| `STPCOSTDURATION` | float |  | Downtime |
| `DOCODE` | varchar | 25 | Document number |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `WFSTATUS` | int |  | Not in use |
| `PRINTCNT` | smallint |  | Number of times printed |
| `PROJECTREF` | int |  | Project reference |
| `VARIANTREF` | int |  | Variant reference |
| `UFRSMATERIALCOST` | float |  | IFRS material cost |
| `UFRSEQUIPTCOST` | float |  | IFRS tool cost |
| `UFRSWSCOST` | float |  | IFRS workstation cost |
| `UFRSLABORCOST` | float |  | IFRS labor cost |
| `UFRSOVERHCOST` | float |  | IFRS overhead share |
| `UFRSTOTALCOST` | float |  | IFRS total cost |
| `UFRSMATERIALRPCOST` | float |  | IFRS material cost in reporting currency |
| `UFRSEQUIPTRPCOST` | float |  | IFRS tool cost in reporting currency |
| `UFRSWSRPCOST` | float |  | IFRS workstation cost in reporting currency |
| `UFRSLABORRPCOST` | float |  | IFRS labor cost in reporting currency |
| `UFRSOVERHRPCOST` | float |  | IFRS overhead share in reporting currency |
| `UFRSTOTALRPCOST` | float |  | IFRS total cost in reporting currency |
| `STDOVERHCOSTG1 … STDOVERHCOSTG10` | float |  | Standard overhead share (10 fields) |
| `STDOVERHRPCOSTG1 … STDOVERHRPCOSTG10` | float |  | Standard overhead share (reporting currency) (10 fields) |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `REWORK` | smallint |  | Rework possible |
| `PRINTDATE` | datetime |  | Print date |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `REVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](16-uretim-tanimlari.md#lg_xxx_rtngline) |  |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) |  |
| `OPREQREF` | [`LG_XXX_OPRTREQ`](16-uretim-tanimlari.md#lg_xxx_oprtreq) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## LG_XXX_PREVDISPLINE

Precedence links between work orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `DISPLINEREF` | int |  | Work order reference |
| `PREVLINEREF` | int |  | Previous work order reference |
| `OVERLAPPER` | float |  | Overlap rate (%) |
| `LINENR` | smallint |  | Line number |
| `OVERLAPTYPE` | smallint |  | Overlap type |
| `OVERLAPAMNT` | float |  | Overlap quantity |
| `OVERLAPMETHOD` | smallint |  | Overlap method * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `PREVLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |

## LG_XXX_POLINE

Production order lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `DISPLINEREF` | int |  | Work order reference |
| `BOMMASTERREF` | int |  | Product BOM reference |
| `BOMREVREF` | int |  | Product BOM revision reference |
| `LINETYPE` | smallint |  | Line type |
| `LINECLSTYPE` | smallint |  | Line type (0: Material, 10: Material class) |
| `LINENO_` | smallint |  | Line number |
| `OUTITEMREF` | int |  | Material card reference |
| `ITEMREF` | int |  | Material card reference |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `UINFO1 … UINFO8` | float |  | Conversion factor (8 fields) |
| `AMOUNT` | float |  | Amount |
| `FORMULA` | varchar | 121 | Formula |
| `FORMULAITEMREF` | int |  | Material card reference |
| `SCRAPFACT` | float |  | Scrap factor (%) |
| `SCRAPCALC` | smallint |  | Scrap calculation |
| `SCALABLE` | smallint |  | Scalable |
| `ALTITEMUSE` | smallint |  | Use of alternative materials |
| `TEMPINUSE` | smallint |  | Consignment usage |
| `NEXTLEVBOMREF` | int |  | Product BOM reference |
| `SPECODE` | varchar | 11 | Line special code |
| `LINEEXP` | varchar | 51 | Line description |
| `INVENNO` | smallint |  | Warehouse number |
| `ENGINEERING` | smallint |  | Engineering |
| `PRODUCTION` | smallint |  | Production |
| `COST` | smallint |  | Costing |
| `COSTRATE` | float |  | Cost coefficient |
| `WFSTATUS` | int |  | Not in use |
| `ROUTLINEREF` | int |  | Production routing line reference |
| `OPERATIONREF` | int |  | Operation reference |
| `DETLINE` | smallint |  | Detail line |
| `PREVLINEREF` | int |  | Production order line reference |
| `EFFECTOPTIME` | smallint |  | Affects operation time |
| `NEXTLEVREVREF` | int |  | Product BOM revision reference |
| `PARENTID` | int |  | Main link |
| `CURRENTID` | int |  | Link number |
| `GROSSUINFO1` | float |  | Gross unit conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross unit conversion factor 2 |
| `USESTDCOST` | smallint |  | Standard cost usage |
| `PROJECTREF` | int |  | Project reference |
| `VARIANTREF` | int |  | Variant reference |
| `FORMULAVRNTREFS1 … FORMULAVRNTREFS10` | int |  | Formula variant reference * (10 fields) |
| `MEETTYPE` | smallint |  | Delivery method |
| `INVUSEPARAM` | smallint |  | 0: All warehouses are checked, 1: Selected warehouses are checked |
| `FACTORYNR` | smallint |  | Factory number |
| `PRODORDTYP` | smallint |  | Production order type * |
| `BOMTYPE` | smallint |  | BOM type |
| `NEXTLEVBOMTYPE` | smallint |  | Lower-level BOM type * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `OUTITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `FORMULAITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `NEXTLEVBOMREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](16-uretim-tanimlari.md#lg_xxx_rtngline) |  |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) |  |
| `PREVLINEREF` | [`LG_XXX_POLINE`](#lg_xxx_poline) |  |
| `NEXTLEVREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_PARAMASGN

Production order parameters

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BOMPARAMREF` | int |  | Product BOM parameter reference |
| `PRODORDREF` | int |  | Production order reference |
| `PARAMVAL` | float |  | Parameter value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMPARAMREF` | [`LG_XXX_BOMPARAM`](16-uretim-tanimlari.md#lg_xxx_bomparam) |  |
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |

## LG_XXX_PEGGING

Links between production orders and orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PEGTYPE` | smallint |  | Transaction link type (0: Receipt link; 1: Issue link) |
| `PEGREF` | int |  | Transaction link reference |
| `RELTYPE` | smallint |  | If pegType is 0 (0: Production order, 1: Purchase order), if pegType is 1 (0: Production order, 1: Sales order) |
| `PRODORDREF` | int |  | Production order reference |
| `SUBCONTREF` | int |  | Subcontracting order reference |
| `PORDFICHEREF` | int |  | Order slip reference |
| `PORDLINEREF` | int |  | Order line reference |
| `ITEMREF` | int |  | Material card reference |
| `AMOUNT` | float |  | Quantity |
| `UOMREF` | int |  | Unit reference |
| `CANCHANGE` | smallint |  | Changeable |
| `DISPLINEREF` | int |  | Work order reference |
| `PRODLINEREF` | int |  | Production order line reference |
| `OTHERPEGREF` | int |  | Other price determination reference |
| `PERIODNR` | int |  | Period number |
| `MRPPROPREF` | int |  | MRP proposal reference |
| `PDEMFICHEREF` | int |  | Demand slip reference |
| `PDEMLINEREF` | int |  | Demand line reference |
| `VARIANTREF` | int |  | Variant reference |
| `FICHETYPE` | smallint |  | Slip type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `PORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `PORDLINEREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `PRODLINEREF` | [`LG_XXX_POLINE`](#lg_xxx_poline) |  |
| `OTHERPEGREF` | [`LG_XXX_PEGGING`](#lg_xxx_pegging) |  |
| `MRPPROPREF` | [`LG_XXX_MRPPROPOSAL`](18-mrp.md#lg_xxx_mrpproposal) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_PROCUREMENT

Material fulfillment records of production

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `POLINEREF` | int |  | Production order line reference |
| `DISPLINEREF` | int |  | Work order reference |
| `INVENNR` | smallint |  | Destination warehouse number (supply) |
| `ITEMREF` | int |  | Supplied material reference |
| `UOMREF` | int |  | Unit reference |
| `AMOUNT` | float |  | Quantity |
| `MAINITEMREF` | int |  | Main material reference |
| `MAINUOMREF` | int |  | Main unit reference |
| `MAINAMOUNT` | float |  | Main quantity |
| `PROCURETYPE` | smallint |  | Supply type |
| `FICHEREF` | int |  | Slip reference |
| `FICHELINEREF` | int |  | Slip line reference |
| `CLCARDREF` | int |  | Customer/vendor account reference (if the supply method is 'Order') |
| `PLNSTFICHEREF` | int |  | Planned material slip reference |
| `PLNSTLINEREF` | int |  | Planned material slip line reference |
| `UINFO1` | float |  | Alternative material unit conversion factor |
| `UINFO2` | float |  | Alternative material unit conversion factor |
| `UINFO3 … UINFO8` | float |  | Alternative material unit dimension coefficient (6 fields) |
| `ITEMALTER` | smallint |  | Supply with an alternative material |
| `ITEMTEMP` | smallint |  | Supply with a consignment material |
| `MAINUINFO1 … MAINUINFO8` | float |  | Main material unit conversion factor (8 fields) |
| `GROSSUINFO1` | float |  | Gross alternative material unit conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross alternative material unit conversion factor 2 |
| `GROSSMAINUINFO1` | float |  | Gross main material unit conversion factor 1 |
| `GROSSMAINUINFO2` | float |  | Gross main material unit conversion factor 2 |
| `CONVERTED` | smallint |  | Data update |
| `VARIANTREF` | int |  | Variant reference |
| `MAINVARIANTREF` | int |  | Main variant reference |
| `PRODORDTYP` | smallint |  | Production order type * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `POLINEREF` | [`LG_XXX_POLINE`](#lg_xxx_poline) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `MAINITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `MAINUOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `PLNSTFICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) |  |
| `PLNSTLINEREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) |  |
| `FICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `LOGICALREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `MAINVARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_OCCUPATION

Resource usage of work orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `DISPLINEREF` | int |  | Work order reference |
| `OCCSTATUS` | smallint |  | Resource status (1: Planned; 2: Actual) |
| `OCCTYPE` | smallint |  | Source type |
| `LABORREQREF` | int |  | Labor requirement reference |
| `EMPREF` | int |  | Employee reference |
| `TOOLREQREF` | int |  | Tool requirement reference |
| `TOOLREF` | int |  | Tool reference |
| `AMOUNT` | float |  | Quantity |
| `BEGDATE` | datetime |  | Start date (OCCSTATUS) |
| `BEGTIME` | int |  | Start time (OCCSTATUS) |
| `ENDDATE` | datetime |  | End date |
| `ENDTIME` | int |  | End date |
| `DURATION` | float |  | Duration (OCCSTATUS) |
| `WIZENTRY` | smallint |  | User entry |
| `COSTFACTOR` | float |  | Cost coefficient |
| `OPDURATION` | float |  | Operation time |
| `OPAMOUNT` | float |  | Operation quantity |
| `SETUPTIME` | int |  | Setup time |
| `RUNBATCH` | float |  | Operation batch |
| `RUNTIME` | int |  | Operation time |
| `MOVEBATCH` | float |  | Transfer batch |
| `MOVETIME` | int |  | Transfer time |
| `CALCTYP` | smallint |  | Operation time calculation type |
| `WAITBATCH` | float |  | Waiting batch quantity * |
| `WAITTIME` | int |  | Waiting time * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `LABORREQREF` | [`LG_XXX_LABORREQ`](16-uretim-tanimlari.md#lg_xxx_laborreq) |  |
| `EMPREF` | [`LG_XXX_EMPLOYEE`](16-uretim-tanimlari.md#lg_xxx_employee) |  |
| `TOOLREQREF` | [`LG_XXX_TOOLREQ`](16-uretim-tanimlari.md#lg_xxx_toolreq) |  |
| `TOOLREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

## LG_XXX_OCCUPATN

Employees and tools assigned to work orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order card - link to the PRODORD table |
| `POLINEREF` | int |  | Work order reference - link to the DISPLINE table |
| `OCCTYPE` | smallint |  | Resource type (1: Employee, 2: Tool) |
| `OCCEXP` | varchar |  | Resource description |
| `LABORREQREF` | int |  | Employee requirement card - link to the EMPLOYEE table |
| `EMPREF` | int |  | Employee card reference - link to the EMPLOYEE table |
| `TOOLREQREF` | int |  | Tool requirement reference - link to the TOOLREQ table |
| `TOOLREF` | int |  | Tool card reference - link to the TOOLREQ table |
| `BEGDATE` | datetime |  | Start date |
| `BEGTIME` | int |  | Start hour |
| `ENDDATE` | datetime |  | End date |
| `ENDTIME` | int |  | End hour |
| `DURATION` | float |  | Duration |
| `ACTBEGDATE` | datetime |  | Actual start date |
| `ACTBEGTIME` | int |  | Actual start time |
| `ACTENDDATE` | datetime |  | Actual end date |
| `ACTENDTIME` | int |  | Actual end time |
| `ACTDURATION` | float |  | Actual duration |
| `AMOUNT` | float |  | Quantity |

## LG_XXX_DSPLNOPCMPPG

Work order operation completion records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `DISPLINEREF` | int |  | Work order reference |
| `ITEMREF` | int |  | Material card reference |
| `DETLINE` | smallint |  | Detail line |
| `PARENTITEMREF` | int |  | Parent material reference * |
| `LINENO_` | smallint |  | Line number |
| `CONSUMPAMNT` | float |  | Consumption quantity * |
| `WASTEAMNT` | float |  | Scrap quantity * |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) | * |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_STOPTRANS

Work order downtime transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PRODORDREF` | int |  | Production order reference |
| `DISPLINEREF` | int |  | Work order reference |
| `OPREF` | int |  | Operation reference |
| `WSREF` | int |  | Workstation reference |
| `CAUSEREF` | int |  | Downtime reason reference |
| `STOPDATE` | datetime |  | Stop date |
| `STOPTIME` | int |  | Stop time |
| `STARTDATE` | datetime |  | Start date |
| `STARTTIME` | int |  | Start time |
| `STOPDURATION` | float |  | Downtime |
| `AFFECTSCOST` | smallint |  | Affects cost |
| `AFFECTSPLAN` | smallint |  | Affects the plan |
| `TRANSEXP` | varchar | 51 | Transaction description |
| `LINENR` | smallint |  | Line number |
| `WSPARTREF` | int |  | Split workstation reference |
| `ACTIVEPARTNUM` | smallint |  | Number of active parts |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `OPREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `CAUSEREF` | [`LG_XXX_STOPCAUSE`](16-uretim-tanimlari.md#lg_xxx_stopcause) |  |

## LG_XXX_ITMWSTOT

Workstation totals of materials

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference - link to the ITEMS table |
| `WSREF` | int |  | Workstation card reference - link to the WORKSTAT table (-1: all workstations) |
| `DATE_` | datetime |  | Date ('19.05.1919': cumulative total) |
| `PLNPRODIN` | float |  | Planned receipts from production |
| `PLNPRODOUT` | float |  | Planned consumption and scrap |
| `PLNOTHERIN` | float |  | Planned other receipts |
| `PLNOTHEROUT` | float |  | Planned other issues |
| `PLNWHOUSEIN` | float |  | Planned warehouse receipts |
| `PLNWHOUSEOUT` | float |  | Planned warehouse issues |
| `ACTPRODIN` | float |  | Actual receipts from production |
| `ACTPRODOUT` | float |  | Actual consumption and scrap |
| `ACTOTHERIN` | float |  | Actual other receipts |
| `ACTOTHEROUT` | float |  | Actual other issues |
| `ACTWHOUSEIN` | float |  | Actual warehouse receipts |
| `ACTWHOUSEOUT` | float |  | Actual warehouse issues |
| `ONHAND` | float |  | On hand |
| `LASTTRDATE` | datetime |  | Last transaction date |
| `RESERVED` | float |  | Actual stock |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |

## LG_XXX_XX_ITMWSTOT

Workstation totals of materials (by period)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Not in use |
| `WSREF` | int |  | Not in use |
| `DATE_` | datetime |  | Not in use |
| `PLNPRODIN` | float |  | Not in use |
| `PLNPRODOUT` | float |  | Not in use |
| `PLNOTHERIN` | float |  | Not in use |
| `PLNOTHEROUT` | float |  | Not in use |
| `PLNWHOUSEIN` | float |  | Not in use |
| `PLNWHOUSEOUT` | float |  | Not in use |
| `ACTPRODIN` | float |  | Not in use |
| `ACTPRODOUT` | float |  | Not in use |
| `ACTOTHERIN` | float |  | Not in use |
| `ACTOTHEROUT` | float |  | Not in use |
| `ACTWHOUSEIN` | float |  | Not in use |
| `ACTWHOUSEOUT` | float |  | Not in use |
| `ONHAND` | float |  | Not in use |
| `LASTTRDATE` | datetime |  | Not in use |
| `TRANSFERRED` | float |  | Not in use |
| `AVGVALUE` | float |  | Not in use |
| `AVGCURRVAL` | float |  | Not in use |

## LG_XXX_POACCREF

Production order G/L links

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PORDREF` | int |  | Production order reference |
| `TYP` | smallint |  | G/L account link type |
| `WSREF` | int |  | Workstation reference |
| `ACCOUNTREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `OVHDREF` | int |  | Overhead (issue) card reference |
| `STREF` | int |  | Material reference |
| `OVHDTRANTYP` | smallint |  | Overhead transaction type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
