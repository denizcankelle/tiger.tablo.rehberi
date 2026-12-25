# Documents, History and Design

[← Home](../README.md) · [Türkçe](../../moduller/31-dokuman-ve-gecmis.md) · 32 tables

| Table | Description |
|---|---|
| [`LG_XXX_XX_FOLDER`](#lg_xxx_xx_folder) | Document catalogs linked to slips and records |
| [`LG_XXX_XX_PERDOC`](#lg_xxx_xx_perdoc) | Period documents (e.g. material image) |
| [`LG_XXX_FIRMDOC`](#lg_xxx_firmdoc) | Company documents |
| [`LG_FIRMDOC`](#lg_firmdoc) | Documents shared by all companies * |
| [`LG_XXX_RELATEDDOCS`](#lg_xxx_relateddocs) | Documents linked to a letter of credit |
| [`LG_XXX_XX_FICHEOBJECT`](#lg_xxx_xx_ficheobject) | Objects linked to a slip * |
| [`LG_XXX_XX_DOCPRINT`](#lg_xxx_xx_docprint) | Document print records * |
| [`LG_XXX_XX_DOCSCHEMA`](#lg_xxx_xx_docschema) | Document transfer schemas * |
| [`LG_XXX_XX_DOCSELLIST`](#lg_xxx_xx_docsellist) | Document selection lists * |
| [`LG_XXX_XX_LABELS`](#lg_xxx_xx_labels) | Record labels * |
| [`LG_HISTORY`](#lg_history) | Record change history (shared) |
| [`LG_XXX_HISTORY`](#lg_xxx_history) | Record change history (by company) |
| [`LG_XXX_XX_HISTORY`](#lg_xxx_xx_history) | Record change history (by period) |
| [`LG_XXX_CHANGELOG`](#lg_xxx_changelog) | Record change logs |
| [`LG_XXX_XX_DATAEXCHHISTORY`](#lg_xxx_xx_dataexchhistory) | Data exchange history |
| [`LG_XXX_LOGREP`](#lg_xxx_logrep) | Trace (log) records |
| [`LG_XXX_XX_PROCESSLOG`](#lg_xxx_xx_processlog) | Operation logs * |
| [`LG_XXX_XX_EXTRAINFO`](#lg_xxx_xx_extrainfo) | Additional information records * |
| [`LG_XXX_DEFNFLDSCARDV`](#lg_xxx_defnfldscardv) | User-defined (additional) field values of cards |
| [`LG_XXX_XX_DEFNFLDSTRANV`](#lg_xxx_xx_defnfldstranv) | User-defined (additional) field values of slips |
| [`L_DEFNFLDSD`](#l_defnfldsd) | Definitions of user-defined (additional) fields |
| [`L_MANDFLDS`](#l_mandflds) | Mandatory field definitions |
| [`LG_XXX_PRINTLIMITS`](#lg_xxx_printlimits) | Print limits * |
| [`LG_XXX_MSGTEMPLATE`](#lg_xxx_msgtemplate) | Message templates |
| [`LG_XXX_NMMSGTEMPLATE`](#lg_xxx_nmmsgtemplate) | Notification message templates * |
| [`LG_XXX_DISTLIST`](#lg_xxx_distlist) | Distribution (e-mail) lists * |
| [`LG_XXX_RECKEEPING`](#lg_xxx_reckeeping) | Record retention requirements (by company) * |
| [`LG_XXX_XX_RECKEEPING`](#lg_xxx_xx_reckeeping) | Record retention requirements (by period) * |
| [`LG_XXX_DIVAMAIN`](#lg_xxx_divamain) | DIVA transfer records (by company) * |
| [`LG_XXX_XX_DIVATRANS`](#lg_xxx_xx_divatrans) | DIVA transfer records (by period) * |
| [`L_LDOCFOLD`](#l_ldocfold) | Document folders * |
| [`L_LDOCITEM`](#l_ldocitem) | Documents in the folders * |

## LG_XXX_XX_FOLDER

Document catalogs linked to slips and records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `LINETYPE` | smallint |  | Line type |
| `FPATH` | varchar | 201 | File path |

## LG_XXX_XX_PERDOC

Period documents (e.g. material image)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Physical address |
| `INFOTYP` | smallint |  | Internal use |
| `INFOREF` | int |  | Internal use |
| `DOCTYP` | int |  | Internal use |
| `DOCNR` | int |  | Internal use |
| `LDATA` | image |  | Internal use |

## LG_XXX_FIRMDOC

Company documents

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Physical address |
| `INFOTYP` | smallint |  | Internal use |
| `INFOREF` | int |  | Internal use |
| `DOCTYP` | int |  | Internal use |
| `DOCNR` | int |  | Internal use |
| `LDATA` | image |  | Internal use |

## LG_FIRMDOC

Documents shared by all companies *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record reference |
| `INFOTYP` | smallint |  | Information type * |
| `INFOREF` | int |  | Information record reference * |
| `DOCTYP` | int |  | Kind of document * |
| `DOCNR` | int |  | Document no. * |
| `LDATA` | image |  | Binary data content * |

## LG_XXX_RELATEDDOCS

Documents linked to a letter of credit

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DOCCODE` | varchar |  | Document code |
| `DOCDEF` | varchar |  | Document description |
| `CRELETTERREF` | int |  | Letter of credit reference |
| `ORIGINALCNT` | smallint |  | Number of originals * |
| `COPYCNT` | smallint |  | Number of copies * |

## LG_XXX_XX_FICHEOBJECT

Objects linked to a slip *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHEREF` | int |  | Slip reference |
| `FICHETYPE` | smallint |  | Slip type |
| `OBJECTTYPE` | smallint |  | Object type |
| `LDATA` | image |  | Binary data content |

## LG_XXX_XX_DOCPRINT

Document print records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DOCTYPE` | smallint |  | Document type |
| `DOCREF` | int |  | Document reference |
| `STATUS` | smallint |  | Status |
| `TERMCODE` | varchar |  | Terminal code * |
| `DESIGNTITLE` | varchar |  | Design title * |
| `PRINTERCODE` | varchar |  | Printer code |
| `PRINTCNT` | smallint |  | Print count |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_XX_DOCSCHEMA

Document transfer schemas *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `HEADERREF` | int |  | Header reference |
| `DOCGROUP` | smallint |  | Document group * |
| `XMLOPTYPE` | smallint |  | XML operation type * |
| `DOCTYPE` | smallint |  | Document type |
| `DOCTRCODE` | smallint |  | Document transaction type |
| `DOCPLUGID` | smallint |  | Document attachment ID * |
| `STRGHDOC` | smallint |  | Straight transfer: document * |
| `STRGHTR` | smallint |  | Straight transfer: transaction * |
| `STRGHPLUGID` | smallint |  | Straight transfer: attachment ID * |
| `CROSSDOC` | smallint |  | Cross transfer: document * |
| `CROSSTR` | smallint |  | Cross transfer: transaction * |
| `CROSSPLUGID` | smallint |  | Cross transfer: attachment ID * |

## LG_XXX_XX_DOCSELLIST

Document selection lists *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DOCGROUP` | smallint |  | Document group * |
| `XMLOPTYPE` | smallint |  | XML operation type * |
| `DOCTYPE` | smallint |  | Document type |
| `TRCODE` | smallint |  | Transaction type |
| `SELDOC` | smallint |  | Selected document * |
| `SELTR` | smallint |  | Selected transaction * |
| `CROSS_` | smallint |  | Cross transfer * |

## LG_XXX_XX_LABELS

Record labels *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `LABELNAME` | varchar |  | Label name |
| `LABELDEF` | varchar |  | Label description |
| `LINENR` | smallint |  | Line number |
| `RECORDTYPE` | smallint |  | Record type |
| `RECORDREF` | int |  | Record reference |
| `USERTYPE` | smallint |  | User type * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_HISTORY

Record change history (shared)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TABLEID` | int |  | Table ID * |
| `DATAREF` | int |  | Reference of the record * |
| `MODIFIEDBY` | smallint |  | Modified by user * |
| `MODIFIEDDATE` | datetime |  | Modification date * |
| `MODIFIEDHOUR` | smallint |  | Modification hour * |
| `MODIFIEDMIN` | smallint |  | Modification minute * |
| `MODIFIEDSEC` | smallint |  | Modification second * |
| `USERNAME` | varchar |  | User name |
| `MODIFTXT` | varchar |  | Change content * |
| `DATAGUID` | varchar |  | GUID value of the record * |
| `STATUS` | smallint |  | Status |

## LG_XXX_HISTORY

Record change history (by company)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TABLEID` | int |  | Table ID * |
| `DATAREF` | int |  | Reference of the record * |
| `MODIFIEDBY` | smallint |  | Modified by user |
| `MODIFIEDDATE` | datetime |  | Modification date |
| `MODIFIEDHOUR` | smallint |  | Modification hour |
| `MODIFIEDMIN` | smallint |  | Modification minute |
| `MODIFIEDSEC` | smallint |  | Modification second |
| `USERNAME` | varchar |  | User name |
| `MODIFTXT` | varchar |  | Change content |
| `DATAGUID` | varchar |  | GUID value of the record * |
| `STATUS` | smallint |  | Status |

## LG_XXX_XX_HISTORY

Record change history (by period)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TABLEID` | int |  | Table ID * |
| `DATAREF` | int |  | Reference of the record * |
| `MODIFIEDBY` | smallint |  | Modified by user |
| `MODIFIEDDATE` | datetime |  | Modification date |
| `MODIFIEDHOUR` | smallint |  | Modification hour |
| `MODIFIEDMIN` | smallint |  | Modification minute |
| `MODIFIEDSEC` | smallint |  | Modification second |
| `USERNAME` | varchar |  | User name |
| `MODIFTXT` | varchar |  | Change content |
| `DATAGUID` | varchar |  | GUID value of the record * |
| `STATUS` | smallint |  | Status |

## LG_XXX_CHANGELOG

Record change logs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `RECORDREF` | int |  | Record reference |
| `USERNR` | smallint |  | User number |
| `OPERATION` | smallint |  | Operation * |
| `FORMID` | smallint |  | Form ID |
| `DESCRIPTION` | varchar |  | Description |
| `DATE_` | datetime |  | Date |
| `TIME_` | int |  | Time |
| `PERIOD` | smallint |  | Period |
| `MODULETYPE` | smallint |  | Module type |
| `LDATA` | image |  | Binary data content |

## LG_XXX_XX_DATAEXCHHISTORY

Data exchange history

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DOCTYPE` | smallint |  | Document type |
| `DOCREF` | int |  | Document reference |
| `LOGOID` | varchar |  | Logo ID |
| `SAVETYPE` | smallint |  | Save type |
| `OPTYPE` | smallint |  | 0: Insert 1: Update 2: Delete |
| `TRANSID` | varchar |  | Custom ID |
| `TRANSTYPE` | smallint |  | Transaction type |
| `CREATEDDATE` | datetime |  | Creation date |
| `CREATEDTIME` | int |  | Creation time |
| `DESCRIPTION` | varchar |  | Description |
| `AUTOPACKREF` | int |  | Automatic package reference * |
| `DOCMODDATE` | datetime |  | Document modification date |
| `DOCMODHOUR` | smallint |  | Document modification hour |
| `DOCMODMIN` | smallint |  | Document modification minute |
| `DOCMODSEC` | smallint |  | Document modification second |
| `RECVPACKID` | varchar |  | Received package ID * |
| `DOCDATE` | datetime |  | Document date |

## LG_XXX_LOGREP

Trace (log) records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `LOGTYPE` | smallint |  | Trace type |
| `LINENR` | int |  | Line number |
| `LINETYPE` | smallint |  | Log line type (0: Description; 1: Valid transaction; 2: Invalid transaction) |
| `LINEEXP` | varchar | 121 | Line description |
| `MSGNUM1` | int |  | Message number 1 |
| `MSGNUM2` | int |  | Message number 2 |
| `SESSIONCODE` | varchar | 61 | Session code |
| `LINEEXPLAIN2` | varchar | 201 | Line description 2 |

## LG_XXX_XX_PROCESSLOG

Operation logs *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CURRENTDATE` | datetime |  | Operation date * |
| `CURRENTTIME` | int |  | Operation time of day * |
| `DATATYPE` | smallint |  | Data type |
| `GENEXP` | smallint |  | General description * |
| `ACTION_` | smallint |  | Operation * |
| `MAINDOC` | smallint |  | Main document * |
| `MAINREF` | int |  | Main record reference * |
| `MESSSAGESTR` | varchar |  | Message text |
| `DETAILSTR` | varchar |  | Detail text |

## LG_XXX_XX_EXTRAINFO

Additional information records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `WSNR` | smallint |  | Workstation/computer number * |
| `TYP` | smallint |  | Type |
| `CODE` | varchar |  | Code |
| `DESCRIPTION` | varchar |  | Description |
| `USERNR` | smallint |  | User number |
| `USERNAME` | varchar |  | User name |
| `DATE_` | datetime |  | Date |
| `TIME_` | int |  | Time |
| `VAR_INT1 … VAR_INT10` | int |  | Integer variable * (10 fields) |
| `VAR_STR1 … VAR_STR10` | varchar |  | Text variable * (10 fields) |
| `DAT_STR1` | varchar |  | Date variable 1 * |
| `DAT_STR2` | varchar |  | Date variable 2 * |
| `DAT_STR3` | varchar |  | Date variable 3 * |
| `DAT_STR4` | varchar |  | Date variable 4 * |
| `LDATA` | image |  | Binary data content |

## LG_XXX_DEFNFLDSCARDV

User-defined (additional) field values of cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `MODULENR` | smallint |  | Module number (4: Invoice; 5: Customer/vendor account; 6: Material) |
| `LEVEL_` | smallint |  | Level (0: Main record; 1: Line) |
| `PARENTREF` | int |  | Module number reference |
| `OWNERREF` | int |  | Material transaction reference |
| `TEXTFLDS1` | varchar | 51 | User-defined field 1 (text) |
| `TEXTFLDS2` | varchar | 51 | User-defined field 2 (text) |
| `TEXTFLDS3` | varchar | 51 | User-defined field 3 (text) |
| `TEXTFLDS4` | varchar | 51 | User-defined field 4 (text) |
| `TEXTFLDS5` | varchar | 51 | User-defined field 5 (text) |
| `TEXTFLDS6` | varchar | 51 | User-defined field 6 (text) |
| `TEXTFLDS7` | varchar | 51 | User-defined field 7 (text) |
| `TEXTFLDS8` | varchar | 51 | User-defined field 8 (text) |
| `TEXTFLDS9` | varchar | 51 | User-defined field 9 (text) |
| `TEXTFLDS10` | varchar | 51 | User-defined field 10 (text) |
| `TEXTFLDS11` | varchar | 51 | User-defined field 11 (text) |
| `TEXTFLDS12` | varchar | 51 | User-defined field 12 (text) |
| `TEXTFLDS13` | varchar | 51 | User-defined field 13 (text) |
| `TEXTFLDS14` | varchar | 51 | User-defined field 14 (text) |
| `TEXTFLDS15` | varchar | 51 | User-defined field 15 (text) |
| `TEXTFLDS16` | varchar | 51 | User-defined field 16 (text) |
| `TEXTFLDS17` | varchar | 51 | User-defined field 17 (text) |
| `TEXTFLDS18` | varchar | 51 | User-defined field 18 (text) |
| `TEXTFLDS19` | varchar | 51 | User-defined field 19 (text) |
| `TEXTFLDS20` | varchar | 51 | User-defined field 20 (text) |
| `TEXTFLDS21` | varchar | 51 | User-defined field 21 (text) |
| `TEXTFLDS22` | varchar | 51 | User-defined field 22 (text) |
| `TEXTFLDS23` | varchar | 51 | User-defined field 23 (text) |
| `TEXTFLDS24` | varchar | 51 | User-defined field 24 (text) |
| `TEXTFLDS25` | varchar | 51 | User-defined field 25 (text) |
| `TEXTFLDS26` | varchar | 51 | User-defined field 26 (text) |
| `TEXTFLDS27` | varchar | 51 | User-defined field 27 (text) |
| `TEXTFLDS28` | varchar | 51 | User-defined field 28 (text) |
| `TEXTFLDS29` | varchar | 51 | User-defined field 29 (text) |
| `TEXTFLDS30` | varchar | 51 | User-defined field 30 (text) |
| `TEXTFLDS31` | varchar | 51 | User-defined field 31 (text) |
| `TEXTFLDS32` | varchar | 51 | User-defined field 32 (text) |
| `TEXTFLDS33 … TEXTFLDS43` | varchar | 51 | User-defined field (11 fields) |
| `TEXTFLDS44` | varchar | 51 | User-defined field 44 (text) |
| `TEXTFLDS45` | varchar | 51 | User-defined field 45 (text) |
| `TEXTFLDS46` | varchar | 51 | User-defined field 46 (text) |
| `TEXTFLDS47` | varchar | 51 | User-defined field 47 (text) |
| `TEXTFLDS48` | varchar | 51 | User-defined field 48 (text) |
| `TEXTFLDS49` | varchar | 51 | User-defined field 49 (text) |
| `TEXTFLDS50` | varchar | 51 | User-defined field 50 (text) |
| `NUMFLDS1 … NUMFLDS50` | float |  | User-defined field (numeric) (50 fields) |

System fields: `RECSTATUS, SITEID, ORGLOGICREF`

## LG_XXX_XX_DEFNFLDSTRANV

User-defined (additional) field values of slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `MODULENR` | smallint |  | Module number (4: Invoice; 5: Customer/vendor account; 6: Material) |
| `LEVEL_` | smallint |  | Level |
| `PARENTREF` | int |  | Module number reference |
| `OWNERREF` | int |  | Material transaction reference |
| `TEXTFLDS1 … TEXTFLDS50` | varchar | 51 | User-defined field (text) (50 fields) |
| `NUMFLDS1 … NUMFLDS50` | float |  | User-defined field (numeric) (50 fields) |

System fields: `RECSTATUS, SITEID, ORGLOGICREF`

## L_DEFNFLDSD

Definitions of user-defined (additional) fields

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `MODULENR` | smallint |  | Module number |
| `LEVEL_` | smallint |  | Level |
| `NR` | smallint |  | Number |
| `TYP` | smallint |  | Type |
| `CAPTION` | varchar |  | Heading |
| `FIRMSTRG1 … FIRMSTRG5` | varchar |  | Company list * (5 fields) |
| `FIRMSTRCAP` | varchar |  | Company list title * |
| `LINEINFO` | varchar |  | Line information * |

## L_MANDFLDS

Mandatory field definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `MODULENR` | smallint |  | Module number |
| `LEVEL_` | smallint |  | Level |
| `NR` | smallint |  | Number |
| `CAPTION` | varchar |  | Heading |
| `MANDATORY` | smallint |  | Mandatory * |
| `DOCTYPE1 … DOCTYPE25` | smallint |  | Document type (25 fields) |
| `TRNTYPE1 … TRNTYPE25` | smallint |  | Transaction type * (25 fields) |
| `FIRMNR` | smallint |  | Company number |
| `FRMSTRG1 … FRMSTRG5` | varchar |  | Company list * (5 fields) |
| `FRMSTRCAP` | varchar |  | Company list title * |
| `LINEINFO` | varchar |  | Line information * |
| `MANDMINLEN` | smallint |  | Minimum length * |
| `MANDMAXLEN` | smallint |  | Maximum length * |
| `MANDVALUETYPE` | smallint |  | Value type * |
| `EINVOICETYPE1 … EINVOICETYPE10` | smallint |  | e-invoice (e-Fatura) type (10 fields) |
| `EDESPATCHTYPE1 … EDESPATCHTYPE10` | smallint |  | e-delivery note ("e-İrsaliye") type (10 fields) |
| `ITEMTYPE1 … ITEMTYPE25` | smallint |  | Material type * (25 fields) |

## LG_XXX_PRINTLIMITS

Print limits *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FORMID` | int |  | Form ID |
| `PRNLIMIT` | smallint |  | Print limit |
| `TYP` | smallint |  | Type |

## LG_XXX_MSGTEMPLATE

Message templates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `MSGTYPE` | smallint |  | Message type |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `MSGTEXT` | varchar |  | Message text |

## LG_XXX_NMMSGTEMPLATE

Notification message templates *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `DEFINITION_` | varchar |  | Description |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `MODULE_` | smallint |  | Module |
| `PROCTYPE` | smallint |  | Transaction type |
| `SUBJECT` | varchar |  | Subject |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `LDATA` | image |  | Binary data content |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_DISTLIST

Distribution (e-mail) lists *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TSUSERNR` | smallint |  | User number * |
| `TSNAME` | varchar |  | First name * |
| `TSLOGOADR` | varchar |  | Logo address * |
| `TSMAILADR` | varchar |  | E-mail address * |

## LG_XXX_RECKEEPING

Record retention requirements (by company) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `PURCHCREXML` | smallint |  | Purchase record: create XML * |
| `PURCHCREEXCEL` | smallint |  | Purchase record: create Excel * |
| `PURCHCREXPRL` | smallint |  | Purchase record: create XPRL * |
| `SALESCREXML` | smallint |  | Sales record: create XML * |
| `SALESCREEXCEL` | smallint |  | Sales record: create Excel * |
| `SALESCREXPRL` | smallint |  | Sales record: create XPRL * |
| `IMPORTCREXML` | smallint |  | Import record: create XML * |
| `IMPORTCREEXCEL` | smallint |  | Import record: create Excel * |
| `IMPORTCREXPRL` | smallint |  | Import record: create XPRL * |
| `EXPORTCREXML` | smallint |  | Export record: create XML * |
| `EXPORTCREEXCEL` | smallint |  | Export record: create Excel * |
| `EXPORTCREXPRL` | smallint |  | Export record: create XPRL * |
| `PRODUCECREXML` | smallint |  | Production record: create XML * |
| `PRODUCECREEXCEL` | smallint |  | Production record: create Excel * |
| `PRODUCECREXPRL` | smallint |  | Production record: create XPRL * |
| `STOCKCREXML` | smallint |  | Stock record: create XML * |
| `STOCKCREEXCEL` | smallint |  | Stock record: create Excel * |
| `STOCKCREXPRL` | smallint |  | Stock record: create XPRL * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_XX_RECKEEPING

Record retention requirements (by period) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `PURCHCREXML` | smallint |  | Purchase record: create XML * |
| `PURCHCREEXCEL` | smallint |  | Purchase record: create Excel * |
| `PURCHCREXPRL` | smallint |  | Purchase record: create XPRL * |
| `SALESCREXML` | smallint |  | Sales record: create XML * |
| `SALESCREEXCEL` | smallint |  | Sales record: create Excel * |
| `SALESCREXPRL` | smallint |  | Sales record: create XPRL * |
| `IMPORTCREXML` | smallint |  | Import record: create XML * |
| `IMPORTCREEXCEL` | smallint |  | Import record: create Excel * |
| `IMPORTCREXPRL` | smallint |  | Import record: create XPRL * |
| `EXPORTCREXML` | smallint |  | Export record: create XML * |
| `EXPORTCREEXCEL` | smallint |  | Export record: create Excel * |
| `EXPORTCREXPRL` | smallint |  | Export record: create XPRL * |
| `PRODUCECREXML` | smallint |  | Production record: create XML * |
| `PRODUCECREEXCEL` | smallint |  | Production record: create Excel * |
| `PRODUCECREXPRL` | smallint |  | Production record: create XPRL * |
| `STOCKCREXML` | smallint |  | Stock record: create XML * |
| `STOCKCREEXCEL` | smallint |  | Stock record: create Excel * |
| `STOCKCREXPRL` | smallint |  | Stock record: create XPRL * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_DIVAMAIN

DIVA transfer records (by company) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ENTITYTPYE` | smallint |  | Record type * |
| `EXPORTDATETIME` | varchar |  | Export time * |
| `IMPORTDATETIME` | varchar |  | Import time * |

## LG_XXX_XX_DIVATRANS

DIVA transfer records (by period) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ENTITYTPYE` | smallint |  | Record type * |
| `EXPORTDATETIME` | varchar |  | Export time * |
| `IMPORTDATETIME` | varchar |  | Import time * |

## L_LDOCFOLD

Document folders *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record ID (primary key) |
| `FOLDERNAME` | varchar | 101 | Folder name |

## L_LDOCITEM

Documents in the folders *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record ID (primary key) |
| `FOLDERID` | int |  | Folder ID |
| `DOCUMENTNAME` | varchar | 101 | Document name |
| `DOCUMENTDESC` | varchar | 101 | Document description |
| `DOCUMENTTYPE` | varchar | 21 | Document type |
| `LDATA` | image |  | Binary data content |
