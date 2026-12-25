# Reporting

[← Home](../README.md) · [Türkçe](../../moduller/32-raporlama.md) · 13 tables

| Table | Description |
|---|---|
| [`L_RPFILTS`](#l_rpfilts) | Report filters |
| [`L_RPFILTS001`](#l_rpfilts001) | Report filters (company number 001) |
| [`L_RPLAYS`](#l_rplays) | Report designs |
| [`L_RPLAYS_001`](#l_rplays_001) | Report designs (company number 001) |
| [`LOGRPFLT`](#logrpflt) | Logo report filters * |
| [`LOGRPLAYS`](#logrplays) | Logo report designs * |
| [`L_TABLELAYS`](#l_tablelays) | Table designs * |
| [`L_DYNREP`](#l_dynrep) | Dynamic reports * |
| [`L_DYNREPUSRR`](#l_dynrepusrr) | Dynamic report user permissions * |
| [`LG_XXX_GAUGPARAM`](#lg_xxx_gaugparam) | Gauge (chart) parameters * |
| [`LG_XXX_REPQUEUE`](#lg_xxx_repqueue) | Report queue * |
| [`L_RPFILTSXXX`](#l_rpfiltsxxx) | Report filter templates |
| [`L_RPLAYS_XXX`](#l_rplays_xxx) | Report designs |

## L_RPFILTS

Report filters

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATATYPE` | smallint |  | Data type |
| `OWNERID` | int |  | Owner |
| `INSTANCE` | int |  | Example |
| `DEFAULTFLG` | smallint |  | Default |
| `TEMPNAME` | varchar |  | Design/filter name |
| `EXPLANATION` | varchar |  | Description |
| `DATASIZE` | int |  | Data size |
| `UPDATEINFO_CREATEDBY` | smallint |  | Created by user * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Creation date * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Creation hour * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Creation minute * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Creation second * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Modified by user * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Modification date * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Modification hour * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Modification minute * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Modification second * |
| `USERDEFAULT` | smallint |  | User default |
| `USERNR` | int |  | User number |
| `AUTHCODE` | varchar |  | Authorization code * |
| `WEBDEFFLG` | smallint |  | Web default * |
| `LDATA` | image |  | Binary data content * |

## L_RPFILTS001

Report filters (company number 001)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATATYPE` | smallint |  | Design type |
| `OWNERID` | int |  | Design no. |
| `INSTANCE` | int |  | Example no. |
| `DEFAULTFLG` | smallint |  | Default flag 1: Default 0: Not default |
| `TEMPNAME` | varchar |  | Design name |
| `EXPLANATION` | varchar |  | Design description |
| `DATASIZE` | int |  | Data length |
| `UPDATEINFO_CREATEDBY` | smallint |  | Code of the user who created the record |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Date the record was created |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Hour the record was created |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Minute the record was created |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Second the record was created |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Code of the user who modified the record |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Date the record was modified |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Hour the record was modified |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Minute the record was modified |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Second the record was modified |
| `LDATA` | image |  | Internal use |

## L_RPLAYS

Report designs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATATYPE` | smallint |  | Data type |
| `OWNERID` | int |  | Owner |
| `INSTANCE` | int |  | Example |
| `DEFAULTFLG` | smallint |  | Default |
| `TEMPNAME` | varchar |  | Design/filter name |
| `EXPLANATION` | varchar |  | Description |
| `DATASIZE` | int |  | Data size |
| `UPDATEINFO_CREATEDBY` | smallint |  | Created by user * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Creation date * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Creation hour * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Creation minute * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Creation second * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Modified by user * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Modification date * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Modification hour * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Modification minute * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Modification second * |
| `USERDEFAULT` | smallint |  | User default |
| `USERNR` | int |  | User number |
| `AUTHCODE` | varchar |  | Authorization code * |
| `WEBDEFFLG` | smallint |  | Web default * |
| `LDATA` | image |  | Binary data content * |

## L_RPLAYS_001

Report designs (company number 001)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATATYPE` | smallint |  | Design type |
| `OWNERID` | int |  | Design no. |
| `INSTANCE` | int |  | Example no. |
| `DEFAULTFLG` | smallint |  | Default flag 1: Default 0: Not default |
| `TEMPNAME` | varchar |  | Design name |
| `EXPLANATION` | varchar |  | Design description |
| `DATASIZE` | int |  | Data length |
| `UPDATEINFO_CREATEDBY` | smallint |  | Code of the user who created the record |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Date the record was created |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Hour the record was created |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Minute the record was created |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Second the record was created |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Code of the user who modified the record |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Date the record was modified |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Hour the record was modified |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Minute the record was modified |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Second the record was modified |
| `LDATA` | image |  | Internal use |

## LOGRPFLT

Logo report filters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATATYPE` | smallint |  | Data type |
| `OWNERID` | int |  | Owner |
| `INSTANCE` | int |  | Example |
| `DEFAULTFLG` | smallint |  | Default |
| `TEMPNAME` | varchar |  | Design/filter name |
| `EXPLANATION` | varchar |  | Description |
| `DATASIZE` | int |  | Data size |
| `UPDATEINFO_CREATEDBY` | smallint |  | Created by user * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Creation date * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Creation hour * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Creation minute * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Creation second * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Modified by user * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Modification date * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Modification hour * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Modification minute * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Modification second * |
| `USERDEFAULT` | smallint |  | User default |
| `USERNR` | int |  | User number |
| `AUTHCODE` | varchar |  | Authorization code * |
| `WEBDEFFLG` | smallint |  | Web default * |
| `LDATA` | image |  | Binary data content * |

## LOGRPLAYS

Logo report designs *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATATYPE` | smallint |  | Data type |
| `OWNERID` | int |  | Owner |
| `INSTANCE` | int |  | Example |
| `DEFAULTFLG` | smallint |  | Default |
| `TEMPNAME` | varchar |  | Design/filter name |
| `EXPLANATION` | varchar |  | Description |
| `DATASIZE` | int |  | Data size |
| `UPDATEINFO_CREATEDBY` | smallint |  | Created by user * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Creation date * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Creation hour * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Creation minute * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Creation second * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Modified by user * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Modification date * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Modification hour * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Modification minute * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Modification second * |
| `USERDEFAULT` | smallint |  | User default |
| `USERNR` | int |  | User number |
| `AUTHCODE` | varchar |  | Authorization code * |
| `WEBDEFFLG` | smallint |  | Web default * |
| `LDATA` | image |  | Binary data content * |

## L_TABLELAYS

Table designs *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATATYPE` | smallint |  | Data type |
| `OWNERID` | int |  | Owner |
| `INSTANCE` | int |  | Example |
| `DEFAULTFLG` | smallint |  | Default |
| `TEMPNAME` | varchar |  | Design/filter name |
| `EXPLANATION` | varchar |  | Description |
| `DATASIZE` | int |  | Data size |
| `UPDATEINFO_CREATEDBY` | smallint |  | Created by user * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Creation date * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Creation hour * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Creation minute * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Creation second * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Modified by user * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Modification date * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Modification hour * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Modification minute * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Modification second * |
| `USERDEFAULT` | smallint |  | User default |
| `USERNR` | int |  | User number |
| `AUTHCODE` | varchar |  | Authorization code * |
| `WEBDEFFLG` | smallint |  | Web default * |
| `LDATA` | image |  | Binary data content * |

## L_DYNREP

Dynamic reports *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `REPID` | int |  | Report ID * |
| `MODULEID` | smallint |  | Module ID |
| `REPORTGRPID` | smallint |  | Report group ID * |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |
| `REPORTOWNER` | smallint |  | Report owner * |
| `REPORTTYPE` | smallint |  | Report type * |
| `GETTFROMFILTER` | smallint |  | Take the title from the filter * |
| `PRNTTALLPAGES` | smallint |  | Print the title on all pages * |
| `GETSHWDETFILTER` | smallint |  | Take the detail display from the filter * |
| `ENGINEVER` | int |  | Report engine version |
| `REPORTVER` | varchar |  | Report version * |
| `DONTPRNTMSTRDETNOTEX` | smallint |  | Do not print main lines without details |
| `NAME` | varchar |  | Name/description |
| `NAME_LNGLISTID` | int |  | Report name language list ID * |
| `TITLE` | varchar |  | Title |
| `TITLE_LNGLISTID` | int |  | Report title language list ID * |
| `DBTYPE` | smallint |  | Database type * |
| `USERCANSORTGRP` | smallint |  | User groups can sort * |
| `FLNAMEFORNAV` | varchar |  | File name for navigation * |
| `LDATA` | image |  | Binary data content |

## L_DYNREPUSRR

Dynamic report user permissions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `USERNR` | smallint |  | User number |
| `REPID` | int |  | Report ID * |
| `ALLOWCUSTDSGN` | smallint |  | Allow design changes * |
| `ALLOWCUSTDSGNSEL` | smallint |  | Allow design selection * |
| `ALLOWUSEREPORT` | smallint |  | Allow report usage * |
| `FIRMNR` | smallint |  | Company number |

## LG_XXX_GAUGPARAM

Gauge (chart) parameters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `USERNR` | smallint |  | User number |
| `GAUGTYPE` | smallint |  | Gauge type |
| `CARDREF` | int |  | Card reference |
| `BRANCH` | smallint |  | Division |
| `CURRTYPE` | smallint |  | Currency type |
| `CARDTYPE` | smallint |  | Card type |
| `ANTIALS` | smallint |  | Anti-aliasing |
| `SHOWMARGIN` | smallint |  | Show margin |
| `SHOWCIRCLES` | smallint |  | Show circles |
| `SHOWMAINTICKS` | smallint |  | Show major lines |
| `SHOWSUBTICKS` | smallint |  | Show minor lines |
| `SHOWINDICATORMIN` | smallint |  | Show lower zone indicator |
| `SHOWINDICATORMID` | smallint |  | Show middle zone indicator |
| `SHOWINDICATORMAX` | smallint |  | Show upper zone indicator |
| `SHOWVALUES` | smallint |  | Show values |
| `SHOWCENTER` | smallint |  | Show center |
| `SHOWFRAME` | smallint |  | Show frame |
| `SHOW3D` | smallint |  | Show in 3D |
| `SHOWCAPTION` | smallint |  | Show title |
| `INDMIN` | int |  | Lower zone limit * |
| `INDMAX` | int |  | Upper zone limit * |
| `CENTRADIUS` | int |  | Center radius * |
| `CIRCRADIUS` | int |  | Circle radius |
| `SCALE` | int |  | Scale factor * |
| `SCALEST` | int |  | Scale start * |
| `ANGLE` | int |  | Angle |
| `AWIDTH` | int |  | Needle width * |
| `NMAINT` | int |  | Number of major lines * |
| `LMAINT` | int |  | Major line length * |
| `LSUBT` | int |  | Minor line length * |
| `CAPT` | varchar |  | Title text * |
| `MINC` | int |  | Lower zone color * |
| `MIDC` | int |  | Middle zone color * |
| `MAXC` | int |  | Upper zone color * |
| `FACEC` | int |  | Gauge background color * |
| `TICKSC` | int |  | Line color * |
| `VALUEC` | int |  | Value color * |
| `CAPTIONC` | int |  | Title color * |
| `ARROWC` | int |  | Needle color * |
| `MARGINC` | int |  | Border color * |
| `CENTERC` | int |  | Center color * |
| `CIRCLEC` | int |  | Circle color * |
| `TIMEINTERVAL` | float |  | Time interval * |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `HORZROTATE` | smallint |  | Horizontal rotation * |
| `VERTROTATE` | smallint |  | Vertical rotation * |
| `RATE3B` | smallint |  | 3D ratio * |
| `ENLARGERATE` | smallint |  | Zoom ratio * |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_REPQUEUE

Report queue *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TASKID` | int |  | Task ID * |
| `QUEUEID` | varchar |  | Queue ID |
| `DEVTYPE` | smallint |  | Output device type * |
| `GRIDTYPE` | smallint |  | List type * |
| `CUSTDSGREF` | int |  | Custom design reference * |
| `FILTERREF` | int |  | Sales activity tree material filter reference |
| `QUEUEDATE` | datetime |  | Date queued |
| `QUEUETIME` | int |  | Queue time |
| `STATUS` | smallint |  | Status |
| `RESULT` | smallint |  | Result |

## L_RPFILTSXXX

Report filter templates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record ID (primary key) |
| `DEFAULTFLG` | smallint |  | Default |
| `EXPLANATION` | varchar | 81 | Description |
| `USERNR` | int |  | User number |
| `AUTHCODE` | varchar | 11 | Authorization code |
| `LDATA` | image |  | Binary data content |

System fields: `UPDATEINFO_CREATEDBY, UPDATEINFO_CREATEDDATE, UPDATEINFO_CREATEDHOUR, UPDATEINFO_CREATEDMIN, UPDATEINFO_CREATEDSEC, UPDATEINFO_MODIFIEDBY, UPDATEINFO_MODIFIEDDATE, UPDATEINFO_MODIFIEDHOUR, UPDATEINFO_MODIFIEDMIN, UPDATEINFO_MODIFIEDSEC`

## L_RPLAYS_XXX

Report designs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record ID (primary key) |
| `DEFAULTFLG` | smallint |  | Default |
| `EXPLANATION` | varchar | 81 | Description |
| `USERNR` | int |  | User number |
| `AUTHCODE` | varchar | 11 | Authorization code |
| `LDATA` | image |  | Binary data content |

System fields: `UPDATEINFO_CREATEDBY, UPDATEINFO_CREATEDDATE, UPDATEINFO_CREATEDHOUR, UPDATEINFO_CREATEDMIN, UPDATEINFO_CREATEDSEC, UPDATEINFO_MODIFIEDBY, UPDATEINFO_MODIFIEDDATE, UPDATEINFO_MODIFIEDHOUR, UPDATEINFO_MODIFIEDMIN, UPDATEINFO_MODIFIEDSEC`
