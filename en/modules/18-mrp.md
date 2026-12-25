# MRP and Planning

[← Home](../README.md) · [Türkçe](../../moduller/18-mrp.md) · 6 tables

| Table | Description |
|---|---|
| [`LG_XXX_MRPHEAD`](#lg_xxx_mrphead) | MRP and MPS headers |
| [`LG_XXX_MRPLINE`](#lg_xxx_mrpline) | MRP lines |
| [`LG_XXX_MRPPEGGING`](#lg_xxx_mrppegging) | MRP requirement links |
| [`LG_XXX_MRPPROPOSAL`](#lg_xxx_mrpproposal) | MRP proposals |
| [`LG_XXX_MRPITEM`](#lg_xxx_mrpitem) | Materials covered by MRP |
| [`LG_XXX_MRPITEMCHG`](#lg_xxx_mrpitemchg) | Materials changed after MRP * |

## LG_XXX_MRPHEAD

MRP and MPS headers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `DEFINITION_` | varchar | 51 | Description |
| `RUNTYPE` | smallint |  | Planning type (1: MPS; 2: MRP) |
| `RUNDATE` | datetime |  | Planning date |
| `USERNO` | smallint |  | User number |
| `FACTNO` | smallint |  | Factory number |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `ACTIVE` | smallint |  | Usage status |
| `DAYCNT` | smallint |  | Number of days |
| `WEEKCNT` | smallint |  | Number of weeks |
| `MONTHCNT` | smallint |  | Number of months |
| `FROZCNT` | smallint |  | Days to be fixed |
| `CHANGEFROZ` | smallint |  | Change status of firm days |
| `WKDYPAR` | smallint |  | Week-to-day distribution parameters |
| `MODYPAR` | smallint |  | Month-to-day distribution parameters |
| `TMPINPAR` | smallint |  | Consignment receipts will be added |
| `SALORDPAR` | smallint |  | Sales orders to be deducted |
| `PURORDPAR` | smallint |  | Purchase orders will be added |
| `PLNINPAR` | smallint |  | Planned receipts will be added |
| `PLNOUTPAR` | smallint |  | Planned issues to be deducted |
| `SALREZPAR` | smallint |  | Only reserved sales orders will be deducted |
| `WHLIST1` | varchar | 251 | Warehouse list 1 |
| `WHLIST2` | varchar | 251 | Warehouse list 2 |
| `WHLIST3` | varchar | 251 | Warehouse list 3 |
| `WHLIST4` | varchar | 251 | Warehouse list 4 |
| `MPSFORSORD` | smallint |  | MPS for orders |
| `DEMFICHEPAR` | smallint |  | Demand slips will be deleted |
| `DEPMPS` | smallint |  | Dependent/independent MRP (0: Independent; 1: Dependent) |
| `CHKRESOCC` | smallint |  | Resource usage (0: Do not check; 1: Check) |
| `WHLIST5` | varchar | 251 | Listed warehouse 5 |
| `WHLIST6` | varchar | 251 | Listed warehouse 6 |
| `WHLIST7` | varchar | 251 | Listed warehouse 7 |
| `WHLIST8` | varchar | 251 | Listed warehouse 8 |
| `WHLIST9 … WHLIST40` | varchar |  | Listed warehouse (32 fields) |
| `MEETPLNINPAR` | smallint |  | Parameter for fulfillment from planned receipts * |
| `BEGTIME` | int |  | Start hour |
| `MPSFORDEM` | smallint |  | MPS for demands |
| `SAFETYSTOCKLEVEL` | smallint |  | Safety stock level * |
| `FORECASTFORDEM` | smallint |  | Forecast for demands * |
| `PURORDPROPOSPAR` | smallint |  | Purchase order proposal parameter * |

## LG_XXX_MRPLINE

MRP lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `USERNO` | smallint |  | User number |
| `FACTNO` | smallint |  | Factory number |
| `RUNDATE` | datetime |  | Planning date |
| `LINETYPE` | smallint |  | Line type (1: MPS; 2: MRP) |
| `DUEDATE` | datetime |  | Due date |
| `PARITEMREF` | int |  | Material class reference (for lines with material class details) |
| `ITEMREF` | int |  | Material reference |
| `UNITREF` | int |  | Main unit reference |
| `REQAMOUNT` | float |  | Total requirement quantity |
| `PRODAMOUNT` | float |  | Total production quantity |
| `FROZEN` | smallint |  | Frozen |
| `CUSTORDERS` | float |  | Customer order amount |
| `USERDEMAND` | float |  | User demand quantity |
| `UNSIZEDAMOUNT` | float |  | Initial user amount |
| `PARENTLINEREF` | int |  | Parent MRP line reference |
| `HEADERREF` | int |  | Header reference |
| `USERINVEN` | float |  | Target stock |
| `DEMANDTOTAL` | float |  | Demand slip total |
| `PLNINVENCHG` | float |  | Planned stock level change |
| `BOMREVREF` | int |  | Product BOM revision reference |
| `SUPPLIERREF` | int |  | Customer/vendor account reference |
| `PRIORITY` | smallint |  | Priority |
| `ORDLINEREF` | int |  | Order transaction reference |
| `VARIANTREF` | int |  | Variant reference |
| `OPERATIONREF` | int |  | Operation reference |
| `WSREF` | int |  | Workstation reference |
| `BOMTYPE` | smallint |  | BOM type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PARENTLINEREF` | [`LG_XXX_MRPLINE`](#lg_xxx_mrpline) |  |
| `HEADERREF` | [`LG_XXX_MRPHEAD`](#lg_xxx_mrphead) |  |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |

## LG_XXX_MRPPEGGING

MRP requirement links

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PARENTTYPE` | smallint |  | Demand/source type |
| `PARENTREF` | int |  | Parent reference |
| `CHILDTYPE` | smallint |  | Child material (3: MRP line; 4: MRP proposal; 5: Purchase order; 6: Production order; 7: Subcontracting order) |
| `CHILDREF` | int |  | Child material |
| `ITEMREF` | int |  | Material card reference |
| `UNITREF` | int |  | Main unit reference (material card) |
| `AMOUNT` | float |  | Amount |
| `ORDPERIOD` | int |  | Period number |
| `HEADERREF` | int |  | Header reference |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PARENTREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | PARENTTYPE = 1 |
| `PARENTREF` | [`LG_XXX_MRPLINE`](#lg_xxx_mrpline) | PARENTTYPE = 3 |
| `PARENTREF` | [`LG_XXX_MRPPROPOSAL`](#lg_xxx_mrpproposal) | PARENTTYPE = 4 |
| `PARENTREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | PARENTTYPE = 5 |
| `PARENTREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) | PARENTTYPE = 6 |
| `CHILDREF` | [`LG_XXX_MRPLINE`](#lg_xxx_mrpline) | CHILDTYPE = 3 |
| `CHILDREF` | [`LG_XXX_MRPPROPOSAL`](#lg_xxx_mrpproposal) | CHILDTYPE = 4 |
| `CHILDREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | CHILDTYPE = 5 |
| `CHILDREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) | CHILDTYPE = 6 |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_MRPPROPOSAL

MRP proposals

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PROPOSALTYPE` | smallint |  | Proposal type (0: Purchase order; 1: Production order; 2: Subcontracting order) |
| `PROPOSALDATE` | datetime |  | Proposal date |
| `ITEMREF` | int |  | Material card reference |
| `UNITREF` | int |  | Unit reference |
| `AMOUNT` | float |  | Amount |
| `CLREF` | int |  | Customer reference |
| `BOMREF` | int |  | Product BOM reference |
| `REVREF` | int |  | Product BOM revision reference |
| `PEGGEDAMOUNT` | float |  | Actual quantity |
| `PARENTPROPREF` | int |  | Main proposal reference |
| `SOURCETYPE` | smallint |  | Source type (1: MPS; 2: MRP) |
| `SOURCEREF` | int |  | Source reference |
| `MOVEDTODEMAND` | smallint |  | To the demand section |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `BOMREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `REVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `PARENTPROPREF` | [`LG_XXX_MRPPROPOSAL`](#lg_xxx_mrpproposal) |  |
| `SOURCEREF` | [`LG_XXX_MRPHEAD`](#lg_xxx_mrphead) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_MRPITEM

Materials covered by MRP

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `HEADERREF` | int |  | MRP and MPS header reference |
| `ITEMREF` | int |  | Material card reference |
| `CHANGED` | smallint |  | Changed / unchanged |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_MRPITEMCHG

Materials changed after MRP *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference |
| `PARITEMREF` | int |  | Material card reference |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
