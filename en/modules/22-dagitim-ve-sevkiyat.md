# Distribution and Shipping

[← Home](../README.md) · [Türkçe](../../moduller/22-dagitim-ve-sevkiyat.md) · 13 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_DISTORD`](#lg_xxx_xx_distord) | Distribution orders |
| [`LG_XXX_XX_DISTORDLINE`](#lg_xxx_xx_distordline) | Distribution order lines |
| [`LG_XXX_DISTROUTING`](#lg_xxx_distrouting) | Distribution routes |
| [`LG_XXX_DISTROUTLINE`](#lg_xxx_distroutline) | Distribution route lines |
| [`LG_XXX_DISTVEHICLE`](#lg_xxx_distvehicle) | Distribution vehicles |
| [`LG_XXX_VEHICLECLSHIP`](#lg_xxx_vehicleclship) | Vehicle days by customer/vendor account or shipping address |
| [`LG_XXX_VEHICLEWHOUSE`](#lg_xxx_vehiclewhouse) | Warehouse shipping days of vehicles |
| [`L_DRIVERS`](#l_drivers) | Drivers |
| [`L_SHPAGENT`](#l_shpagent) | Carrier (shipping) companies |
| [`L_SHPTYPES`](#l_shptypes) | Delivery methods |
| [`L_PCKCODES`](#l_pckcodes) | Package/container codes |
| [`LG_XXX_XX_UETDSVOYAGE`](#lg_xxx_xx_uetdsvoyage) | U-ETDS (Turkish electronic transport monitoring system) trip notifications |
| [`LG_XXX_XX_UETDSCARGOINFO`](#lg_xxx_xx_uetdscargoinfo) | U-ETDS (Turkish electronic transport monitoring system) load information |

## LG_XXX_XX_DISTORD

Distribution orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar | 17 | Distribution order slip number |
| `DATE_` | datetime |  | Date |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `VEHICLEREF` | int |  | Tool reference |
| `ROUTREF` | int |  | Distribution route reference |
| `STATUS` | smallint |  | Status (0: Proposal; 1: Can be shipped; 2: Shipped) |
| `MAXCLIENTLIMIT` | smallint |  | Maximum customer limit |
| `LOADRATE` | float |  | Load rate |
| `WFSTATUS` | int |  | Not in use |
| `SALESMANREF` | int |  | Salesperson reference |
| `GODATE` | datetime |  | Distribution vehicle start date |
| `RETURNDATE` | datetime |  | Distribution vehicle return date |
| `ORDFCWITHPAY` | smallint |  | Order slip with payment * |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk (0: Does not affect, 1: Affects) |
| `AFFECTRISK` | smallint |  | Affects risk |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `FACTORY` | smallint |  | Factory |
| `PRINTCNT` | smallint |  | Print count |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTDATE` | datetime |  | Print date |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VEHICLEREF` | [`LG_XXX_DISTVEHICLE`](#lg_xxx_distvehicle) |  |
| `ROUTREF` | [`LG_XXX_DISTROUTING`](#lg_xxx_distrouting) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |

## LG_XXX_XX_DISTORDLINE

Distribution order lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DISTORDERREF` | int |  | Distribution order reference |
| `ITEMREF` | int |  | Material reference |
| `LINETYPE` | smallint |  | Line type (1: Discount; 2: Promotion; 7: Mixed package) |
| `ORDFICHEREF` | int |  | Order slip reference |
| `ORDLINEREF` | int |  | Order slip line reference |
| `CLIENTREF` | int |  | Customer reference |
| `SALESMAN` | int |  | Salesperson reference |
| `DATE_` | datetime |  | Date |
| `DUEDATE` | datetime |  | Shipping date |
| `ORDERAMOUNT` | float |  | Remaining quantity on the order line |
| `SHIPAMOUNT` | float |  | Shipping quantity |
| `REMAMOUNT` | float |  | Distribution remaining quantity |
| `UOMREF` | int |  | Unit reference |
| `COUNTRYCODE` | varchar | 13 | Country code |
| `CITYCODE` | varchar | 13 | City code |
| `TOWNCODE` | varchar | 13 | District code |
| `DISTRICTCODE` | varchar | 13 | Neighborhood code |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `FACTORY` | smallint |  | Factory number |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `RISKSTATUS` | smallint |  | Risk status (0: No risk; 1: Risky; 2: Insufficient stock) |
| `CAMPAIGNREFS1 … CAMPAIGNREFS5` | int |  | Campaign card reference (5 fields) |
| `POINTCAMPREF` | int |  | Campaign points reference |
| `ITEMTRACKTYPE` | smallint |  | Material tracking type |
| `LOCTRACKING` | smallint |  | Storage location tracking |
| `LINENR` | smallint |  | Line number |
| `REASONFORNOTSHP` | smallint |  | Reason it cannot be shipped |
| `CMPGLINEREF` | int |  | Campaign line reference |
| `DORDSTATUS` | smallint |  | Distribution order status |
| `DORDGODATE` | datetime |  | Distribution order shipping date |
| `DORDRETURNDATE` | datetime |  | Distribution order return date |
| `UINFO1` | float |  | Conversion factor |
| `UINFO2` | float |  | Conversion factor |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 |
| `ORDLNWITHPAY` | smallint |  | Order line with payment |
| `POINTCAMPREFS1` | int |  | Points campaign card reference 1 |
| `POINTCAMPREFS2` | int |  | Points campaign card reference 2 |
| `POINTCAMPREFS3` | int |  | Points campaign card reference 3 |
| `POINTCAMPREFS4` | int |  | Points campaign card reference 4 |
| `CMPGLINEREFS1` | int |  | Campaign line reference 1 |
| `CMPGLINEREFS2` | int |  | Campaign line reference 2 |
| `CMPGLINEREFS3` | int |  | Campaign line reference 3 |
| `CMPGLINEREFS4` | int |  | Campaign line reference 4 |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk (0: Does not affect, 1: Affects) |
| `VARIANTREF` | int |  | Variant reference |
| `AFFECTRISK` | smallint |  | Affects risk |
| `PLNSHIPDAY` | smallint |  | Planned shipping day |
| `PLNSHIPTIME` | int |  | Planned shipping hour |
| `ACTSHIPDAY` | smallint |  | Actual shipping day |
| `ACTSHIPTIME` | int |  | Actual shipping hour |
| `DISTANCE` | float |  | Distance |
| `PREPSTATUS` | smallint |  | Preparation status * |
| `DISTROUTELNREF` | int |  | Distribution route line reference |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DISTORDERREF` | [`LG_XXX_XX_DISTORD`](#lg_xxx_xx_distord) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `ORDLINEREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `SALESMAN` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `CAMPAIGNREFS1` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS2` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS3` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS4` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS5` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `POINTCAMPREF` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CMPGLINEREF` | [`LG_XXX_CMPGNLINE`](06-satis-ve-fiyat.md#lg_xxx_cmpgnline) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_DISTROUTING

Distribution routes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `NAME` | varchar | 51 | Description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `ACTIVE` | smallint |  | Usage status |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `WFSTATUS` | int |  | Not in use |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_DISTROUTLINE

Distribution route lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DISTROUTREF` | int |  | Distribution route reference |
| `LINENR` | smallint |  | Line number |
| `SALESMANREF` | int |  | Salesperson reference |
| `BCOUNTRYCODE` | varchar | 13 | Start country code |
| `BCITYCODE` | varchar | 13 | Start city code |
| `BTOWNCODE` | varchar | 13 | Start district code |
| `BDISTRICTCODE` | varchar | 13 | Start neighborhood code |
| `ECOUNTRYCODE` | varchar | 13 | End country code |
| `ECITYCODE` | varchar | 13 | End city code |
| `ETOWNCODE` | varchar | 13 | End district code |
| `EDISTRICTCODE` | varchar | 13 | End neighborhood code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DISTROUTREF` | [`LG_XXX_DISTROUTING`](#lg_xxx_distrouting) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |

## LG_XXX_DISTVEHICLE

Distribution vehicles

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Code |
| `DEFINITION` | varchar | 51 | Description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `PLAQUE` | varchar | 13 | License plate |
| `WIDTH` | float |  | Width |
| `LENGTH` | float |  | Length |
| `HEIGHT` | float |  | Height |
| `AREA` | float |  | Area |
| `VOLUME_` | float |  | Volume |
| `WEIGHT` | float |  | Weight |
| `WIDTHREF` | int |  | Width reference |
| `LENGTHREF` | int |  | Length reference |
| `HEIGHTREF` | int |  | Height reference |
| `AREAREF` | int |  | Area reference |
| `VOLUMEREF` | int |  | Volume reference |
| `WEIGHTREF` | int |  | Weight reference |
| `SCORE` | float |  | Points |
| `USER1` | varchar | 51 | User 1 |
| `USER2` | varchar | 51 | User 2 |
| `ACTIVE` | smallint |  | Usage status |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `WFSTATUS` | int |  | Not in use |
| `UNITCOST` | float |  | Unit cost |
| `UNITCOSTCODE` | varchar |  | Unit cost code * |
| `WAITINGPRICE` | float |  | Waiting fee * |
| `FIXEDPRICE` | float |  | Fixed price * |
| `MINIMALPRICE` | float |  | Minimum price * |
| `ITMSPECODE` | varchar |  | Material special code * |
| `ITMSPECODE2` | varchar |  | Material special code 2 * |
| `ITMSPECODE3` | varchar |  | Material special code 3 * |
| `ITMSPECODE4` | varchar |  | Material special code 4 * |
| `ITMSPECODE5` | varchar |  | Material special code 5 * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIDTHREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `LENGTHREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `HEIGHTREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `AREAREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `VOLUMEREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `WEIGHTREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

## LG_XXX_VEHICLECLSHIP

Vehicle days by customer/vendor account or shipping address

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `VEHICLEREF` | int |  | Tool reference |
| `CLCARDREF` | int |  | Customer/vendor account reference |
| `SHIPINFOREF` | int |  | Delivery information reference |
| `DAYNR` | smallint |  | Day number * |
| `SHIPBEGTIME` | int |  | Shipping start time |
| `SHIPENDTIME` | int |  | Shipping end time |
| `CANGO` | smallint |  | Shipping possible * |
| `LINENR` | smallint |  | Line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) | * |

## LG_XXX_VEHICLEWHOUSE

Warehouse shipping days of vehicles

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `VEHICLEREF` | int |  | Tool reference |
| `WHOUSENR` | smallint |  | Warehouse number |
| `DAYNR` | smallint |  | Day number * |
| `SHIPBEGTIME` | int |  | Shipping start time |
| `SHIPENDTIME` | int |  | Shipping end time |
| `LINENR` | smallint |  | Line number |

## L_DRIVERS

Drivers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TCNO` | varchar |  | Turkish national ID number |
| `NAME` | varchar |  | Name/description |
| `SURNAME` | varchar |  | Last name |
| `PLATENUM` | varchar |  | License plate |
| `CHASSISNUM` | varchar |  | Trailer/chassis number |

## L_SHPAGENT

Carrier (shipping) companies

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Shipping company code |
| `TITLE` | varchar |  | Shipping company title |
| `EMAIL` | varchar |  | E-mail address |
| `WEBADDR` | varchar |  | Website address |
| `TRACKINGFORM` | varchar |  | Tracking form |
| `ADDR1` | varchar | 51 | Address line 1 |
| `ADDR2` | varchar | 51 | Address line 2 |
| `CITY` | varchar | 41 | City |
| `CITYCODE` | varchar | 13 | City code |
| `COUNTRY` | varchar | 41 | Country |
| `COUNTRYCODE` | varchar | 13 | Country code |
| `TOWN` | varchar | 51 | District |
| `TOWNCODE` | varchar | 13 | District code |
| `DISTRICT` | varchar | 51 | Neighborhood |
| `DISTRICTCODE` | varchar | 13 | District code |
| `POSTCODE` | varchar | 21 | Postal code |
| `TELNRS1` | varchar | 16 | Phone number 1 |
| `TELNRS2` | varchar | 16 | Phone number 2 |
| `FAXNR` | varchar | 16 | Fax number |
| `INCHARGE` | varchar | 21 | Contact person |
| `CLANGUAGE` | smallint |  | Language |
| `TAXNR` | varchar | 21 | Tax number |
| `TCNO` | varchar | 21 | Turkish national ID number |
| `DEFINITION_` | varchar | 201 | Description |
| `NAME` | varchar | 31 | Name |
| `SURNAME` | varchar | 31 | Last name |

## L_SHPTYPES

Delivery methods

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SCODE` | varchar |  | Shipping type code |
| `SDEF` | varchar |  | Shipping type description |
| `SDEF2` | varchar | 51 | Shipment type description 2 |
| `EDICODE` | varchar | 13 | EDI code |

## L_PCKCODES

Package/container codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PCODE` | varchar |  | Package type code |
| `PDEF` | varchar |  | Description |
| `PDEF2` | varchar |  | Description 2 |
| `EDICODE` | varchar |  | EDI code |

## LG_XXX_XX_UETDSVOYAGE

U-ETDS (Turkish electronic transport monitoring system) trip notifications

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PLATENR1` | varchar |  | License plate 1 |
| `DRIVERTCNO1` | varchar |  | Driver's Turkish national ID number 1 |
| `PLATENR2` | varchar |  | License plate 2 |
| `DRIVERTCNO2` | varchar |  | Driver's Turkish national ID number 2 |
| `VOYAGEBEGDATE` | datetime |  | Trip start date |
| `VOYAGEBEGTIME` | int |  | Trip start time |
| `VOYAGEENDDATE` | datetime |  | Trip end date |
| `VOYAGEENDTIME` | int |  | Trip end time |
| `FIRMVOYAGENO` | varchar |  | Company trip number |
| `VOYAGEID` | varchar |  | Trip ID |
| `GENEXP` | varchar |  | General description |

System fields: `RECSTATUS, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_XX_UETDSCARGOINFO

U-ETDS (Turkish electronic transport monitoring system) load information

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `VOYAGEREF` | int |  | Trip reference |
| `TRANSPORTTYPE` | smallint |  | Transport type * |
| `LOADCNTRYCODE` | varchar |  | Loading country code |
| `LOADCNTRYDEF` | varchar |  | Loading country |
| `LOADCITYCODE` | varchar |  | Loading province code |
| `LOADCITYDEF` | varchar |  | Loading province |
| `LOADDSTRCTCODE` | varchar |  | Loading district code |
| `LOADDSTRCTDEF` | varchar |  | Loading district |
| `UNLOADCNTRYCODE` | varchar |  | Unloading country code |
| `UNLOADCNTRYDEF` | varchar |  | Unloading country |
| `UNLOADCITYCODE` | varchar |  | Unloading province code |
| `UNLOADCITYDEF` | varchar |  | Unloading province |
| `UNLOADDSTRCTCODE` | varchar |  | Unloading district code |
| `UNLOADDSTRCTDEF` | varchar |  | Unloading district |
| `LOADDATE` | datetime |  | Loading date |
| `LOADTIME` | int |  | Loading time |
| `UNLOADDATE` | datetime |  | Unloading date |
| `UNLOADTIME` | int |  | Unloading time |
| `LOADTYPE` | varchar |  | Load type |
| `LOADTYPEDEF` | varchar |  | Load type description |
| `LOADAMOUNT` | float |  | Load quantity |
| `LOADUNIT` | varchar |  | Load unit |
| `TRANSPORTMODE` | smallint |  | Transport mode * |
| `UNCODE` | varchar |  | UN (dangerous goods) code |
| `UNDEF` | varchar |  | UN code description |
| `SENDERTITLE` | varchar |  | Sender title |
| `SENDERTAXNO` | varchar |  | Sender tax number |
| `BUYERTITLE` | varchar |  | Receiver title |
| `BUYERTAXNO` | varchar |  | Receiver tax number |
| `FIRMCARGONO` | varchar |  | Company load number * |
| `LINEEXP` | varchar |  | Line description |
| `CARGOID` | varchar |  | Load ID * |
| `LINENR` | smallint |  | Line number |

System fields: `RECSTATUS`
