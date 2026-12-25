# CRM

[← Home](../README.md) · [Türkçe](../../moduller/27-crm.md) · 22 tables

| Table | Description |
|---|---|
| [`LG_CSTVND`](#lg_cstvnd) | Customer/vendor (CRM) cards |
| [`LG_CONTACTS`](#lg_contacts) | Contact persons |
| [`LG_CONTSPECDAYS`](#lg_contspecdays) | Special days of contact persons |
| [`LG_CNTSLSMASG`](#lg_cntslsmasg) | Links between contact persons and salespeople |
| [`LG_CVARPASG`](#lg_cvarpasg) | Links between CRM cards and customer/vendor accounts |
| [`LG_CVINDASG`](#lg_cvindasg) | Links between CRM cards and sectors |
| [`LG_INDUSTRY`](#lg_industry) | Sectors |
| [`LG_SLSOPPOR`](#lg_slsoppor) | Sales opportunities |
| [`LG_SLSOHISTORY`](#lg_slsohistory) | Sales opportunity history |
| [`LG_SLSACTIV`](#lg_slsactiv) | Sales activities |
| [`LG_ACTPEPL`](#lg_actpepl) | People attending the activity |
| [`LG_SLSFILES`](#lg_slsfiles) | Activity files |
| [`LG_SLSDOC`](#lg_slsdoc) | Sales documents * |
| [`LG_SATI`](#lg_sati) | Sales activity tree |
| [`LG_SATIFILTER`](#lg_satifilter) | Sales activity tree filters |
| [`LG_XXX_SECTORMAIN`](#lg_xxx_sectormain) | Main sectors |
| [`LG_XXX_SECTORSUB`](#lg_xxx_sectorsub) | Subsectors |
| [`LG_XXX_MBSCRMRELF`](#lg_xxx_mbscrmrelf) | CRM matching records (by company) |
| [`LG_XXX_XX_MBSCRMRELP`](#lg_xxx_xx_mbscrmrelp) | CRM matching records (by period) |
| [`LG_OFFER`](#lg_offer) | Offers † |
| [`LG_OFFALTER`](#lg_offalter) | Offer alternatives (with amounts and terms) † |
| [`LG_OFFTRNS`](#lg_offtrns) | Offer lines † |

## LG_CSTVND

Customer/vendor (CRM) cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACTIVE` | smallint |  | Usage status |
| `CARDTYPE` | smallint |  | Card type (1: Customer; 2: Vendor) |
| `CODE` | varchar | 17 | Code |
| `TITLE` | varchar | 51 | Company title |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `ADDR1` | varchar | 51 | Address line 1 |
| `ADDR2` | varchar | 51 | Address line 2 |
| `CITY` | varchar | 21 | City |
| `COUNTRY` | varchar | 21 | Country |
| `ORIGIN` | varchar | 21 | Country of origin |
| `POSTCODE` | varchar | 11 | Postal code |
| `TELNR1` | varchar | 16 | Phone number 1 |
| `TELNR2` | varchar | 16 | Phone number 2 |
| `FAXNR` | varchar | 16 | Fax number |
| `CLANGUAGE` | smallint |  | Language |
| `CCURRENCY` | smallint |  | Foreign currency |
| `WEBURL` | varchar | 41 | Website address |
| `CUSTCAT` | int |  | Type (category) |
| `GROUPORG` | smallint |  | Company group |
| `PARENTORG` | int |  | Parent company |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `PRIMARYCONTREF` | int |  | Contact persons reference |
| `COUNTRYCODE` | varchar | 13 | Country code |
| `CITYCODE` | varchar | 13 | City code |
| `TOWNCODE` | varchar | 13 | District code |
| `TOWN` | varchar | 51 | District name |
| `DISTRICTCODE` | varchar | 13 | Neighborhood code |
| `DISTRICT` | varchar | 51 | Neighborhood name |
| `RIVALFIRM` | varchar | 25 | Competitor |
| `TELCODES1` | varchar |  | Phone area code 1 * |
| `TELCODES2` | varchar |  | Phone area code 2 * |
| `FAXCODE` | varchar |  | Fax area code * |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS`

## LG_CONTACTS

Contact persons

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `NAME` | varchar | 21 | Name |
| `MIDINIT` | varchar | 11 | Middle name * |
| `FAMNAME` | varchar | 21 | Last name |
| `TITLE` | varchar | 21 | Company title |
| `CSTVNDREF` | int |  | Customer / vendor reference |
| `JOBTITLE` | varchar | 51 | Job description (title) |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `WORKPHONE` | varchar | 16 | Work phone |
| `HOMEPHONE` | varchar | 16 | Home phone |
| `MOBPHONE` | varchar | 16 | Mobile phone |
| `ASSTPHONE` | varchar | 16 | Assistant's phone * |
| `OFFICEFAX` | varchar | 16 | Office fax no. |
| `EMAILADDR` | varchar | 51 | E-mail address |
| `ADDR1` | varchar | 51 | Address line 1 |
| `ADDR2` | varchar | 51 | Address line 2 |
| `CITY` | varchar | 21 | City |
| `COUNTRY` | varchar | 21 | Country |
| `POSTCODE` | varchar | 11 | Postal code |
| `CONTCAT` | int |  | Category |
| `TEXTINC` | smallint |  | Contains a detailed description (1: Yes, 0: No) |
| `COUNTRYCODE` | varchar | 13 | Country code |
| `CITYCODE` | varchar | 13 | City code |
| `TOWNCODE` | varchar | 13 | District code |
| `TOWN` | varchar | 51 | District name |
| `DISTRICTCODE` | varchar | 13 | Neighborhood code |
| `DISTRICT` | varchar | 51 | Neighborhood name |
| `WORKPHCOD` | varchar |  | Work phone area code * |
| `HOMEPHCOD` | varchar |  | Home phone area code * |
| `MOBPHCOD` | varchar |  | Mobile phone area code * |
| `ASSTPHCOD` | varchar |  | Assistant's phone area code * |
| `OFFFAXCOD` | varchar |  | Work fax area code * |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |

## LG_CONTSPECDAYS

Special days of contact persons

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CONTREF` | int |  | Customer / vendor links |
| `SPECDATE` | datetime |  | Special day date |
| `SPEDAYCAT` | int |  | Special day category |
| `PERSNOTE` | varchar | 201 | Special note |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_CNTSLSMASG

Links between contact persons and salespeople

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SLSMREF` | int |  | Salesperson reference |
| `CONTREF` | int |  | Contact person reference |
| `ENTRYID` | varchar | 51 | Microsoft Outlook account reference |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SLSMREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `CONTREF` | [`LG_CONTACTS`](#lg_contacts) |  |

## LG_CVARPASG

Links between CRM cards and customer/vendor accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CSTVNDREF` | int |  | Customer / vendor reference |
| `ARPREF` | int |  | Customer/vendor account reference |
| `FIRMNO` | smallint |  | Company number |
| `DEFAULTFLG` | smallint |  | Customer/vendor account default |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |
| `ARPREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LG_CVINDASG

Links between CRM cards and sectors

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CSTVNDREF` | int |  | Customer / vendor reference |
| `INDREF` | int |  | Sector reference |
| `PRIMARYFLG` | smallint |  | Main sector flag |
| `ANNVOLUME` | float |  | Annual volume |
| `VOLCURR` | smallint |  | Volume currency * |
| `ANNVOLUMERC` | float |  | Annual volume (reporting currency) |
| `EMPLOYEECNT` | float |  | Number of employees |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INDREF` | [`LG_INDUSTRY`](#lg_industry) |  |
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |

## LG_INDUSTRY

Sectors

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 17 | Sector code |
| `DESCRIPTION` | varchar | 51 | Sector description |
| `INDCAT` | int |  | Sector category |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS`

## LG_SLSOPPOR

Sales opportunities

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `OPPNO` | varchar | 17 | Number |
| `DESCRIPTION` | varchar | 121 | Description |
| `DATE_` | datetime |  | Date |
| `EXPECDATE` | datetime |  | Estimated realization date |
| `CLOSEDATE` | datetime |  | Estimated closing date |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `SALESMANREF` | int |  | Salesperson reference |
| `CSTVNDREF` | int |  | Customer / vendor reference |
| `CONTACTREF` | int |  | Contact person reference |
| `EXPECREV` | float |  | Estimated gain |
| `REVCURR` | smallint |  | Currency type |
| `REVRATE` | float |  | Currency exchange rate |
| `REVCAMOUNT` | float |  | Income in foreign currency |
| `SUCCPROB` | float |  | Success rate |
| `STAGE` | smallint |  | Status |
| `COMMENTS` | varchar | 121 | Description (successful / failed) |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTREV` | float |  | Expected income (RC) * |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |
| `CONTACTREF` | [`LG_CONTACTS`](#lg_contacts) |  |

## LG_SLSOHISTORY

Sales opportunity history

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `SLSOPPREF` | int |  | Sales opportunities reference |
| `SALESMANREF` | int |  | Salesperson reference |
| `RECDATE` | datetime |  | Record date |
| `RECTIME` | int |  | Record time |
| `STATUS` | smallint |  | Status |
| `EXPLANATION` | varchar | 51 | Description |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |

## LG_SLSACTIV

Sales activities

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATE_` | datetime |  | Date |
| `TIME_` | int |  | Time |
| `ACTTYPE` | smallint |  | Activity type |
| `OPPORREF` | int |  | Sales opportunities reference |
| `SALESMANREF` | int |  | Salesperson reference |
| `CSTVNDREF` | int |  | Customer / vendor reference |
| `ACTORDER` | int |  | Activity order |
| `DESCRIPTION` | varchar | 121 | Description |
| `PRIORITY` | smallint |  | Priority |
| `APPROVAL` | smallint |  | Status |
| `DUEDATE` | datetime |  | Deadline |
| `DUETIME` | int |  | Deadline |
| `SENDVIA` | smallint |  | Arrangement type |
| `SENDREF` | int |  | Buyer reference |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `LASTREVISION` | smallint |  | Last revision |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `DESCRIPTION2` | varchar |  | Description 2 * |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OPPORREF` | [`LG_SLSOPPOR`](#lg_slsoppor) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |
| `SENDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

## LG_ACTPEPL

People attending the activity

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `NAME` | varchar | 21 | Name |
| `MIDINIT` | varchar | 11 | Middle name * |
| `FAMNAME` | varchar | 21 | Last name |
| `ACTREF` | int |  | Activity reference |
| `EMAILADDR` | varchar | 51 | E-mail address |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACTREF` | [`LG_SLSACTIV`](#lg_slsactiv) |  |

## LG_SLSFILES

Activity files

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PATH` | varchar | 101 | File path |
| `FILENAME_` | varchar | 101 | File name |
| `FILETYPE` | int |  | File type |
| `INDISK` | smallint |  | To be saved to disk |
| `ACTREF` | int |  | Activity reference |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACTREF` | [`LG_SLSACTIV`](#lg_slsactiv) |  |

## LG_SLSDOC

Sales documents *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LREF` | int |  | Record reference |
| `INFOTYP` | smallint |  | Information type * |
| `INFOREF` | int |  | Information record reference * |
| `DOCTYP` | int |  | Kind of document * |
| `DOCNR` | int |  | Document no. * |
| `LDATA` | image |  | Binary data content * |

## LG_SATI

Sales activity tree

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `USERID` | int |  | User number |
| `CUSTOM` | smallint |  | General / personal |
| `ITEMTYP` | smallint |  | Material type |
| `ITEMEXP` | varchar | 25 | Material description |
| `PARENTREF` | int |  | Sales activity tree material reference |
| `HASCHILD` | smallint |  | Child material |
| `FILTERREF` | int |  | Sales activity tree material filter reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USERID` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `PARENTREF` | [`LG_SATI`](#lg_sati) |  |
| `FILTERREF` | [`LG_SATIFILTER`](#lg_satifilter) |  |

## LG_SATIFILTER

Sales activity tree filters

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

## LG_XXX_SECTORMAIN

Main sectors

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `EXPLANATION` | varchar |  | Description |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `TEXTINC` | smallint |  | Has a detailed description |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_SECTORSUB

Subsectors

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `MAINSECTORREF` | int |  | Main sector reference * |
| `CODE` | varchar |  | Code |
| `EXPLANATION` | varchar |  | Description |

## LG_XXX_MBSCRMRELF

CRM matching records (by company)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `RECTYPE` | smallint |  | Record type |
| `LOGOREF` | int |  | Record reference (LOGO) |
| `LOGOCREATEDDATE` | datetime |  | Creation date (LOGO) |
| `LOGOCREATEDHOUR` | smallint |  | Creation hour (LOGO) |
| `LOGOCREATEDMIN` | smallint |  | Creation minute (LOGO) |
| `LOGOCREATEDSEC` | smallint |  | Creation second (LOGO) |
| `LOGOMODIFIEDDATE` | datetime |  | Modification date (LOGO) |
| `LOGOMODIFIEDHOUR` | smallint |  | Modification hour (LOGO) |
| `LOGOMODIFIEDMIN` | smallint |  | Modification minute (LOGO) |
| `LOGOMODIFIEDSEC` | smallint |  | Modification second (LOGO) |
| `CRMGUID` | varchar | 41 | Record reference (CRM) |
| `CRMCREATEDDATE` | datetime |  | Creation date (CRM) |
| `CRMCREATEDHOUR` | smallint |  | Creation hour (CRM) |
| `CRMCREATEDMIN` | smallint |  | Creation minute (CRM) |
| `CRMCREATEDSEC` | smallint |  | Creation second (CRM) |
| `CRMMODIFIEDDATE` | datetime |  | Modification date (CRM) |
| `CRMMODIFIEDHOUR` | smallint |  | Modification hour (CRM) |
| `CRMMODIFIEDMIN` | smallint |  | Modification minute (CRM) |
| `CRMMODIFIEDSEC` | smallint |  | Modification second (CRM) |

## LG_XXX_XX_MBSCRMRELP

CRM matching records (by period)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `RECTYPE` | smallint |  | Record type |
| `LOGOREF` | int |  | Record reference (LOGO) |
| `LOGOCREATEDDATE` | datetime |  | Creation date (LOGO) |
| `LOGOCREATEDHOUR` | smallint |  | Creation hour (LOGO) |
| `LOGOCREATEDMIN` | smallint |  | Creation minute (LOGO) |
| `LOGOCREATEDSEC` | smallint |  | Creation second (LOGO) |
| `LOGOMODIFIEDDATE` | datetime |  | Modification date (LOGO) |
| `LOGOMODIFIEDHOUR` | smallint |  | Modification hour (LOGO) |
| `LOGOMODIFIEDMIN` | smallint |  | Modification minute (LOGO) |
| `LOGOMODIFIEDSEC` | smallint |  | Modification second (LOGO) |
| `CRMGUID` | varchar | 41 | Record reference (CRM) |
| `CRMCREATEDDATE` | datetime |  | Creation date (CRM) |
| `CRMCREATEDHOUR` | smallint |  | Creation hour (CRM) |
| `CRMCREATEDMIN` | smallint |  | Creation minute (CRM) |
| `CRMCREATEDSEC` | smallint |  | Creation second (CRM) |
| `CRMMODIFIEDDATE` | datetime |  | Modification date (CRM) |
| `CRMMODIFIEDHOUR` | smallint |  | Modification hour (CRM) |
| `CRMMODIFIEDMIN` | smallint |  | Modification minute (CRM) |
| `CRMMODIFIEDSEC` | smallint |  | Modification second (CRM) |

## LG_OFFER

Offers †

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TYP` | smallint |  | Offer type (1: Sales, 2: Purchase) |
| `TRCODE` | smallint |  | Offer type (1: Sales, 2: Purchase) |
| `VALIDITY` | int |  | Validity |
| `REVISNR` | varchar | 11 | Revision number |
| `REVISREF` | int |  | Revision reference |
| `CUSTVNDREF` | int |  | Customer or vendor reference |
| `CUSTREFNO` | varchar | 11 | Customer's reference number |
| `ACTIVITYREF` | int |  | Sales activity reference |
| `SALESMANREF` | int |  | Salesperson reference |
| `SHPTYPCOD` | varchar | 13 | Delivery method |
| `SHPAGNCOD` | varchar | 13 | Carrier code |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `APPROVAL` | smallint |  | Offer status |
| `VALIDALTNR` | smallint |  | Number of the valid alternative |
| `OPPORREF` | int |  | Sales opportunity reference |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |
| `ACTIVITYREF` | [`LG_SLSACTIV`](#lg_slsactiv) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `OPPORREF` | [`LG_SLSOPPOR`](#lg_slsoppor) |  |

## LG_OFFALTER

Offer alternatives (with amounts and terms) †

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TRCODE` | smallint |  | Not in use |
| `FICHENO` | varchar | 9 | Offer number |
| `DATE_` | datetime |  | Date |
| `TIME_` | int |  | Time |
| `DOCODE` | varchar | 9 | Document number |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `CLIENTREF` | int |  | Not in use |
| `RECVREF` | int |  | Not in use |
| `ACCOUNTREF` | int |  | Not in use |
| `CENTERREF` | int |  | Not in use |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `SOURCECOSTGRP` | smallint |  | Source warehouse cost group |
| `UPDCURR` | smallint |  | Pricing currency is updated when transferred to a delivery note or invoice |
| `ADDDISCOUNTS` | float |  | Additional discounts |
| `TOTALDISCOUNTS` | float |  | Total discounts |
| `TOTALDISCOUNTED` | float |  | Line total of discounts |
| `ADDEXPENSES` | float |  | Additional expenses |
| `TOTALEXPENSES` | float |  | Total expenses |
| `TOTALPROMOTIONS` | float |  | Total promotions |
| `TOTALVAT` | float |  | Total VAT |
| `GROSSTOTAL` | float |  | Total |
| `NETTOTAL` | float |  | Net total |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTNET` | float |  | RC amount |
| `GENEXP1` | varchar | 51 | General description 1 |
| `GENEXP2` | varchar | 51 | General description 2 |
| `GENEXP3` | varchar | 51 | General description 3 |
| `GENEXP4` | varchar | 51 | General description 4 |
| `EXTENREF` | int |  | Not in use |
| `PAYDEFREF` | int |  | Payment plan reference |
| `PRINTCNT` | smallint |  | Number of times printed |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `STATUS` | smallint |  | Offer status |
| `SALESMANREF` | int |  | Salesperson reference |
| `SHPTYPCOD` | varchar | 13 | Delivery method |
| `SHPAGNCOD` | varchar | 13 | Carrier code |
| `GENEXCTYP` | smallint |  | Currency type (general) |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `FACTORYNR` | smallint |  | Factory number |
| `WFSTATUS` | int |  | Not in use |
| `SHIPINFOREF` | int |  | Delivery information reference |
| `CUSTORDNO` | varchar | 25 | Customer order slip number |
| `SENDCNT` | smallint |  | Number sent |
| `DLVCLIENT` | smallint |  | Delivery address customer type |
| `DOCTRACKINGNR` | varchar | 21 | Document tracking number |
| `CANCELLED` | smallint |  | Canceled |
| `ORGLOGOID` | varchar | 25 | Source data center record |
| `OFFERREF` | int |  | Linked offer |
| `OFFALTREF` | int |  | Linked offer alternative reference * |
| `TYP` | smallint |  | Offer type (1: Sales, 2: Purchase) * |
| `ALTNR` | smallint |  | Alternative number |
| `ADVANCEPAYM` | float |  | Advance payment |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `TRNET` | float |  | Transaction currency amount |
| `PAYMENTTYPE` | smallint |  | Payment type |
| `ONLYONEPAYLINE` | smallint |  | Single-line payment plan |
| `OPSTAT` | smallint |  | Transaction status |
| `WITHPAYTRANS` | smallint |  | With / without payment? |
| `PROJECTREF` | int |  | Project reference |
| `WFLOWCRDREF` | int |  | Workflow card reference |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OFFERREF` | [`LG_OFFER`](#lg_offer) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) | * |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |

## LG_OFFTRNS

Offer lines †

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STOCKREF` | int |  | Card on the line; its type is set by LINETYPE |
| `ORDFICHEREF` | int |  | Offer alternative reference * |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `LINETYPE` | smallint |  | Line type (0: Item, 1: Promotion, 2: Discount, 3: Surcharge, 4: Service, 5: Deposit, 6: Mixed case, 7: Mixed case detail, 8: Fixed asset) |
| `PREVLINEREF` | int |  | Parent material class line reference |
| `PREVLINENO` | smallint |  | Parent material class line number |
| `DETLINE` | smallint |  | Detail line |
| `LINENO_` | smallint |  | Line number |
| `TRCODE` | smallint |  | Offer type (1: Sales, 2: Purchase) |
| `DATE_` | datetime |  | Date |
| `TIME_` | int |  | Time |
| `GLOBTRANS` | smallint |  | Scope of the discount, surcharge or promotion (0: Line, 1: General) |
| `CALCTYPE` | smallint |  | Amount calculation |
| `CENTERREF` | int |  | Not in use |
| `ACCOUNTREF` | int |  | Not in use |
| `VATACCREF` | int |  | Not in use |
| `VATCENTERREF` | int |  | Not in use |
| `PRACCREF` | int |  | Not in use |
| `PRCENTERREF` | int |  | Not in use |
| `PRVATACCREF` | int |  | Not in use |
| `PRVATCENREF` | int |  | Not in use |
| `PROMREF` | int |  | Promotion card reference |
| `SPECODE` | varchar | 17 | Special code |
| `DELVRYCODE` | varchar | 5 | Delivery code |
| `AMOUNT` | float |  | Amount |
| `PRICE` | float |  | Price |
| `TOTAL` | float |  | Total |
| `SHIPPEDAMOUNT` | float |  | Shipped quantity |
| `DISCPER` | float |  | Discount percentage |
| `DISTCOST` | float |  | Cost distributed to the line |
| `DISTDISC` | float |  | Discount distributed to the line |
| `DISTEXP` | float |  | Expense distributed to the line |
| `DISTPROM` | float |  | Promotion distributed to the line |
| `VAT` | float |  | KDV |
| `VATAMNT` | float |  | Net VAT amount |
| `VATMATRAH` | float |  | VAT base |
| `LINEEXP` | varchar | 31 | Line description |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `UINFO1` | float |  | Conversion factor |
| `UINFO2` | float |  | Conversion factor |
| `UINFO3` | float |  | Dimension coefficient 3 |
| `UINFO4` | float |  | Dimension coefficient 4 |
| `UINFO5` | float |  | Dimension coefficient 5 |
| `UINFO6` | float |  | Dimension coefficient 6 |
| `UINFO7` | float |  | Dimension coefficient 7 |
| `UINFO8` | float |  | Dimension coefficient 8 |
| `VATINC` | smallint |  | VAT included / excluded |
| `CLOSED` | smallint |  | Offer is closed |
| `DORESERVE` | smallint |  | Material will be reserved |
| `INUSE` | smallint |  | In use |
| `DUEDATE` | datetime |  | Delivery date |
| `PRCURR` | smallint |  | Pricing currency type |
| `PRPRICE` | float |  | Price (pricing currency) |
| `REPORTRATE` | float |  | Reporting currency rate * |
| `BILLEDITEM` | int |  | Not in use |
| `PAYDEFREF` | int |  | Payment plan reference |
| `EXTENREF` | int |  | Not in use |
| `CPSTFLAG` | smallint |  | Mixed package line |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `SOURCECOSTGRP` | smallint |  | Source warehouse cost group |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `LINENET` | float |  | Net line total |
| `SALESMANREF` | int |  | Salesperson reference |
| `STATUS` | smallint |  | Not in use |
| `DREF` | int |  | Distribution template reference |
| `TRGFLAG` | smallint |  | Not in use |
| `FACTORYNR` | smallint |  | Not in use |
| `WFSTATUS` | int |  | Not in use |
| `NETDISCFLAG` | smallint |  | Net discount line and amount flag |
| `NETDISCPERC` | float |  | Net discount rate (%) |
| `NETDISCAMNT` | float |  | Net discount amount |
| `CONDITIONREF` | int |  | Not in use |
| `DISTRESERVED` | float |  | Not in use |
| `ONVEHICLE` | float |  | Not in use |
| `CAMPAIGNREFS1` | int |  | Campaign card reference 1 |
| `CAMPAIGNREFS2` | int |  | Campaign card reference 2 |
| `CAMPAIGNREFS3` | int |  | Campaign card reference 3 |
| `CAMPAIGNREFS4` | int |  | Campaign card reference 4 |
| `CAMPAIGNREFS5` | int |  | Campaign card reference 5 |
| `POINTCAMPREF` | int |  | Campaign points reference |
| `CAMPPOINT` | float |  | Campaign points |
| `PROMCLASITEMREF` | int |  | Promotion class reference (from the campaign) |
| `REASONFORNOTSHP` | smallint |  | Reason it cannot be shipped |
| `CMPGLINEREF` | int |  | Campaign line reference |
| `PRRATE` | float |  | Pricing currency exchange rate |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 |
| `CANCELLED` | smallint |  | Canceled |
| `DEMPEGGEDAMNT` | float |  | Quantity used in demand fulfillment |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `OFFERREF` | int |  | Linked offer |
| `ORDERPARAM` | smallint |  | Not in use |
| `ITEMASGREF` | int |  | Not in use |
| `EXIMAMOUNT` | float |  | Not in use |
| `OFFTRANSREF` | int |  | Not in use |
| `ORDEREDAMOUNT` | float |  | Quantity turned into orders |
| `ORGLOGOID` | varchar | 25 | Source data center record |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `WITHPAYTRANS` | smallint |  | With / without payment? |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OFFERREF` | [`LG_OFFER`](#lg_offer) |  |
| `CLIENTREF` | [`LG_OFFALTER`](#lg_offalter) |  |
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | LINETYPE = 0, 5, 6, 7 |
| `STOCKREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) | LINETYPE = 1 |
| `STOCKREF` | [`LG_XXX_DECARDS`](06-satis-ve-fiyat.md#lg_xxx_decards) | LINETYPE = 2, 3 |
| `STOCKREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) | LINETYPE = 4 |
| `STOCKREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | LINETYPE = 8 |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
