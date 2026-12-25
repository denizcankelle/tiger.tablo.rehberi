# Quality Control

[← Home](../README.md) · [Türkçe](../../moduller/20-kalite-kontrol.md) · 6 tables

| Table | Description |
|---|---|
| [`LG_XXX_QCSET`](#lg_xxx_qcset) | Quality control criteria sets |
| [`LG_XXX_QCSLINE`](#lg_xxx_qcsline) | Quality control criteria |
| [`LG_XXX_QCLVAL`](#lg_xxx_qclval) | Quality control criteria values |
| [`LG_XXX_QASGN`](#lg_xxx_qasgn) | Quality control assignments |
| [`LG_XXX_XX_SLQCASGN`](#lg_xxx_xx_slqcasgn) | Serial/lot quality control results |
| [`LG_XXX_QCTRANSFERPARAM`](#lg_xxx_qctransferparam) | Warehouse transfer parameters after quality control * |

## LG_XXX_QCSET

Quality control criteria sets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Quality control code |
| `NAME` | varchar | 51 | Quality control description |
| `ITYPE` | smallint |  | Quality control type |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `WFSTATUS` | int |  | Not in use |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS, GUID`

## LG_XXX_QCSLINE

Quality control criteria

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Quality control line code |
| `NAME` | varchar | 51 | Quality control line description |
| `SETREF` | int |  | Quality control set reference |
| `QTYPE` | smallint |  | Type (0: Quantitative, 1: Qualitative) |
| `QUNIT` | varchar | 11 | Quality control unit |
| `TOOLCODE` | varchar | 25 | Quality control tool |
| `CONTROLLER` | smallint |  | Inspector |
| `INSPPOINT` | smallint |  | Inspection point |
| `INSPFICHES1` | smallint |  | Material management slips |
| `INSPFICHES2` | smallint |  | Purchase delivery notes |
| `INSPFICHES3` | smallint |  | Sales and distribution delivery notes |
| `IMPORTANCE` | varchar | 11 | Priority level |
| `FREQUENCY` | float |  | Quality control interval |
| `COUNTER` | float |  | Number of inspections |
| `SAMPLESIZE` | float |  | Sample quantity |
| `NOMVAL` | float |  | Nominal value |
| `MINVAL` | float |  | Minimum value |
| `MAXVAL` | float |  | Maximum value |
| `MINTOL` | float |  | (-) Tolerance |
| `MAXTOL` | float |  | (+) Tolerance |
| `EXPLINE` | varchar | 81 | Description line |
| `CONFORMRATE` | smallint |  | Acceptance rate (%) |
| `LINENO_` | smallint |  | Line number |
| `TOOLREF` | int |  | Tool reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SETREF` | [`LG_XXX_QCSET`](#lg_xxx_qcset) |  |
| `TOOLREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

## LG_XXX_QCLVAL

Quality control criteria values

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Quality control value code |
| `NAME` | varchar | 51 | Quality control value description |
| `SETREF` | int |  | Quality control set reference |
| `LINEREF` | int |  | Quality control line reference |
| `TARGETFLAG` | smallint |  | Target flag |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `LINENO_` | smallint |  | Line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SETREF` | [`LG_XXX_QCSET`](#lg_xxx_qcset) |  |
| `LINEREF` | [`LG_XXX_QCSLINE`](#lg_xxx_qcsline) |  |

## LG_XXX_QASGN

Quality control assignments

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SETREF` | int |  | Quality control set reference |
| `LINEREF` | int |  | Quality control line reference |
| `IMPORTANCE` | varchar | 11 | Priority level |
| `FREQUENCY` | float |  | Quality control interval |
| `COUNTER` | float |  | Number of inspections |
| `SAMPLESIZE` | float |  | Sample quantity |
| `NOMVAL` | float |  | Nominal value |
| `MINVAL` | float |  | Minimum value |
| `MINTOL` | float |  | (-) Tolerance |
| `MAXVAL` | float |  | Maximum value |
| `PLUSTOL` | float |  | (+) Tolerance |
| `INSPPOINT` | smallint |  | Inspection point |
| `INSPFICHES1` | smallint |  | Material management slips |
| `INSPFICHES2` | smallint |  | Purchase delivery notes |
| `INSPFICHES3` | smallint |  | Sales and distribution delivery notes |
| `ASGNREF` | int |  | Assignment reference |
| `OPITEMREF` | int |  | Additional material reference |
| `ASGNTYPE` | smallint |  | Assignment type (0: Material; 2: Operation) |
| `VALREF` | int |  | Quality control value reference |
| `LINENO_` | smallint |  | Line number |
| `REVISIONNO` | int |  | Revision number |
| `CONFORMRATE` | smallint |  | Acceptance rate (%) |
| `TOOLCODE` | varchar | 25 | Vehicle code |
| `CONTROLLER` | smallint |  | Inspector |
| `TOOLREF` | int |  | Tool reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SETREF` | [`LG_XXX_QCSET`](#lg_xxx_qcset) |  |
| `LINEREF` | [`LG_XXX_QCSLINE`](#lg_xxx_qcsline) |  |
| `OPITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VALREF` | [`LG_XXX_QCLVAL`](#lg_xxx_qclval) |  |
| `TOOLREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ASGNREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | ASGNTYPE=0 |
| `ASGNREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) | ASGNTYPE=2 |

## LG_XXX_XX_SLQCASGN

Serial/lot quality control results

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ASGNTYPE` | smallint |  | Assignment type (0: Material; 2: Operation) |
| `ITEMREF` | int |  | Material card reference |
| `FICHEREF` | int |  | Slip reference |
| `STTRANSREF` | int |  | Material transaction reference |
| `SLTRANSREF` | int |  | Lot/serial/storage location transaction reference |
| `QCSETREF` | int |  | Quality control set reference |
| `QCCODEREF` | int |  | Quality control code reference |
| `QCVALREF` | int |  | Quality control value reference |
| `QCASGNLOGICREF` | int |  | Quality control assignment reference |
| `QCREVNO` | int |  | Quality control assignment revision number |
| `QTYPE` | smallint |  | Type (0: Quantitative, 1: Qualitative) |
| `LINENR` | smallint |  | Line number |
| `AMOUNT` | float |  | Quantity |
| `QVALUE` | float |  | Quality control value |
| `CONFIRMED` | smallint |  | Quality control value is conforming (0: No, 1: Yes) |
| `QDATE` | datetime |  | Quality control value entry date |
| `CANCELLED` | smallint |  | Canceled (0: No, 1: Yes) |
| `LINEEXP` | varchar | 201 | Line description |
| `QTIME` | int |  | Quality control value entry time |
| `NONCONAMOUNT` | float |  | Nonconforming quantity |
| `QCRESULT` | smallint |  | Quality control result |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | ASGNTYPE=1 |
| `ITEMREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) | ASGNTYPE=2 |
| `FICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | ASGNTYPE=1 |
| `FICHEREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) | ASGNTYPE=2 |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) | ASGNTYPE=1 |
| `STTRANSREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) | ASGNTYPE=2 |
| `SLTRANSREF` | [`LG_XXX_XX_SLTRANS`](01-malzeme.md#lg_xxx_xx_sltrans) |  |
| `QCSETREF` | [`LG_XXX_QCSET`](#lg_xxx_qcset) |  |
| `QCVALREF` | [`LG_XXX_QCLVAL`](#lg_xxx_qclval) |  |
| `QCASGNLOGICREF` | [`LG_XXX_QASGN`](#lg_xxx_qasgn) |  |

## LG_XXX_QCTRANSFERPARAM

Warehouse transfer parameters after quality control *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DIVNR` | smallint |  | Division number |
| `FACTNR` | smallint |  | Factory number |
| `WHNR` | smallint |  | Warehouse number |
| `DESTWHNR` | smallint |  | Destination warehouse number |
| `LINENR` | smallint |  | Line number |
| `QCRESULTTYPE` | smallint |  | Quality control result type * |
