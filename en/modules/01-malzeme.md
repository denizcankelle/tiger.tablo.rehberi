# Material Management

[← Home](../README.md) · [Türkçe](../../moduller/01-malzeme.md) · 42 tables

| Table | Description |
|---|---|
| [`LG_XXX_ITEMS`](#lg_xxx_items) | Material (stock item) cards |
| [`LG_XXX_XX_STFICHE`](#lg_xxx_xx_stfiche) | Headers of material slips and delivery notes |
| [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) | Material transactions; lines of invoices, delivery notes and material slips |
| [`LG_XXX_XX_STINVTOT`](#lg_xxx_xx_stinvtot) | Daily warehouse totals of materials |
| [`LG_XXX_XX_STINVENS`](#lg_xxx_xx_stinvens) | Monthly purchase/sales totals of materials |
| [`LG_XXX_XX_GNTOTST`](#lg_xxx_xx_gntotst) | General totals of materials by warehouse |
| [`LG_XXX_XX_SERILOTN`](#lg_xxx_xx_serilotn) | Serial and lot number definitions |
| [`LG_XXX_XX_SLTRANS`](#lg_xxx_xx_sltrans) | Serial/lot and storage location transactions |
| [`LG_XXX_INVDEF`](#lg_xxx_invdef) | Warehouse-level parameters of the material (minimum, maximum, safety stock) |
| [`LG_XXX_LOCATION`](#lg_xxx_location) | Storage location definitions within a warehouse |
| [`LG_XXX_LOCATIONSFOR`](#lg_xxx_locationsfor) | Storage location/warehouse definitions linked to records * |
| [`LG_XXX_ITEMSUBS`](#lg_xxx_itemsubs) | Alternative (substitute) materials |
| [`LG_XXX_ITMCLSAS`](#lg_xxx_itmclsas) | Links between materials and material classes |
| [`LG_XXX_STCOMPLN`](#lg_xxx_stcompln) | Mixed package lines |
| [`LG_XXX_CHARCODE`](#lg_xxx_charcode) | Material characteristic codes |
| [`LG_XXX_CHARVAL`](#lg_xxx_charval) | Values that material characteristics can take |
| [`LG_XXX_CHARASGN`](#lg_xxx_charasgn) | Characteristics assigned to the material |
| [`LG_XXX_SELCHVAL`](#lg_xxx_selchval) | Characteristic values assigned to the material |
| [`LG_XXX_CHARSET`](#lg_xxx_charset) | Characteristic sets |
| [`LG_XXX_CHARSETASGN`](#lg_xxx_charsetasgn) | Characteristics in a characteristic set |
| [`LG_XXX_ITEMCATEGORY`](#lg_xxx_itemcategory) | Material categories |
| [`LG_XXX_ITEMCATEGORYLINE`](#lg_xxx_itemcategoryline) | Materials linked to a category |
| [`LG_XXX_ITEMOBTAINLIMIT`](#lg_xxx_itemobtainlimit) | Material supply limits * |
| [`LG_XXX_ITMLVLTMP`](#lg_xxx_itmlvltmp) | Stock level templates |
| [`LG_XXX_ITMLVLTMPLN`](#lg_xxx_itmlvltmpln) | Stock level template lines |
| [`LG_XXX_MARK`](#lg_xxx_mark) | Brand definitions |
| [`LG_XXX_MARKET`](#lg_xxx_market) | Retail store data of the material (scale, aisle, VAT department) |
| [`LG_XXX_WHLIST`](#lg_xxx_whlist) | Warehouse lists |
| [`LG_XXX_AUTOCTEMPLATE`](#lg_xxx_autoctemplate) | Automatic code generation templates * |
| [`LG_XXX_XX_QPRODUCT`](#lg_xxx_xx_qproduct) | Quick production slips |
| [`LG_XXX_XX_QPRODLINE`](#lg_xxx_xx_qprodline) | Quick production slip lines |
| [`LG_XXX_XX_PACKAGEFICHE`](#lg_xxx_xx_packagefiche) | Packing/parcel slips |
| [`LG_XXX_XX_PACKAGEFCLN`](#lg_xxx_xx_packagefcln) | Packing slip lines |
| [`LG_XXX_XX_PACKAGEASGN`](#lg_xxx_xx_packageasgn) | Matching of packages with slips and transactions |
| [`LG_XXX_XX_INVENVAL`](#lg_xxx_xx_invenval) | Inventory valuation slips |
| [`LG_XXX_XX_INVENVALLN`](#lg_xxx_xx_invenvalln) | Inventory valuation lines |
| [`LG_XXX_XX_STLNIOPEGGING`](#lg_xxx_xx_stlniopegging) | Matching of receipt and issue transactions |
| [`LG_XXX_XX_STFEXCH`](#lg_xxx_xx_stfexch) | Material slip totals in the additional currency * |
| [`LG_XXX_XX_STLINEEXCH`](#lg_xxx_xx_stlineexch) | Material transaction amounts in the additional currency * |
| [`LG_XXX_XX_STFCEXTINF`](#lg_xxx_xx_stfcextinf) | Additional material slip information (Intrastat) * |
| [`LG_XXX_PTSNOTICE`](#lg_xxx_ptsnotice) | Package transfer system (PTS) notifications * |
| [`LG_XXX_PERFTEST`](#lg_xxx_perftest) | Performance test records * |

## LG_XXX_ITEMS

Material (stock item) cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACTIVE` | smallint |  | Material card status (0: Active, 1: Inactive) |
| `CARDTYPE` | smallint |  | Material card type (1: (TM) Trade good; 2: (KK) Mixed package; 3: (DM) Deposit good; 4: (SK) Fixed asset; 10: (HM) Raw material; 11: (YM) Semi-finished good; 12: (MM) Finished good; 13: (TK) Consumable; 20: (MS) Material class (general); 21: (MT) Material class (tabular)) |
| `CODE` | varchar | 25 | Material card code |
| `NAME` | varchar | 51 | Material card description |
| `STGRPCODE` | varchar | 17 | Material group code |
| `PRODUCERCODE` | varchar | 25 | Manufacturer code |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `CLASSTYPE` | smallint |  | Class type (0: Material, 20: Material class) |
| `PURCHBRWS` | smallint |  | Used in purchasing (0: No, 1: Yes) |
| `SALESBRWS` | smallint |  | Used in sales (0: No, 1: Yes) |
| `MTRLBRWS` | smallint |  | Used in material management (0: No, 1: Yes) |
| `VAT` | float |  | KDV |
| `PAYMENTREF` | int |  | Payment plan reference PAYPLANS |
| `TRACKTYPE` | smallint |  | Tracking method (0: No tracking, 1: By lot number, 2: By serial number) |
| `LOCTRACKING` | smallint |  | Storage location tracking (1: Yes, 0: No) |
| `TOOL` | smallint |  | Tool (1: Yes, 0: No) |
| `AUTOINCSL` | smallint |  | Automatic lot/serial number increment (1: Yes, 0: No) |
| `DIVLOTSIZE` | smallint |  | Divisible lot size (1: Yes, 0: No) |
| `SHELFLIFE` | float |  | Shelf life |
| `SHELFDATE` | smallint |  | Expiration date unit (0: Day, 1: Week, 2: Month, 3: Year) |
| `DOMINANTREFS1` | int |  | General information (parent material class reference) ITEMS |
| `DOMINANTREFS2` | int |  | Warehouse parameters (parent material class reference) ITEMS |
| `DOMINANTREFS3` | int |  | Factory parameters (parent material class reference) ITEMS |
| `DOMINANTREFS4` | int |  | Workstation parameters (parent material class reference) ITEMS |
| `DOMINANTREFS5` | int |  | Units (parent material class reference) ITEMS |
| `DOMINANTREFS6` | int |  | Prices (parent material class reference) ITEMS |
| `DOMINANTREFS7` | int |  | Tabular material class reference |
| `DOMINANTREFS8` | int |  | Customer/vendor links (parent material class reference) |
| `DOMINANTREFS9` | int |  | G/L account codes (parent material class reference) |
| `DOMINANTREFS10` | int |  | Quality control criteria sets (parent material class reference) |
| `DOMINANTREFS11` | int |  | BOM links (parent material class reference) |
| `DOMINANTREFS12` | int |  | Reserved (not used) |
| `IMAGEINC` | smallint |  | Contains an image (1: Yes, 0: No) |
| `TEXTINC` | smallint |  | Contains a detailed description (1: Yes, 0: No) |
| `DEPRTYPE` | smallint |  | Depreciation type |
| `DEPRRATE` | float |  | Depreciation rate |
| `DEPRDUR` | smallint |  | Depreciation period |
| `SALVAGEVAL` | float |  | Scrap value |
| `REVALFLAG` | smallint |  | Can be revalued (IFRS) (0: No, 1: Yes) |
| `REVDEPRFLAG` | smallint |  | Revaluation depreciation (IFRS) (0: No, 1: Yes) |
| `PARTDEP` | smallint |  | Prorated depreciation (IFRS) (0: No, 1: Yes) |
| `DEPRTYPE2` | smallint |  | National depreciation type |
| `DEPRRATE2` | float |  | National depreciation rate |
| `DEPRDUR2` | smallint |  | National depreciation period |
| `REVALFLAG2` | smallint |  | Can be revalued (VUK, Turkish tax law) (0: No, 1: Yes) |
| `REVDEPRFLAG2` | smallint |  | Revaluation depreciation (VUK, Turkish tax law) (0: No, 1: Yes) |
| `PARTDEP2` | smallint |  | Prorated depreciation (VUK, Turkish tax law) (0: No, 1: Yes) |
| `APPROVED` | smallint |  | Approval status (0: Not approved, 1: Approved) |
| `UNITSETREF` | int |  | Unit set record reference |
| `QCCSETREF` | int |  | Quality control criteria set reference |
| `DISTAMOUNT` | float |  | Tabular material class distribution quantity |
| `UNIVID` | varchar | 25 | Record code (foreign language) |
| `DISTLOTUNITS` | smallint |  | Lot units can be split (0: No, 1: Yes) |
| `COMBLOTUNITS` | smallint |  | Lot units can be combined (0: No, 1: Yes) |
| `WFSTATUS` | int |  | Workflow status |
| `DISTPOINT` | float |  | Distribution point |
| `CAMPPOINT` | float |  | Campaign points |
| `CANUSEINTRNS` | smallint |  | Can be used in transactions (1: Yes, 0: No) |
| `ISONR` | varchar | 11 | Material ISO number |
| `GROUPNR` | varchar | 9 | Intrastat number |
| `PRODCOUNTRY` | varchar | 13 | Country of production |
| `ADDTAXREF` | int |  | Additional tax reference |
| `QPRODAMNT` | float |  | Quick production quantity |
| `QPRODUOM` | int |  | Quick production unit |
| `QPRODSRCINDEX` | smallint |  | Quick production warehouse |
| `EXTACCESSFLAGS` | int |  | 1: Accessible in e-business, 2: Accessible at points of sale |
| `PACKET` | smallint |  | Package material (0: No, 1: Yes) |
| `SALVAGEVAL2` | float |  | International scrap value |
| `SELLVAT` | float |  | Sales VAT rate |
| `RETURNVAT` | float |  | Return VAT rate |
| `LOGOID` | varchar | 25 | Logo ID |
| `LIDCONFIRMED` | smallint |  | Logo ID approval status (0: Not approved, 1: Approved) |
| `GTIPCODE` | varchar | 25 | GTIP code (Turkish customs tariff number) |
| `EXPCTGNO` | varchar | 25 | Export category number |
| `B2CCODE` | varchar | 25 | E-store code |
| `MARKREF` | int |  | Brand reference |
| `IMAGE2INC` | smallint |  | Has a second image (0: No, 1: Yes) |
| `AVRWHDURATION` | float |  | Time in stock |
| `EXTCARDFLAGS` | int |  | Company relation |
| `MINORDAMOUNT` | float |  | Minimum order |
| `FREIGHTPLACE` | varchar | 51 | Shipping origin |
| `FREIGHTTYPCODE1` | varchar | 13 | Shipping type 1 |
| `FREIGHTTYPCODE2` | varchar | 13 | Shipping type 2 |
| `FREIGHTTYPCODE3` | varchar | 13 | Shipping type 3 |
| `FREIGHTTYPCODE4` | varchar | 13 | Shipping type 4 |
| `FREIGHTTYPCODE5` | varchar | 13 | Shipping type 5 |
| `FREIGHTTYPCODE6` | varchar | 13 | Shipping type 6 |
| `FREIGHTTYPCODE7` | varchar | 13 | Shipping type 7 |
| `FREIGHTTYPCODE8` | varchar | 13 | Shipping type 8 |
| `FREIGHTTYPCODE9` | varchar | 13 | Shipping type 9 |
| `FREIGHTTYPCODE10` | varchar | 13 | Shipping type 10 |
| `STATECODE` | varchar | 13 | State code |
| `STATENAME` | varchar | 41 | State name |
| `EXPCATEGORY` | varchar | 25 | Export category |
| `LOSTFACTOR` | float |  | Scrap factor |
| `TEXTINCENG` | smallint |  | Has an English description (0: No, 1: Yes) |
| `EANBARCODE` | varchar | 25 | Product barcode (EAN) |
| `DEPRCLASSTYPE` | varchar | 31 | Service cards |
| `WFLOWCRDREF` | int |  | Workflow card |
| `SELLPRVAT` | float |  | Retail sales VAT rate (%) |
| `RETURNPRVAT` | float |  | Retail return VAT rate (%) |
| `LOWLEVELCODES1 … LOWLEVELCODES10` | int |  | Low-level code (10 fields) |
| `ORGLOGOID` | varchar |  | Original Logo ID |
| `QPRODDEPART` | smallint |  | Production department |
| `CANCONFIGURE` | smallint |  | Allow configuration (0: No, 1: Yes) |
| `CHARSETREF` | int |  | Characteristic set reference |
| `CANDEDUCT` | smallint |  | Discount can be applied (0: No, 1: Yes) |
| `CONSCODEREF` | int |  | Consumption code reference |
| `SPECODE2` | varchar |  | Special code 2 |
| `SPECODE3` | varchar |  | Special code 3 |
| `SPECODE4` | varchar |  | Special code 4 |
| `SPECODE5` | varchar |  | Special code 5 |
| `EXPENSE` | smallint |  | Expense card (0: No, 1: Yes) |
| `ORIGIN` | varchar |  | Origin |
| `NAME2` | varchar |  | Material description 2 |
| `COMPKDVUSE` | smallint |  | Use compound VAT (0: No, 1: Yes) |
| `USEDINPERIODS` | smallint |  | Periods used |
| `EXIMTAX1 … EXIMTAX5` | float |  | Import/export tax (5 fields) |
| `PRODUCTLEVEL` | smallint |  | Product level |
| `APPSPEVATMATRAH` | smallint |  | Apply special tax base (0: No, 1: Yes) |
| `NAME3` | varchar |  | Material description 3 |
| `FACOSTKEYS` | smallint |  | Cost keys |
| `KKLINESDISABLE` | smallint |  | Mixed package lines disabled (0: No, 1: Yes) |
| `APPROVE` | smallint |  | Approval (0: Not approved, 1: Approved) |
| `APPROVEDATE` | datetime |  | Approval date |
| `GLOBALID` | varchar |  | Global ID |
| `SALEDEDUCTPART1` | smallint |  | Sales VAT withholding rate 1 |
| `SALEDEDUCTPART2` | smallint |  | Sales VAT withholding rate 2 |
| `PURCDEDUCTPART1` | smallint |  | Purchase VAT withholding rate 1 |
| `PURCDEDUCTPART2` | smallint |  | Purchase VAT withholding rate 2 |
| `CATEGORYID` | varchar |  | Category ID |
| `CATEGORYNAME` | varchar |  | Category name |
| `KEYWORD1 … KEYWORD5` | varchar |  | Keyword (5 fields) |
| `GUID` | varchar |  | Unique identifier (GUID) |
| `DEMANDMEETSORTFLD1 … DEMANDMEETSORTFLD5` | varchar |  | Demand fulfillment sort field (5 fields) |
| `DEDUCTCODE` | varchar |  | VAT withholding code |
| `PROJECTREF` | int |  | Project reference PROJECT |
| `NAME4` | varchar |  | Material description 4 |
| `QPRODSUBAMNT` | float |  | Sub-production quantity |
| `QPRODSUBUOM` | int |  | Sub-production unit |
| `QPRODSUBSRCINDEX` | smallint |  | Sub-production source index |
| `QPRODSUBDEPART` | smallint |  | Sub-production department |
| `PORDAMNTTOLERANCE` | float |  | Purchase order quantity tolerance |
| `SORDAMNTTOLERANCE` | float |  | Sales order quantity tolerance |
| `MULTIADDTAX` | smallint |  | Multiple additional taxes (0: No, 1: Yes) |
| `CPACODE` | varchar |  | CPA code (product classification) |
| `PUBLICCOUNTRYREF` | int |  | Country reference |
| `FAUSEFULLIFECODE` | varchar |  | Useful life code (IFRS) |
| `FAUSEFULLIFECODE2` | varchar |  | Useful life code (VUK, Turkish tax law) |
| `MOLD` | smallint |  | Mold material (0: No, 1: Yes) |
| `MOLDLIFETRACKTYPE` | smallint |  | Mold life tracking type |
| `MOLDUSAGELIFE` | float |  | Mold usage life |
| `MOLDFACTOR` | smallint |  | Mold factor |
| `MOLDMAINTNUMBER` | int |  | Mold maintenance number |
| `MOLDMAINTLIFETYPE` | smallint |  | Mold maintenance life type |
| `MOLDMAINTLIFE` | float |  | Mold maintenance life |
| `MOLDLIFEASRATIO` | smallint |  | Mold life as a ratio (0: No, 1: Yes) |
| `MOLDMAINTTYPE` | smallint |  | Mold maintenance type |
| `MOLDMAINTBEGDATE` | datetime |  | Mold maintenance start date |
| `MOLDMAINTPERIOD` | float |  | Mold maintenance interval |
| `MOLDMAINTPERUNIT` | smallint |  | Mold maintenance interval unit |
| `OBTAINTYPE` | smallint |  | Supply type (0: Purchase, 1: Production) |
| `GAINTYPE` | smallint |  | Gain type |
| `FORECASTCODE` | varchar |  | Forecast code |
| `SALESLIMITQUANTITY` | float |  | Sales limit quantity |
| `NODISCOUNT` | smallint |  | Discount not applied (0: Discount applies, 1: Discount does not apply) |
| `LEVELCONTROL` | smallint |  | Level control (0: No, 1: Yes) |
| `NOTIFYCRDREF` | int |  | Notification card reference |
| `UETDSTRANSPORTTYPE` | smallint |  | U-ETDS (Turkish electronic transport monitoring system) transport type |
| `UETDSLOADTYPE` | varchar |  | U-ETDS load type code |
| `UETDSLOADTYPEDEF` | varchar |  | U-ETDS load type description |
| `UETDSTRANSPORTMODE` | smallint |  | U-ETDS transport mode |
| `UETDSUNCODE` | varchar |  | U-ETDS UN dangerous goods code |
| `UETDSUNDEF` | varchar |  | U-ETDS UN dangerous goods description |
| `UETDSLOADUNIT` | varchar |  | U-ETDS load unit |
| `TSENR` | varchar |  | TSE (Turkish Standards Institution) number |
| `PAYERNAME` | varchar |  | Payer name |
| `PAYERSUBTITLE` | varchar |  | Payer subtitle |
| `PAYERBARCODE` | varchar |  | Payer barcode |
| `PAYERPURCHPRICE` | float |  | Payer purchase price |
| `PAYERSALESPRICE` | float |  | Payer sales price |
| `PAYERID` | varchar |  | Payer ID |
| `PAYERACTIVE` | smallint |  | Payer active (0: Inactive, 1: Active) |
| `PURCHDEDUCTCODE` | varchar |  | Purchase VAT withholding code |
| `EXIMREGTYPREF` | int |  | Import/export regime type reference |
| `PROFITMARGINRATE` | float |  | Profit margin rate |
| `ORDCMPRICETYPECODE` | varchar |  | Order campaign price type code |
| `PURCHDISPRATETOT` | float |  | Total purchase discount rate |
| `SALESDISPRATETOT` | float |  | Total sales discount rate |
| `ADDTAXPURCHBRWS` | smallint |  | Additional tax used in purchasing (0: No, 1: Yes) |
| `ADDTAXSALESBRWS` | smallint |  | Additional tax used in sales (0: No, 1: Yes) |
| `DRAFTOFFERBRWS` | smallint |  | Used in draft quotations (0: No, 1: Yes) |
| `PRODCLREF` | int |  | Product class reference |
| `TIBBICIHAZ` | smallint |  | Medical device (0: No, 1: Yes) |
| `GTIN_UNO` | varchar |  | GTIN/UNO number (global trade item number) |
| `BUFFER` | smallint |  | Buffer time/quantity * † |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `DOMINANTREFS1` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS2` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS3` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS4` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS5` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS6` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS8` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS9` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS10` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS11` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `QCCSETREF` | [`LG_XXX_QCSET`](20-kalite-kontrol.md#lg_xxx_qcset) |  |
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](25-vergi-ve-beyanname.md#lg_xxx_addtax) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) |  |
| `MARKREF` | [`LG_XXX_MARK`](#lg_xxx_mark) | * |
| `CHARSETREF` | [`LG_XXX_CHARSET`](#lg_xxx_charset) | * |
| `CONSCODEREF` | [`L_CONSCODES`](23-dis-ticaret.md#l_conscodes) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

## LG_XXX_XX_STFICHE

Headers of material slips and delivery notes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `GRPCODE` | smallint |  | Group code (1: Purchasing; 2: Sales; 3: Material management) |
| `TRCODE` | smallint |  | Slip type (1: Purchase delivery note, 2: Retail sales return delivery note, 3: Wholesale return delivery note, 4: Outgoing consignment return delivery note, 5: Incoming consignment delivery note, 6: Purchase return delivery note, 7: Retail sales delivery note, 8: Wholesale delivery note, 9: Outgoing consignment delivery note, 10: Incoming consignment return delivery note, 11: Scrap slip, 12: Consumption slip, 13: Receipt from production slip, 14: Opening balance slip, 25: Warehouse transfer slip, 26: Farmer delivery note, 50: Count surplus slip, 51: Count shortage slip) |
| `IOCODE` | smallint |  | Input/output code (TRCODE=1,2,3,4,5,13,14,15,16,17,18,19,26,30,31,32,33,34,50; IOCODE=1; TRCODE=25; IOCODE=2; TRCODE=6,7,8,9,10,11,12,20,21,22,23,24,35,36,37,38,39,51; IOCODE=3; 1: Input; 2: Warehouse; 3: Output) |
| `FICHENO` | varchar | 17 | Slip number |
| `DATE_` | datetime |  | Slip date |
| `FTIME` | int |  | Slip time |
| `DOCODE` | varchar | 9 | Document number |
| `INVNO` | varchar | 17 | Invoice number |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `INVOICEREF` | int |  | Invoice reference |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `RECVREF` | int |  | Receiving customer account reference |
| `ACCOUNTREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `PRODORDERREF` | int |  | Production order reference |
| `PORDERFICHENO` | varchar | 17 | Production order slip number |
| `SOURCETYPE` | smallint |  | Source type (0: Warehouse, 1: Workstation) |
| `SOURCEINDEX` | smallint |  | Outgoing (source) warehouse number |
| `SOURCEWSREF` | int |  | Source workstation reference |
| `SOURCEPOLNREF` | int |  | Source work order reference |
| `SOURCECOSTGRP` | smallint |  | Source warehouse cost group |
| `DESTTYPE` | smallint |  | Destination type (0: Warehouse, 1: Workstation) |
| `DESTINDEX` | smallint |  | Receiving (destination) warehouse number |
| `DESTWSREF` | int |  | Destination workstation reference |
| `DESTPOLNREF` | int |  | Destination work order reference |
| `DESTCOSTGRP` | smallint |  | Destination warehouse cost group |
| `FACTORYNR` | smallint |  | Factory |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `COMPBRANCH` | smallint |  | Incoming division (warehouse transfer slips) |
| `COMPDEPARTMENT` | smallint |  | Incoming department (warehouse transfer slips) |
| `COMPFACTORY` | smallint |  | Incoming factory (warehouse transfer slips) |
| `PRODSTAT` | smallint |  | Status (0: Actual, 1: Planned) |
| `DEVIR` | smallint |  | Opening balance |
| `CANCELLED` | smallint |  | Canceled |
| `BILLED` | smallint |  | Invoiced |
| `ACCOUNTED` | smallint |  | Posted to G/L |
| `UPDCURR` | smallint |  | Internal use |
| `INUSE` | smallint |  | In use |
| `INVKIND` | smallint |  | Invoice type |
| `ADDDISCOUNTS` | float |  | Additional discounts |
| `TOTALDISCOUNTS` | float |  | Total discounts |
| `TOTALDISCOUNTED` | float |  | Line total of discounts |
| `ADDEXPENSES` | float |  | Additional expenses |
| `TOTALEXPENSES` | float |  | Total expenses |
| `TOTALDEPOZITO` | float |  | Total deposit |
| `TOTALPROMOTIONS` | float |  | Total promotions |
| `TOTALVAT` | float |  | Total VAT |
| `GROSSTOTAL` | float |  | Total |
| `NETTOTAL` | float |  | Net total |
| `GENEXP1` | varchar | 51 | Slip general description |
| `GENEXP2` | varchar | 51 | Slip general description |
| `GENEXP3` | varchar | 51 | Slip general description |
| `GENEXP4` | varchar | 51 | Slip general description |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTNET` | float |  | RC amount |
| `EXTENREF` | int |  | File extension reference |
| `PAYDEFREF` | int |  | Payment plan reference |
| `PRINTCNT` | smallint |  | Number of times printed |
| `FICHECNT` | smallint |  | Delivery notes to be invoiced |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `SALESMANREF` | int |  | Salesperson reference |
| `CANCELLEDACC` | smallint |  | G/L posting canceled (0: No, 1: Yes) |
| `SHPTYPCOD` | varchar | 13 | Delivery method |
| `SHPAGNCOD` | varchar | 13 | Carrier code |
| `TRACKNR` | varchar | 17 | Package/parcel no. |
| `GENEXCTYP` | smallint |  | Currency type (general) |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `WFSTATUS` | int |  | Not in use |
| `SHIPINFOREF` | int |  | Delivery information reference |
| `DISTORDERREF` | int |  | Distribution order reference |
| `SENDCNT` | smallint |  | Number sent |
| `DLVCLIENT` | smallint |  | Delivery address customer type |
| `DOCTRACKINGNR` | varchar | 21 | Document tracking number |
| `ADDTAXCALC` | smallint |  | Calculated additional tax |
| `TOTALADDTAX` | float |  | Additional tax total |
| `UGIRTRACKINGNO` | varchar | 17 | Tracking number linked to the receipt from production slip |
| `QPRODFCREF` | int |  | Material slip reference |
| `VAACCREF` | int |  | G/L account reference |
| `VACENTERREF` | int |  | Cost center reference |
| `ORGLOGOID` | varchar | 25 | Data center |
| `FROMEXIM` | smallint |  | Import/export relation |
| `FRGTYPCOD` | varchar | 13 | Freight type code (import/export) |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | TC exchange rate |
| `TRNET` | float |  | TC net amount |
| `EXIMWHFCREF` | int |  | Import/export warehouse slip reference |
| `EXIMFCTYPE` | smallint |  | Import/export slip type |
| `MAINSTFCREF` | int |  | Main material slip reference |
| `FROMORDWITHPAY` | smallint |  | From an order with payment? |
| `PROJECTREF` | int |  | Project reference |
| `WFLOWCRDREF` | int |  | Workflow card reference |
| `STATUS` | smallint |  | Status |
| `UPDTRCURR` | smallint |  | Updated transaction currency |
| `EDESPATCH` | smallint |  | e-delivery note ("e-İrsaliye") (0: No, 1: Yes) |
| `EDESPSTATUS` | smallint |  | e-delivery note ("e-İrsaliye") status |
| `PROFILEID` | smallint |  | e-Document scenario |
| `DOCTIME` | int |  | Document time |
| `GENEXP5` | varchar | 51 | General description 5 |
| `GENEXP6` | varchar | 51 | General description 6 |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk |
| `DEDUCTIONPART1` | smallint |  | Withholding rate (numerator) |
| `DEDUCTIONPART2` | smallint |  | Withholding rate (denominator) |
| `GRPFIRMTRANS` | smallint |  | Intercompany (group company) transaction |
| `AFFECTRISK` | smallint |  | Affects risk |
| `APPROVE` | smallint |  | Approval status |
| `APPROVEDATE` | datetime |  | Approval date |
| `SHIPDATE` | datetime |  | Dispatch date |
| `SHIPTIME` | int |  | Dispatch time |
| `RELTRANSFCREF` | int |  | Related slip reference |
| `GLOBALID` | varchar | 51 | Global identifier |
| `TOTALSERVICES` | float |  | Total services |
| `CAMPAIGNCODE` | varchar | 25 | Campaign code |
| `OFFERREF` | int |  | Quotation reference |
| `EINVOICETYP` | smallint |  | E-Invoice type |
| `EINVOICE` | smallint |  | E-Invoice |
| `PRINTDATE` | datetime |  | Print date |
| `DOCDATE` | datetime |  | Document date |
| `DELIVERYCODE` | varchar | 11 | Delivery code |
| `CANCELEXP` | varchar | 251 | Cancellation explanation |
| `CANCELDATE` | datetime |  | Cancellation date |
| `VATEXCEPTCODE` | varchar | 11 | VAT exemption code |
| `VATEXCEPTREASON` | varchar | 201 | VAT exemption reason |
| `ATAXEXCEPTCODE` | varchar | 11 | Additional tax exemption code |
| `ATAXEXCEPTREASON` | varchar | 201 | Additional tax exemption reason |
| `MNTORDERFREF` | int |  | Maintenance order reference |
| `OKCFICHE` | smallint |  | Cash register (ÖKC) receipt |
| `ESENDDATE` | datetime |  | E-Document sending date |
| `EPRINTCNT` | smallint |  | E-Document print count |
| `CLNOTREFLAACCREF` | int |  | GL account reference when not reflected to the account |
| `CLNOTREFLACNTRREF` | int |  | Counter GL account reference when not reflected to the account |
| `ESENDTIME` | int |  | E-Document sending time |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, CAPIBLOCK_CREADEDDATE, RECSTATUS, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `RECVREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRODORDERREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) |  |
| `SOURCEWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `SOURCEPOLNREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `DESTWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `DESTPOLNREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) |  |
| `DISTORDERREF` | [`LG_XXX_XX_DISTORD`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distord) |  |
| `VAACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VACENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) |  |
| `EXIMWHFCREF` | [`LG_XXX_XX_EXIMWHFC`](23-dis-ticaret.md#lg_xxx_xx_eximwhfc) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `MNTORDERFREF` | [`LG_XXX_MNTORDERFICHE`](21-bakim.md#lg_xxx_mntorderfiche) | * |
| `CLNOTREFLAACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

## LG_XXX_XX_STLINE

Material transactions; lines of invoices, delivery notes and material slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STOCKREF` | int |  | Material card reference |
| `LINETYPE` | smallint |  | Line type (0: Material; 1: Promotion; 2: Discount; 3: Expense; 4: Service; 5: Deposit; 6: Mixed package; 7: Mixed package line; 8: Fixed asset; 9: Additional material; 10: Material class; 11: Subcontracting) |
| `PREVLINEREF` | int |  | Parent material class line reference |
| `PREVLINENO` | smallint |  | Parent material class line number |
| `DETLINE` | smallint |  | Material class line detail (1: Yes, 0: No) |
| `TRCODE` | smallint |  | Type of the linked slip (same codes as TRCODE in the STFICHE table) |
| `DATE_` | datetime |  | Slip date |
| `FTIME` | int |  | Slip time |
| `GLOBTRANS` | smallint |  | (For discount, expense and promotion lines) Applied to the whole slip (1: General, 0: Detail) (1: Yes, 0: No) |
| `CALCTYPE` | smallint |  | (For discount, expense and promotion lines) Calculation type (0: Percentage, 1: Quantity, 2: Formula) |
| `PRODORDERREF` | int |  | Production order reference |
| `SOURCETYPE` | smallint |  | Source type (0: Warehouse, 1: Workstation) |
| `SOURCEINDEX` | smallint |  | Source warehouse number |
| `SOURCECOSTGRP` | smallint |  | Source warehouse cost group |
| `SOURCEWSREF` | int |  | Source workstation reference |
| `SOURCEPOLNREF` | int |  | Source work order reference |
| `DESTTYPE` | smallint |  | Destination type (0: Warehouse, 1: Workstation) |
| `DESTINDEX` | smallint |  | Destination warehouse number |
| `DESTCOSTGRP` | smallint |  | Destination warehouse cost group |
| `DESTWSREF` | int |  | Destination workstation reference |
| `DESTPOLNREF` | int |  | Destination work order reference |
| `FACTORYNR` | smallint |  | Factory number |
| `IOCODE` | smallint |  | Input/output code (1: Input; 2: Input from warehouse; 3: Output from warehouse; 4: Output) |
| `STFICHEREF` | int |  | Material slip reference |
| `STFICHELNNO` | smallint |  | Material slip line number |
| `INVOICEREF` | int |  | Invoice reference |
| `INVOICELNNO` | smallint |  | Invoice line number |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `ORDTRANSREF` | int |  | Order slip line logical reference |
| `ORDFICHEREF` | int |  | Order slip reference |
| `CENTERREF` | int |  | Cost center reference |
| `ACCOUNTREF` | int |  | G/L account reference |
| `VATACCREF` | int |  | VAT account reference |
| `VATCENTERREF` | int |  | VAT cost center reference |
| `PRACCREF` | int |  | Promotion account reference |
| `PRCENTERREF` | int |  | Promotion cost center reference |
| `PRVATACCREF` | int |  | Promotion VAT G/L account reference |
| `PRVATCENREF` | int |  | Promotion VAT cost center reference |
| `PROMREF` | int |  | Promotion card reference |
| `PAYDEFREF` | int |  | Payment plan reference |
| `SPECODE` | varchar | 17 | Special code |
| `DELVRYCODE` | varchar | 5 | Delivery code |
| `AMOUNT` | float |  | Quantity |
| `PRICE` | float |  | Unit price |
| `TOTAL` | float |  | Total |
| `PRCURR` | smallint |  | Pricing currency type |
| `PRPRICE` | float |  | Price (pricing currency) |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `REPORTRATE` | float |  | RC exchange rate |
| `DISTCOST` | float |  | Cost distributed to the line |
| `DISTDISC` | float |  | Discount distributed to the line |
| `DISTEXP` | float |  | Expense distributed to the line |
| `DISTPROM` | float |  | Promotion distributed to the line |
| `DISCPER` | float |  | Discount percentage |
| `LINEEXP` | varchar | 31 | Line description |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `UINFO1` | float |  | Conversion factor |
| `UINFO2` | float |  | Conversion factor |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) |
| `PLNAMOUNT` | float |  | Planned quantity |
| `VATINC` | smallint |  | VAT included/excluded (0: Excluded, 1: Included) |
| `VAT` | float |  | KDV |
| `VATAMNT` | float |  | Net VAT amount |
| `VATMATRAH` | float |  | VAT base |
| `BILLEDITEM` | int |  | Material to be invoiced |
| `BILLED` | smallint |  | Invoiced |
| `CPSTFLAG` | smallint |  | Mixed package line |
| `RETCOSTTYPE` | smallint |  | Return transaction cost type (0: Issue, 1: Current, 2: Amount) |
| `SOURCELINK` | int |  | Link to source transactions (return) |
| `RETCOST` | float |  | Return cost for the return slip |
| `RETCOSTCURR` | float |  | Return cost for the return slip in foreign currency |
| `OUTCOST` | float |  | Issue slip cost |
| `OUTCOSTCURR` | float |  | Issue slip cost in foreign currency |
| `RETAMOUNT` | float |  | Return quantity |
| `FAREGREF` | int |  | Fixed asset record reference |
| `FAATTRIB` | smallint |  | Fixed asset record link type |
| `CANCELLED` | smallint |  | Canceled (1: Yes, 0: No) |
| `LINENET` | float |  | Net line total |
| `DISTADDEXP` | float |  | Additional expense distributed to the line |
| `FADACCREF` | int |  | Fixed asset accumulated depreciation account |
| `FADCENTERREF` | int |  | Fixed asset accumulated depreciation cost center reference |
| `FARACCREF` | int |  | Fixed asset revaluation account |
| `FARCENTERREF` | int |  | Fixed asset depreciation revaluation cost center reference |
| `DIFFPRICE` | float |  | Price difference total |
| `DIFFPRCOST` | float |  | Price difference cost |
| `DECPRDIFF` | smallint |  | Price difference (0: Decreasing, 1: Increasing) |
| `LPRODSTAT` | smallint |  | Status (0: Actual, 1: Planned) |
| `PRDEXPTOTAL` | float |  | Total expense slip added to receipts from production |
| `DIFFREPPRICE` | float |  | Total price difference (RC) |
| `DIFFPRCRCOST` | float |  | RC cost arising from the price difference |
| `SALESMANREF` | int |  | Salesperson reference |
| `FAPLACCREF` | int |  | Fixed asset profit/loss account |
| `FAPLCENTERREF` | int |  | Fixed asset profit/loss cost center reference |
| `OUTPUTIDCODE` | varchar | 25 | Output tracking code |
| `DREF` | int |  | Distribution template reference |
| `COSTRATE` | float |  | Receipt from production slip line cost percentage |
| `XPRICEUPD` | smallint |  | Internal use |
| `XPRICE` | float |  | Internal use |
| `XREPRATE` | float |  | Internal use |
| `DISTCOEF` | float |  | Price difference distribution factor |
| `TRANSQCOK` | smallint |  | Quality control result of the transaction (1: Conforming, 0: Nonconforming) |
| `WFSTATUS` | int |  | Not in use |
| `POLINEREF` | int |  | Production order line reference |
| `PLNSTTRANSREF` | int |  | Planned material transaction reference |
| `NETDISCFLAG` | smallint |  | Net discount line and amount flag (yes / no) |
| `NETDISCPERC` | float |  | Net discount rate (%) |
| `NETDISCAMNT` | float |  | Net discount amount |
| `VATCALCDIFF` | float |  | VAT difference on the purchase invoice |
| `CONDITIONREF` | int |  | Purchase/sales condition reference |
| `DISTORDERREF` | int |  | Distribution order reference |
| `DISTORDLINEREF` | int |  | Distribution order line reference |
| `CAMPAIGNREFS1 … CAMPAIGNREFS5` | int |  | Campaign card reference (5 fields) |
| `POINTCAMPREF` | int |  | Campaign points reference |
| `CAMPPOINT` | float |  | Campaign points |
| `PROMCLASITEMREF` | int |  | Promotion class reference (from the campaign) |
| `CMPGLINEREF` | int |  | Campaign line reference |
| `PLNSTTRANSPERNR` | int |  | Planned material transaction period no. |
| `PORDCLSPLNAMNT` | float |  | Planned closing quantity |
| `VENDCOMM` | float |  | Commission rate |
| `PREVIOUSOUTCOST` | float |  | Previous issue cost |
| `COSTOFSALEACCREF` | int |  | Cost of sales G/L account reference |
| `PURCHACCREF` | int |  | Purchase G/L account reference |
| `COSTOFSALECNTREF` | int |  | Cost of sales cost center reference |
| `PURCHCENTREF` | int |  | Purchase cost center reference |
| `PREVOUTCOSTCURR` | float |  | Previous issue cost (foreign currency) |
| `ABVATAMOUNT` | float |  | EU VAT amount |
| `ABVATSTATUS` | smallint |  | VAT calculation status |
| `PRRATE` | float |  | Pricing currency exchange rate |
| `ADDTAXRATE` | float |  | Additional tax rate |
| `ADDTAXCONVFACT` | float |  | Additional tax conversion factor |
| `ADDTAXAMOUNT` | float |  | Additional tax amount |
| `ADDTAXPRCOST` | float |  | Additional tax cost |
| `ADDTAXRETCOST` | float |  | Additional tax return cost |
| `ADDTAXRETCOSTCURR` | float |  | Additional tax return cost (reporting currency) |
| `GROSSUINFO1` | float |  | Gross unit conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross unit conversion factor 2 |
| `ADDTAXPRCOSTCURR` | float |  | Additional tax cost (reporting currency) |
| `ADDTAXACCREF` | int |  | Additional tax G/L account reference |
| `ADDTAXCENTERREF` | int |  | Additional tax cost center reference |
| `ADDTAXAMNTISUPD` | smallint |  | Current additional tax amount |
| `INFIDX` | float |  | Inflation index |
| `ADDTAXCOSACCREF` | int |  | Deductible ÖTV (special consumption tax) G/L account reference |
| `ADDTAXCOSCNTREF` | int |  | Deductible ÖTV (special consumption tax) cost center reference |
| `PREVIOUSATAXPRCOST` | float |  | Previous additional tax cost |
| `PREVATAXPRCOSTCURR` | float |  | Previous additional tax cost (RC) |
| `PRDORDTOTCOEF` | float |  | Total of receipts from production (quantity * cost coefficient) |
| `DEMPEGGEDAMNT` | float |  | Quantity used in demand fulfillment |
| `STDUNITCOST` | float |  | Standard material cost |
| `STDRPUNITCOST` | float |  | Standard material cost (RC) |
| `COSTDIFFACCREF` | int |  | Ledger account reference for the cost difference |
| `COSTDIFFCENREF` | int |  | Cost difference cost center reference |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `ADDTAXDISCAMOUNT` | float |  | Additional tax discount amount |
| `ORGLOGOID` | varchar | 25 | Data center |
| `EXIMFICHENO` | varchar | 31 | Import/export file no. |
| `EXIMFCTYPE` | smallint |  | Import/export slip type |
| `TRANSEXPLINE` | smallint |  | Freight |
| `INSEXPLINE` | smallint |  | Insurance expense |
| `EXIMWHFCREF` | int |  | Import/export warehouse slip reference |
| `EXIMWHLNREF` | int |  | Import/export warehouse transaction reference |
| `EXIMFILEREF` | int |  | INVEXIMINFO reference |
| `EXIMPROCNR` | smallint |  | Import/export transaction order |
| `EISRVDSTTYP` | smallint |  | Service distribution type (0: By warehouse; 1: General) |
| `MAINSTLNREF` | int |  | Material transaction reference |
| `MADEOFSHRED` | smallint |  | Created by splitting (0: No; 1: Yes) |
| `FROMORDWITHPAY` | smallint |  | From an order with payment? |
| `PROJECTREF` | int |  | Project reference |
| `STATUS` | smallint |  | Status |
| `DORESERVE` | smallint |  | To be reserved / not reserved |
| `POINTCAMPREFS1` | int |  | Points campaign card reference 1 |
| `POINTCAMPREFS2` | int |  | Points campaign card reference 2 |
| `POINTCAMPREFS3` | int |  | Points campaign card reference 3 |
| `POINTCAMPREFS4` | int |  | Points campaign card reference 4 |
| `CAMPPOINTS1` | float |  | Campaign points 1 |
| `CAMPPOINTS2` | float |  | Campaign points 2 |
| `CAMPPOINTS3` | float |  | Campaign points 3 |
| `CAMPPOINTS4` | float |  | Campaign points 4 |
| `CMPGLINEREFS1` | int |  | Campaign line reference 1 |
| `CMPGLINEREFS2` | int |  | Campaign line reference 2 |
| `CMPGLINEREFS3` | int |  | Campaign line reference 3 |
| `CMPGLINEREFS4` | int |  | Campaign line reference 4 |
| `PRCLISTREF` | int |  | Purchase/sales price card reference |
| `PORDSYMOUTLN` | smallint |  | Production order semi-finished output line |
| `MONTH_` | smallint |  | Month |
| `YEAR_` | smallint |  | Year |
| `EXADDTAXRATE` | float |  | Exempt additional tax rate |
| `EXADDTAXCONVF` | float |  | Exempt additional tax conversion factor |
| `EXADDTAXAREF` | int |  | Exempt additional tax G/L account reference |
| `EXADDTAXCREF` | int |  | Exempt additional tax cost center reference |
| `OTHRADDTAXAREF` | int |  | Other additional tax G/L account reference |
| `OTHRADDTAXCREF` | int |  | Other additional tax cost center reference |
| `EXADDTAXAMNT` | float |  | Exempt additional tax amount |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk (0: Does not affect, 1: Affects) |
| `ALTPROMFLAG` | smallint |  | Alternative promotion applied |
| `EIDISTFLNNR` | smallint |  | Distribution type (0: File sequence number, 1: General) |
| `EXIMTYPE` | smallint |  | Foreign trade type (0: Import, 1: Export) |
| `VARIANTREF` | int |  | Variant reference |
| `CANDEDUCT` | smallint |  | Apply VAT withholding |
| `OUTREMAMNT` | float |  | Remaining quantity |
| `OUTREMCOST` | float |  | Remaining cost |
| `OUTREMCOSTCURR` | float |  | Remaining cost (RC) |
| `REFLVATACCREF` | int |  | Reflected VAT G/L account reference |
| `REFLVATOTHACCREF` | int |  | Reflected VAT offset G/L account reference |
| `PARENTLNREF` | int |  | Parent material transaction reference |
| `AFFECTRISK` | smallint |  | Affects risk |
| `INEFFECTIVECOST` | smallint |  | Affects material cost (0: Yes, 1: No) |
| `ADDTAXVATMATRAH` | float |  | Additional tax base |
| `REFLACCREF` | int |  | Reflection G/L account reference |
| `REFLOTHACCREF` | int |  | Reflection offset G/L account reference |
| `CAMPPAYDEFREF` | int |  | Campaign payment plan reference |
| `FAREGBINDDATE` | datetime |  | Date matched with the fixed asset |
| `RELTRANSLNREF` | int |  | Related line reference of the material transfer |
| `FROMTRANSFER` | smallint |  | Created from a material transfer line |
| `COSTDISTPRICE` | float |  | Cost distribution amount total |
| `COSTDISTREPPRICE` | float |  | Cost distribution amount total (RC) |
| `DIFFPRICEUFRS` | float |  | Price difference total (IFRS) |
| `DIFFREPPRICEUFRS` | float |  | Price difference total (IFRS, RC) |
| `OUTCOSTUFRS` | float |  | Issue cost (IFRS) |
| `OUTCOSTCURRUFRS` | float |  | Issue cost (IFRS, foreign currency) |
| `DIFFPRCOSTUFRS` | float |  | Cost arising from the price difference (IFRS) |
| `DIFFPRCRCOSTUFRS` | float |  | Cost arising from the price difference (IFRS, RC) |
| `RETCOSTUFRS` | float |  | Return cost (IFRS) |
| `RETCOSTCURRUFRS` | float |  | Return cost (IFRS, foreign currency) |
| `OUTREMCOSTUFRS` | float |  | Remaining cost (IFRS) |
| `OUTREMCOSTCURRUFRS` | float |  | Remaining cost (IFRS, RC) |
| `INFIDXUFRS` | float |  | Inflation index (IFRS) |
| `ADJPRICEUFRS` | float |  | IFRS difference |
| `ADJREPPRICEUFRS` | float |  | IFRS difference (RC) |
| `ADJPRCOSTUFRS` | float |  | Cost arising from the IFRS difference |
| `ADJPRCRCOSTUFRS` | float |  | Cost arising from the IFRS difference (RC) |
| `COSTDISTPRICEUFRS` | float |  | Cost distribution amount total (IFRS) |
| `COSTDISTREPPRICEUFRS` | float |  | Cost distribution amount total (IFRS, RC) |
| `PURCHACCREFUFRS` | int |  | Purchase G/L account reference (IFRS) |
| `PURCHCENTREFUFRS` | int |  | Purchase cost center reference (IFRS) |
| `COSACCREFUFRS` | int |  | Cost of sales G/L account reference (IFRS) |
| `COSCNTREFUFRS` | int |  | Cost of sales cost center reference (IFRS) |
| `PROUTCOSTUFRSDIFF` | float |  | Previous issue cost (IFRS) |
| `PROUTCOSTCRUFRSDIFF` | float |  | Previous issue cost (IFRS, foreign currency) |
| `UNDERDEDUCTLIMIT` | smallint |  | Below the VAT withholding limit |
| `GLOBALID` | varchar | 51 | Global identifier |
| `DEDUCTIONPART1` | smallint |  | Numerator of the VAT withholding rate |
| `DEDUCTIONPART2` | smallint |  | Denominator of the VAT withholding rate |
| `GUID` | varchar | 37 | Unique record identifier (GUID) |
| `SPECODE2` | varchar | 41 | Special code 2 |
| `OFFERREF` | int |  | Quotation reference |
| `OFFTRANSREF` | int |  | Quotation line reference |
| `VATEXCEPTREASON` | varchar | 201 | VAT exemption reason |
| `DEDUCTCODE` | varchar | 11 | VAT withholding code |
| `VATEXCEPTCODE` | varchar | 11 | VAT exemption code |
| `PORDERFICHENO` | varchar | 17 | Production order number |
| `RELTRANSFCREF` | int |  | Related slip reference |
| `ATAXEXCEPTREASON` | varchar | 201 | Additional tax exemption reason |
| `ATAXEXCEPTCODE` | varchar | 11 | Additional tax exemption code |
| `SUBCONTORDERREF` | int |  | Subcontracting order reference |
| `FAPROFITACCREF` | int |  | Fixed asset profit account reference |
| `FAPROFITCENTREF` | int |  | Fixed asset profit cost center reference |
| `FALOSSACCREF` | int |  | Fixed asset loss account reference |
| `FALOSSCENTREF` | int |  | Fixed asset loss cost center reference |
| `CPACODE` | varchar | 25 | CPA code |
| `GTIPCODE` | varchar | 25 | Customs tariff (GTIP) code |
| `FUTMONTHCNT` | smallint |  | Number of future months |
| `FUTMONTHBEGDATE` | int |  | Future months start date |
| `FUTMONTHENDDATE` | datetime |  | Future months end date |
| `KKEGACCREF` | int |  | Non-deductible expense GL account reference |
| `KKEGCENTREF` | int |  | Non-deductible expense cost center reference |
| `MNTORDERFREF` | int |  | Maintenance order reference |
| `FAKKEGAMOUNT` | float |  | Fixed asset non-deductible expense amount |
| `KKEGVATACCREF` | int |  | Non-deductible expense VAT GL account reference |
| `KKEGVATCENTREF` | int |  | Non-deductible expense VAT cost center reference |
| `FUTMONTHBEGDATE_` | datetime |  | Future months start date |
| `ADDTAXVATACCREF` | int |  | Additional tax VAT GL account reference |
| `ADDTAXVATCENREF` | int |  | Additional tax VAT cost center reference |
| `ADDTAXREF` | int |  | Additional tax reference |
| `ADDTAXEFFECTKDV` | smallint |  | Additional tax affects the VAT base |
| `ADDTAXINLINENET` | smallint |  | Additional tax included in line net amount |
| `COSCNTREFINFL` | int |  | Cost of sales cost center reference (inflation accounting) |
| `PURCHACCREFINFL` | int |  | Purchase GL account reference (inflation accounting) |
| `PURCHCENTREFINFL` | int |  | Purchase cost center reference (inflation accounting) |
| `COSACCREFINFL` | int |  | Cost of sales GL account reference (inflation accounting) |
| `DIIBLINECODE` | varchar | 12 | Inward processing permit (DIIB) line code |
| `SOURCEINVNO` | varchar | 17 | Source invoice number |
| `SOURCEINVDATE` | datetime |  | Source invoice date |

System fields: `SITEID, ORGLOGICREF, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | LINETYPE = 0,1,5,6,7,9,10 |
| `PREVLINEREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `PRODORDERREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) |  |
| `SOURCEWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `SOURCEPOLNREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `DESTWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `DESTPOLNREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](#lg_xxx_xx_stfiche) |  |
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ORDTRANSREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROMREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) |  |
| `FADACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `FADCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `FARACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `FARCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `FAPLACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `FAPLCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `DREF` | [`LG_XXX_DISTTEMP`](16-uretim-tanimlari.md#lg_xxx_disttemp) |  |
| `POLINEREF` | [`LG_XXX_POLINE`](17-uretim-islemleri.md#lg_xxx_poline) |  |
| `PLNSTTRANSREF` | [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) |  |
| `CONDITIONREF` | [`LG_XXX_ASCOND`](06-satis-ve-fiyat.md#lg_xxx_ascond) |  |
| `DISTORDERREF` | [`LG_XXX_XX_DISTORD`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distord) | LINETYPE = 2, 3 |
| `DISTORDLINEREF` | [`LG_XXX_XX_DISTORDLINE`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distordline) | LINETYPE = 4, 11 |
| `DISTORDERREF` | [`LG_XXX_XX_DISTORD`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distord) |  |
| `PROMCLASITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DISTORDLINEREF` | [`LG_XXX_XX_DISTORDLINE`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distordline) |  |
| `CAMPAIGNREFS1` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS2` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS3` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS4` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS5` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `POINTCAMPREF` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CMPGLINEREF` | [`LG_XXX_CMPGNLINE`](06-satis-ve-fiyat.md#lg_xxx_cmpgnline) |  |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | LINETYPE = 8 |
| `COSTOFSALEACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PURCHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `COSTOFSALECNTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PURCHCENTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ADDTAXACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `ADDTAXCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `ADDTAXCOSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `COSTDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `COSTDIFFCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXIMWHFCREF` | [`LG_XXX_XX_EXIMWHFC`](23-dis-ticaret.md#lg_xxx_xx_eximwhfc) | * |
| `EXIMWHLNREF` | [`LG_XXX_XX_EXIMWHTRANS`](23-dis-ticaret.md#lg_xxx_xx_eximwhtrans) | * |
| `EXIMFILEREF` | [`LG_XXX_XX_INVEXIMINFO`](23-dis-ticaret.md#lg_xxx_xx_inveximinfo) | * |
| `PRCLISTREF` | [`LG_XXX_PRCLIST`](06-satis-ve-fiyat.md#lg_xxx_prclist) | * |
| `EXADDTAXAREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `EXADDTAXCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `OTHRADDTAXAREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `OTHRADDTAXCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `REFLVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `REFLVATOTHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `REFLACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `REFLOTHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CAMPPAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `OFFTRANSREF` | [`LG_OFFTRNS`](27-crm.md#lg_offtrns) | * |
| `KKEGACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `MNTORDERFREF` | [`LG_XXX_MNTORDERFICHE`](21-bakim.md#lg_xxx_mntorderfiche) | * |
| `KKEGVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](25-vergi-ve-beyanname.md#lg_xxx_addtax) | * |

## LG_XXX_XX_STINVTOT

Daily warehouse totals of materials

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STOCKREF` | int |  | Material card reference |
| `INVENNO` | smallint |  | Warehouse number (-1: all warehouses) |
| `DATE_` | datetime |  | Date (cumulative total) |
| `PLNPRODIN` | float |  | Planned (receipts from production) |
| `PLNPRODOUT` | float |  | Planned consumption/scrap |
| `PLNOTHERIN` | float |  | Planned (other receipts) |
| `PLNOTHEROUT` | float |  | Planned (other issues) |
| `PLNWHOUSEIN` | float |  | Planned (receipts from warehouse) |
| `PLNWHOUSEOUT` | float |  | Planned (issues from warehouse) |
| `TEMPIN` | float |  | Consignment receipts |
| `TEMPOUT` | float |  | Consignment issues |
| `RESERVED` | float |  | Reserved quantity |
| `ACTPORDER` | float |  | Purchase orders placed |
| `RECEIVED` | float |  | Purchase orders received |
| `ACTPRODIN` | float |  | Actual receipts from production |
| `ACTOTHERIN` | float |  | Actual other receipts |
| `ACTSORDER` | float |  | Sales orders received |
| `SHIPPED` | float |  | Sales orders shipped |
| `ACTWASTE` | float |  | Actual consumption/scrap |
| `ACTOTHEROUT` | float |  | Actual other issues |
| `TRANSFERRED` | float |  | Opening balance amount |
| `AVGVALUE` | float |  | Average value |
| `AVGCURRVAL` | float |  | Average value (reporting currency) |
| `PURAMNT` | float |  | Purchase quantity |
| `PURCASH` | float |  | Purchase amount |
| `PURCURR` | float |  | Purchase amount (RC) |
| `SALAMNT` | float |  | Sales quantity |
| `SALCASH` | float |  | Sales amount |
| `SALCURR` | float |  | Sales amount (RC) |
| `LASTTRDATE` | datetime |  | Last transaction date |
| `ONHAND` | float |  | On hand |
| `ACTWHOUSEIN` | float |  | Actual warehouse receipts |
| `ACTWHOUSEOUT` | float |  | Actual warehouse issues |
| `COUNTADD` | float |  | Count surplus |
| `COUNTDEC` | float |  | Count shortage |
| `DISTRESERVED` | float |  | Distribution reserved quantity |
| `ONVEHICLE` | float |  | In distribution |
| `VARIANTREF` | int |  | Variant reference |
| `INVENCOSTGRP` | smallint |  | Warehouse cost group |

System fields: `SITEID, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_STINVENS

Monthly purchase/sales totals of materials

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STOCKREF` | int |  | Material reference ITEMS |
| `INVENNO` | smallint |  | Warehouse number |
| `MONTH_` | smallint |  | Month |
| `SALES_AMOUNT` | float |  | Sales quantity |
| `SALES_CASHAMNT` | float |  | Sales amount |
| `SALES_CURRAMNT` | float |  | Sales amount (RC) |
| `PURCHASES_AMOUNT` | float |  | Purchase quantity |
| `PURCHASES_CASHAMNT` | float |  | Purchase amount |
| `PURCHASES_CURRAMNT` | float |  | Purchase amount (RC) |
| `YEAR_` | smallint |  | Year |
| `SALES_VATAMNT` | float |  | Sales VAT amount |
| `SALES_DISCAMNT` | float |  | Sales discount amount |
| `PURCHASES_VATAMNT` | float |  | Purchase VAT amount |
| `PURCHASES_DISCAMNT` | float |  | Purchase discount amount |
| `PURCHASES_RETAMNT` | float |  | Purchase return amount |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_GNTOTST

General totals of materials by warehouse

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STOCKREF` | int |  | Material card reference |
| `INVENNO` | smallint |  | Warehouse number (-1: all warehouses) |
| `PLNPRODIN` | float |  | Planned (receipts from production) |
| `PLNPRODOUT` | float |  | Planned consumption/scrap |
| `PLNOTHERIN` | float |  | Planned (other receipts) |
| `PLNOTHEROUT` | float |  | Planned (other issues) |
| `PLNWHOUSEIN` | float |  | Planned (receipts from warehouse) |
| `PLNWHOUSEOUT` | float |  | Planned (issues from warehouse) |
| `TEMPIN` | float |  | Consignment receipts |
| `TEMPOUT` | float |  | Consignment issues |
| `RESERVED` | float |  | Reserved quantity |
| `ACTPORDER` | float |  | Purchase orders placed |
| `RECEIVED` | float |  | Purchase orders received |
| `ACTPRODIN` | float |  | Actual receipts from production |
| `ACTOTHERIN` | float |  | Actual other receipts |
| `ACTSORDER` | float |  | Sales orders received |
| `SHIPPED` | float |  | Sales orders shipped |
| `ACTWASTE` | float |  | Actual consumption/scrap |
| `ACTOTHEROUT` | float |  | Actual other issues |
| `TRANSFERRED` | float |  | Opening balance amount |
| `AVGVALUE` | float |  | Average value |
| `AVGCURRVAL` | float |  | Average value (reporting currency) |
| `PURAMNT` | float |  | Purchase quantity |
| `PURCASH` | float |  | Purchase amount |
| `PURCURR` | float |  | Purchase amount (RC) |
| `SALAMNT` | float |  | Sales quantity |
| `SALCASH` | float |  | Sales amount |
| `SALCURR` | float |  | Sales amount (RC) |
| `LASTTRDATE` | datetime |  | Last transaction date |
| `ONHAND` | float |  | On hand |
| `ACTWHOUSEIN` | float |  | Actual warehouse receipts |
| `ACTWHOUSEOUT` | float |  | Actual warehouse issues |
| `COUNTADD` | float |  | Count surplus |
| `COUNTDEC` | float |  | Count shortage |
| `DISTRESERVED` | float |  | Distribution reserved quantity |
| `ONVEHICLE` | float |  | In distribution |
| `VARIANTREF` | int |  | Variant reference |
| `PLNRSRVPRODIN` | float |  | Planned reservation (receipt from production) * |
| `PLNRSRVPRODOUT` | float |  | Planned reservation (issue to production) * |
| `PLNRSRVWHOUSEIN` | float |  | Planned reservation (warehouse receipt) * |
| `PLNRSRVWHOUSEOUT` | float |  | Planned reservation (warehouse issue) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_SERILOTN

Serial and lot number definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference |
| `SLTYPE` | smallint |  | Lot/serial type (1: Serial; 2: Lot) |
| `CODE` | varchar | 25 | Lot/serial code |
| `NAME` | varchar | 51 | Lot/serial description |
| `STATE` | smallint |  | Status |
| `WFSTATUS` | int |  | Not in use |
| `ORGLOGOID` | varchar | 25 | Data center |
| `VARIANTREF` | int |  | Variant reference |
| `GROUPLOTNO` | varchar | 101 | Group lot number |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_SLTRANS

Serial/lot and storage location transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STFICHEREF` | int |  | Material slip reference |
| `STTRANSREF` | int |  | Material transaction reference |
| `INTRANSREF` | int |  | Receipt material transaction reference |
| `INSLTRANSREF` | int |  | Receipt lot/serial/storage location transaction reference |
| `INSLAMOUNT` | float |  | Quantity (receipt transaction unit) |
| `LINENR` | smallint |  | Line number |
| `ITEMREF` | int |  | Material card reference |
| `DATE_` | datetime |  | Date |
| `IOCODE` | smallint |  | Input/output code (1: Input; 2: Input from warehouse; 3: Output from warehouse; 4: Output) |
| `INVENNO` | smallint |  | Warehouse number |
| `FICHETYPE` | smallint |  | Linked slip type |
| `SLTYPE` | smallint |  | Lot/serial type (1: Lot; 2: Serial) |
| `SLREF` | int |  | Lot/serial record reference |
| `LOCREF` | int |  | Storage location record reference |
| `MAINAMOUNT` | float |  | Quantity (main unit) |
| `UOMREF` | int |  | Unit reference |
| `AMOUNT` | float |  | Quantity (line unit) |
| `REMAMOUNT` | float |  | Remaining quantity in main unit |
| `REMLNUNITAMNT` | float |  | Remaining quantity in line unit |
| `UINFO1` | float |  | Conversion factor |
| `UINFO2` | float |  | Conversion factor |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) |
| `EXPDATE` | datetime |  | Expiration date |
| `RATESCORE` | smallint |  | Score |
| `CANCELLED` | smallint |  | Canceled |
| `OUTCOST` | float |  | Issue slip cost |
| `OUTCOSTCURR` | float |  | Issue slip cost in foreign currency |
| `DIFFPRCOST` | float |  | Price difference cost |
| `DIFFPRCOSTCURR` | float |  | Cost arising from the price difference (foreign currency) |
| `SERIQCOK` | smallint |  | Quality control result of the transaction (1: Conforming, 0: Nonconforming) |
| `LPRODSTAT` | smallint |  | Status (0: Actual, 1: Planned) |
| `SOURCETYPE` | smallint |  | Source type (0: Warehouse, 1: Workstation) |
| `SOURCEWSREF` | int |  | Source workstation reference |
| `WFSTATUS` | int |  | Not in use |
| `DISTORDREF` | int |  | Distribution order reference |
| `DISTORDLNREF` | int |  | Distribution order line reference |
| `INDORDSLTRNREF` | int |  | Lot/serial transaction reference in distribution |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 |
| `ATAXPRCOST` | float |  | Additional tax cost |
| `ATAXPRCOSTCURR` | float |  | Additional tax cost (reporting currency) |
| `INFIDX` | float |  | Inflation index |
| `ORGLOGOID` | varchar | 25 | Data center |
| `LINEEXP` | varchar | 31 | Line description |
| `EXIMFCTYPE` | smallint |  | Import/export slip type |
| `EXIMFILEREF` | int |  | INVEXIMINFO reference |
| `EXIMPROCNR` | smallint |  | Import/export transaction order |
| `MAINSLLNREF` | int |  | Lot/serial transactions |
| `MADEOFSHRED` | smallint |  | Created by splitting (0: No; 1: Yes) |
| `STATUS` | smallint |  | Status |
| `VARIANTREF` | int |  | Variant reference |
| `GRPBEGCODE` | varchar | 101 | Group start code |
| `GRPENDCODE` | varchar | 101 | Group end code |
| `OUTCOSTUFRS` | float |  | Issue cost (IFRS) |
| `OUTCOSTCURRUFRS` | float |  | Outgoing cost (reporting currency, IFRS) |
| `DIFFPRCOSTUFRS` | float |  | Price difference cost (IFRS) |
| `DIFFPRCOSTCURRUFRS` | float |  | Price difference cost (reporting currency, IFRS) |
| `INFIDXUFRS` | float |  | IFRS inflation index |
| `PRDORDREF` | int |  | Production order reference |
| `NOTSHIPPED` | smallint |  | Not shipped |
| `SPECODE` | varchar | 17 | Special code |
| `SPECODE2` | varchar | 41 | Special code 2 |
| `TIBBICIHAZURTDATE` | datetime |  | Medical device production date |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](#lg_xxx_xx_stfiche) |  |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) |  |
| `INTRANSREF` | [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) |  |
| `INSLTRANSREF` | [`LG_XXX_XX_SLTRANS`](#lg_xxx_xx_sltrans) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `SLREF` | [`LG_XXX_XX_SERILOTN`](#lg_xxx_xx_serilotn) |  |
| `LOCREF` | [`LG_XXX_LOCATION`](#lg_xxx_location) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `SOURCEWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `DISTORDREF` | [`LG_XXX_XX_DISTORD`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distord) |  |
| `DISTORDLNREF` | [`LG_XXX_XX_DISTORDLINE`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distordline) |  |
| `EXIMFILEREF` | [`LG_XXX_XX_INVEXIMINFO`](23-dis-ticaret.md#lg_xxx_xx_inveximinfo) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_INVDEF

Warehouse-level parameters of the material (minimum, maximum, safety stock)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `INVENNO` | smallint |  | Warehouse number |
| `ITEMREF` | int |  | Material card reference |
| `MINLEVEL` | float |  | Minimum stock level |
| `MAXLEVEL` | float |  | Maximum stock level |
| `SAFELEVEL` | float |  | Safety stock level |
| `LOCATIONREF` | int |  | Default storage location reference |
| `PERCLOSEDATE` | datetime |  | Period closing date |
| `ABCCODE` | smallint |  | ABC code |
| `MINLEVELCTRL` | smallint |  | Minimum stock level control (0: None, 1: Warn the user, 2: Stop the transaction) |
| `MAXLEVELCTRL` | smallint |  | Maximum stock level control (0: None, 1: Warn the user, 2: Stop the transaction) |
| `SAFELEVELCTRL` | smallint |  | Safety stock level control (0: None, 1: Warn the user, 2: Stop the transaction) |
| `NEGLEVELCTRL` | smallint |  | Negative stock level control (0: None, 1: Warn the user, 2: Stop the transaction) |
| `IOCTRL` | smallint |  | Receipt/issue control |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `LOCATIONREF` | [`LG_XXX_LOCATION`](#lg_xxx_location) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_LOCATION

Storage location definitions within a warehouse

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `INVENNR` | smallint |  | Warehouse number |
| `CODE` | varchar | 25 | Storage location code |
| `NAME` | varchar | 51 | Storage location description |
| `WIDTH` | float |  | Shelf width |
| `LENGTH` | float |  | Shelf length |
| `HEIGHT` | float |  | Shelf height |
| `WIDTHREF` | int |  | Width unit reference |
| `LENGTHREF` | int |  | Length unit reference |
| `HEIGHTREF` | int |  | Height unit reference |
| `MINLEVEL` | float |  | Shelf minimum level |
| `MAXLEVEL` | float |  | Maximum level (shelf) |
| `SHELFTYPE` | smallint |  | Shelf type classes |
| `CONTENTTYPE` | smallint |  | Shelf content (line) type |
| `PRIORITY` | smallint |  | Priority for materials of the same type |
| `USETREF` | int |  | Unit set reference |
| `UOMREF` | int |  | Unit reference |
| `ISEUROPALETTE` | smallint |  | Shelf contents EUROPALETTE |
| `WFSTATUS` | int |  | Not in use |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIDTHREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `LENGTHREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `HEIGHTREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

## LG_XXX_LOCATIONSFOR

Storage location/warehouse definitions linked to records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `MODULENR` | smallint |  | Module number |
| `PARENTREF` | int |  | Parent record reference |
| `TYP` | smallint |  | Type |
| `NR` | smallint |  | Number |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_ITEMSUBS

Alternative (substitute) materials

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `MAINITEMREF` | int |  | Main material reference |
| `SUBITEMREF` | int |  | Alternative material reference |
| `LINENO_` | smallint |  | Line number |
| `PRIORITY` | smallint |  | Priority |
| `CONVFACT1` | float |  | Coefficient 1 |
| `CONVFACT2` | float |  | Coefficient 2 |
| `MAXQUANTITY` | float |  | Maximum quantity |
| `MINQUANTITY` | float |  | Minimum quantity |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `MAINVRNTREF` | int |  | Main variant reference |
| `SUBVRNTREF` | int |  | Alternative variant reference |
| `SOURCEINDEX` | smallint |  | Warehouse number |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MAINITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |

## LG_XXX_ITMCLSAS

Links between materials and material classes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PARENTREF` | int |  | Parent material class reference |
| `CHILDREF` | int |  | Child material / material class card reference |
| `UPLEVEL` | smallint |  | Assignment (link) level |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARENTREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `CHILDREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |

## LG_XXX_STCOMPLN

Mixed package lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STCREF` | int |  | Material card reference |
| `AMNT` | float |  | Amount |
| `PRICE` | float |  | Price |
| `PERC` | float |  | Percentage |
| `MAINCREF` | int |  | Mixed package card |
| `LINENO_` | smallint |  | Line number |
| `LOSTFACTOR` | float |  | Scrap factor |
| `SOURCEINDEX` | smallint |  | Source warehouse number |
| `UOMREF` | int |  | Unit set logical reference |
| `CARDTYPE` | smallint |  | Card type |
| `DEPARTMENT` | smallint |  | Department number |
| `VRNTREF` | int |  | Variant reference |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `UINFO7` | float |  | Dimension factor |
| `UINFO6` | float |  | Dimension factor |
| `UINFO8` | float |  | Dimension factor |
| `UINFO5` | float |  | Dimension factor |
| `UINFO4` | float |  | Dimension factor |
| `UINFO3` | float |  | Dimension factor |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 |
| `UINFO1` | float |  | Conversion factor |
| `UINFO2` | float |  | Conversion factor |
| `ALTITEMUSE` | smallint |  | Use of alternative materials |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STCREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `MAINCREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## LG_XXX_CHARCODE

Material characteristic codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Characteristic code |
| `NAME` | varchar | 51 | Characteristic description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `APPROVED` | smallint |  | Approval status |
| `ACTIVE` | smallint |  | 0: In use, 1: Not in use |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `WFSTATUS` | int |  | Not in use |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS, GUID`

## LG_XXX_CHARVAL

Values that material characteristics can take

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
| `CHARCODEREF` | [`LG_XXX_CHARCODE`](#lg_xxx_charcode) | * |

## LG_XXX_CHARASGN

Characteristics assigned to the material

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference |
| `CHARCODEREF` | int |  | Material characteristic code reference |
| `CHARVALREF` | int |  | Material characteristic value reference |
| `LINENR` | smallint |  | Line number |
| `MATRIXLOC` | smallint |  | Position in the matrix (0: Row; 1: Column) |
| `PRIORITY` | smallint |  | Priority |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `CHARCODEREF` | [`LG_XXX_CHARCODE`](#lg_xxx_charcode) |  |
| `CHARVALREF` | [`LG_XXX_CHARVAL`](#lg_xxx_charval) |  |

## LG_XXX_SELCHVAL

Characteristic values assigned to the material

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CHARASGNREF` | int |  | Characteristic assignment reference |
| `CHARVALREF` | int |  | Characteristic value reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CHARASGNREF` | [`LG_XXX_CHARASGN`](#lg_xxx_charasgn) |  |
| `CHARVALREF` | [`LG_XXX_CHARVAL`](#lg_xxx_charval) |  |

## LG_XXX_CHARSET

Characteristic sets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `TEXTINC` | smallint |  | Has a detailed description |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_CHARSETASGN

Characteristics in a characteristic set

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CHARSETREF` | int |  | Characteristic set reference |
| `CHARCODEREF` | int |  | Characteristic code reference |
| `LINENR` | smallint |  | Line number |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CHARSETREF` | [`LG_XXX_CHARSET`](#lg_xxx_charset) | * |
| `CHARCODEREF` | [`LG_XXX_CHARCODE`](#lg_xxx_charcode) | * |

## LG_XXX_ITEMCATEGORY

Material categories

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `WEBUSAGE` | smallint |  | Web usage * |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |
| `TEXTINC` | smallint |  | Has a detailed description |
| `IMAGEINC` | smallint |  | Has an image |
| `WFSTATUS` | int |  | Workflow status |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_ITEMCATEGORYLINE

Materials linked to a category

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMCATEGORYREF` | int |  | Material category reference |
| `ITEMREF` | int |  | Material card reference |
| `LINENO_` | smallint |  | Line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |

## LG_XXX_ITEMOBTAINLIMIT

Material supply limits *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `OBTAINTYPE` | smallint |  | Supply type * |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `OBTAINLIMIT` | float |  | Supply limit * |

## LG_XXX_ITMLVLTMP

Stock level templates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `DEFINITION_` | varchar |  | Description |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `BRANCH` | smallint |  | Division |
| `FACTORY` | smallint |  | Factory |
| `DEPARTMENT` | smallint |  | Department |
| `WAREHOUSE` | smallint |  | Warehouse |
| `TEXTINC` | smallint |  | Has a detailed description |
| `WFSTATUS` | int |  | Workflow status |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_ITMLVLTMPLN

Stock level template lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITMLVLTMPREF` | int |  | Stock level template reference |
| `LINENO_` | smallint |  | Line number |
| `WAREHOUSE` | smallint |  | Warehouse |
| `LINETYPE` | smallint |  | Line type |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `VCODE` | varchar |  | Variant code * |
| `VNAME` | varchar |  | Variant name * |
| `EXCEPTION_` | smallint |  | Exception * |
| `MINDAYS` | smallint |  | Minimum days |
| `MAXDAYS` | smallint |  | Maximum days |
| `PROCUREDAYS` | smallint |  | Procurement days |
| `PERIOD` | smallint |  | Period |
| `ORDERCOEF` | float |  | Order coefficient * |
| `WFSTATUS` | int |  | Workflow status |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_MARK

Brand definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar | 25 | Brand code |
| `DESCR` | varchar | 51 | Brand description |
| `SPECODE` | varchar | 11 | Brand special code |
| `CYPHCODE` | varchar | 11 | Brand authorization code |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

## LG_XXX_MARKET

Retail store data of the material (scale, aisle, VAT department)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ITEMREF` | int |  | Material card reference |
| `SCALES` | smallint |  | Scale * |
| `SCALENR` | smallint |  | Scale number * |
| `KDVDEPNR` | smallint |  | VAT department number * |
| `REYONCODE` | varchar |  | Aisle code |
| `ORGLOGICALREF` | int |  | Original record reference |
| `SUBSGOODCODE` | varchar |  | Substitute good code * |

System fields: `SITEID, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |

## LG_XXX_WHLIST

Warehouse lists

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TYP` | smallint |  | Warehouse list type (1: Supply warehouses; 2: MPS warehouses) |
| `WHLIST1` | varchar | 251 | Warehouse list 1 |
| `WHLIST2` | varchar | 251 | Warehouse list 2 |
| `WHLIST3` | varchar | 251 | Warehouse list 3 |
| `WHLIST4` | varchar | 251 | Warehouse list 4 |
| `WHLIST5` | varchar | 251 | Listed warehouse 5 |
| `WHLIST6` | varchar | 251 | Listed warehouse 6 |
| `WHLIST7` | varchar | 251 | Listed warehouse 7 |
| `WHLIST8` | varchar | 251 | Listed warehouse 8 |
| `WHLIST9 … WHLIST40` | varchar |  | Listed warehouse (32 fields) |

## LG_XXX_AUTOCTEMPLATE

Automatic code generation templates *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TYP` | smallint |  | Type |
| `ITEMREF` | int |  | Material card reference |
| `INCREMENT_` | smallint |  | Increment |
| `CHARREF` | int |  | Characteristic reference * |
| `LENGTH` | smallint |  | Length |
| `SSTART` | varchar |  | Start position * |
| `SEND` | varchar |  | End position * |
| `CHARVALREF` | int |  | Characteristic value reference |
| `CHARABBREV` | varchar |  | Characteristic abbreviation * |
| `LINENR` | smallint |  | Line number |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |

## LG_XXX_XX_QPRODUCT

Quick production slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar | 17 | Slip number |
| `DATE_` | datetime |  | Date |
| `FTIME` | int |  | Time |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `ITEMREF` | int |  | Material reference |
| `UOMREF` | int |  | Unit set logical reference |
| `USETREF` | int |  | Unit set logical reference |
| `UINFO1 … UINFO8` | float |  | Conversion factor (8 fields) |
| `ORDERREF` | int |  | Order slip logical reference |
| `AMOUNT` | float |  | Amount |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `WFSTATUS` | int |  | Not in use |
| `PRODTYPE` | smallint |  | Product type (1: Product; 2: Splitting) |
| `LOSTFACTOR` | float |  | Scrap factor |
| `PROJECTREF` | int |  | Project reference |
| `DEPARTMENT` | smallint |  | Department |
| `CALCOPTION` | smallint |  | Calculation option * |
| `APPROVE` | smallint |  | Lock/approval status |
| `APPROVEDATE` | datetime |  | Lock/approval date |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `PRINTCNT` | smallint |  | Print count |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `CREATEWHFICHE` | smallint |  | Create warehouse transfer slip * |
| `GENEXP1` | varchar |  | General description 1 |
| `GENEXP2` | varchar |  | General description 2 |
| `GENEXP3` | varchar |  | General description 3 |
| `GENEXP4` | varchar |  | General description 4 |
| `GENEXP5` | varchar |  | General description 5 |
| `GENEXP6` | varchar |  | General description 6 |
| `PRINTDATE` | datetime |  | Print date |
| `STATUS` | smallint |  | Status |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USETREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `ORDERREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## LG_XXX_XX_QPRODLINE

Quick production slip lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STCREF` | int |  | Material reference |
| `AMNT` | float |  | Quantity |
| `PRICE` | float |  | Price |
| `PERC` | float |  | Percentage |
| `MAINCREF` | int |  | Mixed package card |
| `LINENO_` | smallint |  | Line number |
| `LOSTFACTOR` | float |  | Scrap factor |
| `SOURCEINDEX` | smallint |  | Warehouse number |
| `UOMREF` | int |  | Unit reference |
| `CARDTYPE` | smallint |  | Card type |
| `DEPARTMENT` | smallint |  | Department |
| `QPROFCREF` | int |  | Quick production slip reference * |
| `VRNTREF` | int |  | Variant reference |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `COMPTYPE` | smallint |  | Component type * |
| `ALTITEMUSE` | smallint |  | Use of alternative materials |
| `UINFO1` | float |  | Unit conversion factor 1 |
| `UINFO2` | float |  | Unit conversion factor 2 |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) |
| `GROSSUINFO1` | float |  | Gross conversion factor 1 |
| `GROSSUINFO2` | float |  | Gross conversion factor 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## LG_XXX_XX_PACKAGEFICHE

Packing/parcel slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar | 17 | Packing slip no. |
| `DATE_` | datetime |  | Packing slip date |
| `TIME_` | int |  | Packing slip (time) |
| `USERNO` | smallint |  | Packing slip user no. |
| `SPECODE` | varchar | 11 | Packing slip special code |
| `EXPLAIN` | varchar | 51 | Packing slip description |
| `GROSSWEIGHT` | float |  | Gross weight (whole slip) |
| `NETWEIGHT` | float |  | Net weight (whole slip) |
| `CYPHCODE` | varchar | 11 | Packing slip authorization code |
| `BRANCHNO` | smallint |  | Packing slip division no. |
| `DEPARTMENTNO` | smallint |  | Packing slip department no. |
| `FACTORYNO` | smallint |  | Packing slip factory no. |
| `INVENNO` | smallint |  | Packing slip warehouse no. |
| `GROSSWEIGHTREF` | int |  | Gross weight unit reference |
| `NETWEIGHTREF` | int |  | Unit set logical reference |
| `COMPINGREDPACK` | smallint |  | Mixed package contents will be packed |
| `PRINTCNT` | smallint |  | Print count |
| `PRINTDATE` | datetime |  | Print date |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_XX_PACKAGEFCLN

Packing slip lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PACKFICHEREF` | int |  | Packing slip logical reference |
| `DATE_` | datetime |  | Date |
| `TIME_` | int |  | Packing slip line (time) |
| `PARENTPACKLNREF` | int |  | Packing slip line logical reference |
| `INGREDIENTTYPE` | smallint |  | Packing slip content type (1: Package, 2: Material) |
| `INGREDIENTREF` | int |  | Material reference |
| `AMOUNT` | float |  | Amount |
| `LINEBARCODE` | varchar | 17 | Package barcode |
| `PACKAGENUMBER` | varchar | 51 | Package number |
| `LINENO_` | smallint |  | Line number |
| `LINEINDEX` | smallint |  | Package level |
| `PACKUINFO1` | float |  | Net weight (package) |
| `PACKUINFO2` | float |  | Gross weight (package) |
| `PACKUINFO3` | float |  | Net volume (package) |
| `PACKUINFO4` | float |  | Gross volume (package) |
| `PACKUINFO5` | float |  | Package unit information 5 * |
| `PACKUINFO6` | float |  | Package unit information 6 * |
| `PACKUINFO7` | float |  | Package unit information 7 * |
| `PACKUINFO8` | float |  | Package unit information 8 * |
| `UOMREF` | int |  | Unit set logical reference |
| `FILLEDRATE` | float |  | Package fill rate |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_PACKAGEASGN

Matching of packages with slips and transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `PACKFICHEREF` | int |  | Packing slip logical reference |
| `PACKLNREF` | int |  | Packing slip line logical reference |
| `PARENTPACKLNREF` | int |  | Packing slip line logical reference |
| `ITEMREF` | int |  | Material reference |
| `UOMREF` | int |  | Unit set logical reference |
| `ASGNFICHETYPE` | smallint |  | Related slip type (1: Order; 2: Delivery note) |
| `ASGNFICHEREF` | int |  | Assigned slip reference (1: Order; 2: Delivery note) |
| `ASGNTRANSREF` | int |  | Assigned transaction reference (1: Order; 2: Delivery note) |
| `AMOUNT` | float |  | Amount |
| `ASGNSLTRANREF` | int |  | SLTRANS LOGICALREF |
| `MAINITEMLNREF` | int |  | Packing slip line logical reference |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PACKFICHEREF` | [`LG_XXX_XX_PACKAGEFICHE`](#lg_xxx_xx_packagefiche) |  |
| `PACKLNREF` | [`LG_XXX_XX_PACKAGEFCLN`](#lg_xxx_xx_packagefcln) |  |
| `PARENTPACKLNREF` | [`LG_XXX_XX_PACKAGEFCLN`](#lg_xxx_xx_packagefcln) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `ASGNFICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `ASGNFICHEREF` | [`LG_XXX_XX_STFICHE`](#lg_xxx_xx_stfiche) |  |
| `ASGNTRANSREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `ASGNTRANSREF` | [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) |  |
| `ASGNSLTRANREF` | [`LG_XXX_XX_SLTRANS`](#lg_xxx_xx_sltrans) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_INVENVAL

Inventory valuation slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar |  | Slip number |
| `CALCDATE` | datetime |  | Calculation date |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |
| `COSTMETHOD` | smallint |  | Costing method |
| `VALUEDEC` | float |  | Value decrease * |
| `VALUEINC` | float |  | Value increase * |
| `DEBITACCREF` | int |  | Debit account reference * |
| `CREDITACCREF` | int |  | Credit account reference * |
| `CROSSACCREF` | int |  | Offset account reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

## LG_XXX_XX_INVENVALLN

Inventory valuation lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BATCHREF` | int |  | Valuation slip reference * |
| `LINENR` | smallint |  | Line number |
| `ITEMREF` | int |  | Material card reference |
| `VARIANTREF` | int |  | Variant reference |
| `UOMREF` | int |  | Unit reference |
| `USREF` | int |  | Unit set reference |
| `UINFO1` | float |  | Unit conversion factor 1 |
| `UINFO2` | float |  | Unit conversion factor 2 |
| `UINFO3 … UINFO8` | float |  | Dimension coefficient (6 fields) |
| `INVTURNOVER` | float |  | Stock turnover rate * |
| `INVENAMOUNT` | float |  | Inventory quantity * |
| `INVENPRICE` | float |  | Inventory price * |
| `INVENTOTAL` | float |  | Inventory amount * |
| `SALESPRICE` | float |  | Sales price |
| `LASTSPRICE` | float |  | Last sales price * |
| `FIFOCOST` | float |  | FIFO cost |
| `LIFOCOST` | float |  | LIFO cost |
| `USERPRICE` | float |  | User price * |
| `VALUETOTAL` | float |  | Value total * |
| `VALUEDEC` | float |  | Value decrease * |
| `VALUEINC` | float |  | Value increase * |
| `DEBITACCREF` | int |  | Debit account reference * |
| `CREDITACCREF` | int |  | Credit account reference * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |

## LG_XXX_XX_STLNIOPEGGING

Matching of receipt and issue transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STOCKREF` | int |  | Material card reference |
| `OUTSTTRREF` | int |  | Issue transaction reference * |
| `OUTSTFCREF` | int |  | Issue slip reference * |
| `OUTSTTRDATE` | datetime |  | Issue transaction date * |
| `INSTTRREF` | int |  | Receipt transaction reference * |
| `INSTFCREF` | int |  | Receipt slip reference * |
| `INSTTRDATE` | datetime |  | Receipt transaction date * |
| `LINENR` | smallint |  | Line number |
| `AMOUNT` | float |  | Quantity/amount |
| `VARIANTREF` | int |  | Variant reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

## LG_XXX_XX_STFEXCH

Material slip totals in the additional currency *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHEREF` | int |  | Slip reference |
| `ADDDISCOUNTSX` | float |  | Additional discounts applied to the line (additional currency) * |
| `TOTALDISCOUNTSX` | float |  | Total discounts (additional currency) * |
| `TOTALDISCOUNTEDX` | float |  | Line total of discounts (additional currency) * |
| `ADDEXPENSESX` | float |  | Additional expenses applied to the line (additional currency) * |
| `TOTALEXPENSESX` | float |  | Total expenses (additional currency) * |
| `DISTEXPENSEX` | float |  | Cost to be distributed to materials (additional currency) * |
| `TOTALDEPOZITOX` | float |  | Total deposit (additional currency) * |
| `TOTALPROMOTIONSX` | float |  | Total promotions (additional currency) * |
| `VATINCGROSSX` | float |  | Amount including VAT (additional currency) * |
| `TOTALVATX` | float |  | Total VAT (additional currency) * |
| `GROSSTOTALX` | float |  | Total (additional currency) * |
| `TOTALADDTAXX` | float |  | Additional tax total (additional currency) * |
| `TOTALEXADDTAXX` | float |  | Exempt additional tax total (additional currency) * |
| `BAGKURX` | float |  | "Bağ-Kur" (social security for the self-employed) deduction (additional currency) * |
| `STOPAJX` | float |  | Withholding tax (additional currency) * |
| `SSDFX` | float |  | SSDF (Defense Industry Support Fund) deduction (additional currency) * |
| `BORSAX` | float |  | Commodity exchange deduction (additional currency) * |
| `KOMISYONX` | float |  | Commission (additional currency) * |
| `KOMKDVX` | float |  | Commission VAT (additional currency) * |
| `EK1X` | float |  | Additional deduction 1 (additional currency) * |
| `EK2X` | float |  | Additional deduction 2 (additional currency) * |
| `EK3X` | float |  | Additional deduction 3 (additional currency) * |
| `EK4X` | float |  | Additional deduction 4 (additional currency) * |
| `EK5X` | float |  | Additional deduction 5 (additional currency) * |
| `TOTALSERVICESX` | float |  | Service total (additional currency) * |
| `ADDEXPENSESVATX` | float |  | Additional expense VAT (additional currency) * |
| `TOTALEXPENSESVATX` | float |  | Total expense VAT (additional currency) * |

## LG_XXX_XX_STLINEEXCH

Material transaction amounts in the additional currency *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TRANSREF` | int |  | Transaction reference |
| `PRICEX` | float |  | Unit price (additional currency) * |
| `TOTALX` | float |  | Total (additional currency) * |
| `DISTCOSTX` | float |  | Cost distributed to the line (additional currency) * |
| `DISTDISCX` | float |  | Discount distributed to the line (additional currency) * |
| `DISTEXPX` | float |  | Expense distributed to the line (additional currency) * |
| `DISTPROMX` | float |  | Promotion distributed to the line (additional currency) * |
| `VATAMNTX` | float |  | Net VAT amount (additional currency) * |
| `VATMATRAHX` | float |  | VAT base (additional currency) * |
| `LINENETX` | float |  | Net line total (additional currency) * |
| `DISTADDEXPX` | float |  | Additional expense distributed to the line (additional currency) * |
| `NETDISCAMNTX` | float |  | Net discount amount (additional currency) * |
| `VATCALCDIFFX` | float |  | VAT difference on the purchase invoice (additional currency) * |
| `EUVATAMOUNTX` | float |  | EU VAT amount (additional currency) * |
| `ADDTAXAMOUNTX` | float |  | Additional tax amount (additional currency) * |
| `ADDTAXCONVFACTX` | float |  | Additional tax conversion factor (additional currency) * |
| `ADDTAXDISCAMOUNTX` | float |  | Additional tax discount amount (additional currency) * |
| `EXADDTAXAMNTX` | float |  | Exempt additional tax amount (additional currency) * |
| `EXADDTAXCONVFX` | float |  | Exempt additional tax conversion factor (additional currency) * |
| `ADDTAXVATMATRAHX` | float |  | Additional tax VAT base (additional currency) * |
| `DISTEXPVATX` | float |  | Distributed expense VAT (additional currency) * |

## LG_XXX_XX_STFCEXTINF

Additional material slip information (Intrastat) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `STFCREF` | int |  | Material slip reference |
| `ARTDESGES` | varchar | 17 | Nature of trade |
| `VERKEHRSZ` | varchar | 17 | Mode of transport (Verkehrszweig) |
| `VERFAHREN` | varchar | 17 | Procedure (Verfahren, export/import) |

## LG_XXX_PTSNOTICE

Package transfer system (PTS) notifications *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DOCNUMBER` | varchar |  | Document number |
| `DOCDATE` | datetime |  | Document date |
| `GTIN` | varchar |  | GTIN number |
| `LOTNUMBER` | varchar |  | Lot number |
| `EXPIRATIONDATE` | datetime |  | Expiration date |
| `SERIALNUMBER` | varchar |  | Serial number |
| `PRODUCTIONDATE` | datetime |  | Production date |
| `STOCKREF` | int |  | Material reference |
| `READFLAG` | smallint |  | Read |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |

## LG_XXX_PERFTEST

Performance test records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACTIVE` | smallint |  | Usage status (0: In use, 1: Not in use) |
| `CARDTYPE` | smallint |  | Card type |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `STGRPCODE` | varchar |  | Material group code |
| `PRODUCERCODE` | varchar |  | Manufacturer code |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `CLASSTYPE` | smallint |  | Class type |
| `PURCHBRWS` | smallint |  | Purchasing usage |
| `SALESBRWS` | smallint |  | Sales and distribution usage |
| `MTRLBRWS` | smallint |  | Material management usage |
| `VAT` | float |  | KDV |
| `PAYMENTREF` | int |  | Payment plan reference |
| `TRACKTYPE` | smallint |  | Tracking method |
| `LOCTRACKING` | smallint |  | Storage location tracking |
| `TOOL` | smallint |  | Is a tool |
| `AUTOINCSL` | smallint |  | Automatic lot/serial number increment |
| `DIVLOTSIZE` | smallint |  | Divisible lot size |
| `SHELFLIFE` | float |  | Shelf life |
| `SHELFDATE` | smallint |  | Shelf life unit (0: Day, 1: Week, 2: Month, 3: Year) |
| `DOMINANTREFS1` | int |  | General information (parent material class reference) ITEMS |
| `DOMINANTREFS2` | int |  | Warehouse parameters (parent material class reference) ITEMS |
| `DOMINANTREFS3` | int |  | Factory parameters (parent material class reference) ITEMS |
| `DOMINANTREFS4` | int |  | Workstation parameters (parent material class reference) ITEMS |
| `DOMINANTREFS5` | int |  | Units (parent material class reference) ITEMS |
| `DOMINANTREFS6` | int |  | Prices (parent material class reference) ITEMS |
| `DOMINANTREFS7` | int |  | Tabular material class reference |
| `DOMINANTREFS8` | int |  | Customer/vendor links (parent material class reference) |
| `DOMINANTREFS9` | int |  | G/L account codes (parent material class reference) |
| `DOMINANTREFS10` | int |  | Quality control criteria sets (parent material class reference) |
| `DOMINANTREFS11` | int |  | BOM links (parent material class reference) |
| `DOMINANTREFS12` | int |  | Not in use |
| `IMAGEINC` | smallint |  | Has an image |
| `TEXTINC` | smallint |  | Has a detailed description |
| `DEPRTYPE` | smallint |  | Depreciation type |
| `DEPRRATE` | float |  | Depreciation rate |
| `DEPRDUR` | smallint |  | Depreciation period |
| `SALVAGEVAL` | float |  | Scrap value |
| `REVALFLAG` | smallint |  | Revaluation |
| `REVDEPRFLAG` | smallint |  | Revaluation depreciation |
| `PARTDEP` | smallint |  | Partial depreciation |
| `DEPRTYPE2` | smallint |  | National depreciation type |
| `DEPRRATE2` | float |  | National depreciation rate |
| `DEPRDUR2` | smallint |  | National depreciation period |
| `REVALFLAG2` | smallint |  | National revaluation |
| `REVDEPRFLAG2` | smallint |  | National revaluation depreciation |
| `PARTDEP2` | smallint |  | National partial depreciation |
| `APPROVED` | smallint |  | Approval status |
| `UNITSETREF` | int |  | Unit set reference |
| `QCCSETREF` | int |  | Quality control criteria set reference |
| `DISTAMOUNT` | float |  | Tabular material class distribution quantity |
| `UNIVID` | varchar |  | Universal product code |
| `DISTLOTUNITS` | smallint |  | Lot units can be split |
| `COMBLOTUNITS` | smallint |  | Lot units can be combined |
| `WFSTATUS` | int |  | Workflow status |
| `DISTPOINT` | float |  | Distribution point |
| `CAMPPOINT` | float |  | Campaign points |
| `CANUSEINTRNS` | smallint |  | Can be used in transactions |
| `ISONR` | varchar |  | Material ISO number |
| `GROUPNR` | varchar |  | Group number |
| `PRODCOUNTRY` | varchar |  | Country of production |
| `ADDTAXREF` | int |  | Additional tax reference |
| `QPRODAMNT` | float |  | Quick production quantity |
| `QPRODUOM` | int |  | Quick production unit |
| `QPRODSRCINDEX` | smallint |  | Quick production warehouse |
| `EXTACCESSFLAGS` | int |  | 1: Accessible in e-business, 2: Accessible at points of sale |
| `PACKET` | smallint |  | Package |
| `SALVAGEVAL2` | float |  | International scrap value |
| `SELLVAT` | float |  | Sales VAT rate |
| `RETURNVAT` | float |  | Return VAT rate |
| `LOGOID` | varchar |  | Logo ID |
| `LIDCONFIRMED` | smallint |  | Should the Logo ID be approved? (Yes / No) |
| `GTIPCODE` | varchar |  | GTIP code (Turkish customs tariff number) |
| `EXPCTGNO` | varchar |  | Export category number |
| `B2CCODE` | varchar |  | E-store code |
| `MARKREF` | int |  | Brand reference |
| `IMAGE2INC` | smallint |  | Has a second image |
| `AVRWHDURATION` | float |  | Time in stock |
| `EXTCARDFLAGS` | int |  | External card flags |
| `MINORDAMOUNT` | float |  | Minimum order |
| `FREIGHTPLACE` | varchar |  | Shipping origin |
| `FREIGHTTYPCODE1` | varchar |  | Shipping type 1 |
| `FREIGHTTYPCODE2` | varchar |  | Shipping type 2 |
| `FREIGHTTYPCODE3` | varchar |  | Shipping type 3 |
| `FREIGHTTYPCODE4` | varchar |  | Shipping type 4 |
| `FREIGHTTYPCODE5` | varchar |  | Shipping type 5 |
| `FREIGHTTYPCODE6` | varchar |  | Shipping type 6 |
| `FREIGHTTYPCODE7` | varchar |  | Shipping type 7 |
| `FREIGHTTYPCODE8` | varchar |  | Shipping type 8 |
| `FREIGHTTYPCODE9` | varchar |  | Shipping type 9 |
| `FREIGHTTYPCODE10` | varchar |  | Shipping type 10 |
| `STATECODE` | varchar |  | State code |
| `STATENAME` | varchar |  | State name |
| `EXPCATEGORY` | varchar |  | Export category |
| `LOSTFACTOR` | float |  | Scrap factor |
| `TEXTINCENG` | smallint |  | Contains a detailed description (English) |
| `EANBARCODE` | varchar |  | Product barcode (EAN) |
| `DEPRCLASSTYPE` | varchar |  | Depreciation class type |
| `WFLOWCRDREF` | int |  | Workflow card reference |
| `SELLPRVAT` | float |  | Retail sales VAT rate (%) |
| `RETURNPRVAT` | float |  | Retail sales return VAT rate (%) |
| `LOWLEVELCODES1 … LOWLEVELCODES10` | int |  | Low-level code * (10 fields) |
| `ORGLOGOID` | varchar |  | Source data center record |
| `QPRODDEPART` | smallint |  | Department (quick production slip) |
| `CANCONFIGURE` | smallint |  | Material variant can be selected |
| `CHARSETREF` | int |  | Characteristic set reference |
| `CANDEDUCT` | smallint |  | Apply VAT withholding |
| `CONSCODEREF` | int |  | Consulate code reference |
| `SPECODE2` | varchar |  | Special code 2 |
| `SPECODE3` | varchar |  | Special code 3 |
| `SPECODE4` | varchar |  | Special code 4 |
| `SPECODE5` | varchar |  | Special code 5 |
| `EXPENSE` | smallint |  | Fixed asset type (0: Fixed asset, 1: Fixed asset expense) |
| `ORIGIN` | varchar |  | Country of origin |
| `NAME2` | varchar |  | Description 2 |
| `COMPKDVUSE` | smallint |  | Apply the VAT rate to all mixed package lines |
| `USEDINPERIODS` | smallint |  | Used in other periods |
| `EXIMTAX1 … EXIMTAX5` | float |  | Foreign trade tax * (5 fields) |
| `PRODUCTLEVEL` | smallint |  | Production input level |
| `APPSPEVATMATRAH` | smallint |  | Apply special tax base |
| `NAME3` | varchar |  | Description 3 |
| `FACOSTKEYS` | smallint |  | Fixed asset additional cost (check box) |
| `KKLINESDISABLE` | smallint |  | Mixed package contents cannot be changed (check box) |
| `APPROVE` | smallint |  | Lock/approval status |
| `APPROVEDATE` | datetime |  | Lock/approval date |
| `GLOBALID` | varchar |  | Global identifier |
| `SALEDEDUCTPART1` | smallint |  | Numerator of the sales VAT withholding rate |
| `SALEDEDUCTPART2` | smallint |  | Denominator of the sales VAT withholding rate |
| `PURCDEDUCTPART1` | smallint |  | Numerator of the purchase VAT withholding rate |
| `PURCDEDUCTPART2` | smallint |  | Denominator of the purchase VAT withholding rate |
| `CATEGORYID` | varchar |  | Category code |
| `CATEGORYNAME` | varchar |  | Category name |
| `KEYWORD1 … KEYWORD5` | varchar |  | Keyword * (5 fields) |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `DEMANDMEETSORTFLD1 … DEMANDMEETSORTFLD5` | varchar |  | Demand fulfillment sort field * (5 fields) |
| `DEDUCTCODE` | varchar |  | VAT withholding code * |
| `PROJECTREF` | int |  | Project reference |
| `NAME4` | varchar |  | Description 4 * |
| `QPRODSUBAMNT` | float |  | Quick production sub-quantity * |
| `QPRODSUBUOM` | int |  | Quick production sub-unit * |
| `QPRODSUBSRCINDEX` | smallint |  | Quick production sub-warehouse * |
| `QPRODSUBDEPART` | smallint |  | Quick production sub-department * |
| `PORDAMNTTOLERANCE` | float |  | Purchase order quantity tolerance * |
| `SORDAMNTTOLERANCE` | float |  | Sales order quantity tolerance * |
| `MULTIADDTAX` | smallint |  | More than one additional tax * |
| `CPACODE` | varchar |  | CPA code * |
| `PUBLICCOUNTRYREF` | int |  | Country reference * |
| `FAUSEFULLIFECODE` | varchar |  | Fixed asset useful life code * |
| `FAUSEFULLIFECODE2` | varchar |  | Fixed asset useful life code 2 * |
| `MOLD` | smallint |  | Mold * |
| `MOLDLIFETRACKTYPE` | smallint |  | Mold life tracking type * |
| `MOLDUSAGELIFE` | float |  | Mold usage life * |
| `MOLDFACTOR` | smallint |  | Mold coefficient * |
| `MOLDMAINTNUMBER` | int |  | Mold maintenance count * |
| `MOLDMAINTLIFETYPE` | smallint |  | Mold maintenance life type * |
| `MOLDMAINTLIFE` | float |  | Mold maintenance life * |
| `MOLDLIFEASRATIO` | smallint |  | Mold life as a ratio * |
| `MOLDMAINTTYPE` | smallint |  | Mold maintenance type * |
| `MOLDMAINTBEGDATE` | datetime |  | Mold maintenance start date * |
| `MOLDMAINTPERIOD` | float |  | Mold maintenance interval * |
| `MOLDMAINTPERUNIT` | smallint |  | Mold maintenance interval unit * |
| `OBTAINTYPE` | smallint |  | Supply type * |
| `GAINTYPE` | smallint |  | Gain type * |
| `FORECASTCODE` | varchar |  | Forecast code * |
| `SALESLIMITQUANTITY` | float |  | Sales limit quantity * |
| `NODISCOUNT` | smallint |  | Discount not applied * |
| `LEVELCONTROL` | smallint |  | Level control * |
| `NOTIFYCRDREF` | int |  | Reference of the customer/vendor account to notify * |
| `UETDSTRANSPORTTYPE` | smallint |  | U-ETDS (Turkish electronic transport monitoring system) transport type * |
| `UETDSLOADTYPE` | varchar |  | U-ETDS load type * |
| `UETDSLOADTYPEDEF` | varchar |  | U-ETDS load type description * |
| `UETDSTRANSPORTMODE` | smallint |  | U-ETDS transport mode * |
| `UETDSUNCODE` | varchar |  | U-ETDS UN (dangerous goods) code * |
| `UETDSUNDEF` | varchar |  | U-ETDS UN code description * |
| `UETDSLOADUNIT` | varchar |  | U-ETDS load unit * |
| `TSENR` | varchar |  | TSE (Turkish Standards Institution) number * |
| `PAYERNAME` | varchar |  | Payer name * |
| `PAYERSUBTITLE` | varchar |  | Payer subtitle * |
| `PAYERBARCODE` | varchar |  | Payer barcode * |
| `PAYERPURCHPRICE` | float |  | Payer purchase price * |
| `PAYERSALESPRICE` | float |  | Payer sales price * |
| `PAYERID` | varchar |  | Payer institution ID * |
| `PAYERACTIVE` | smallint |  | Payer record enabled * |
| `PURCHDEDUCTCODE` | varchar |  | Purchase VAT withholding code * |
| `EXIMREGTYPREF` | int |  | Foreign trade regime type reference * |
| `PROFITMARGINRATE` | float |  | Profit margin rate * |
| `ORDCMPRICETYPECODE` | varchar |  | Order commitment price type code * |
| `PURCHDISPRATETOT` | float |  | Purchase discount rate total * |
| `SALESDISPRATETOT` | float |  | Sales discount rate total * |
| `ADDTAXPURCHBRWS` | smallint |  | Additional tax is used in purchasing * |
| `ADDTAXSALESBRWS` | smallint |  | Additional tax is used in sales * |
| `DRAFTOFFERBRWS` | smallint |  | Used in draft quotations * |
| `PRODCLREF` | int |  | Manufacturer account reference |
| `TIBBICIHAZ` | smallint |  | Medical device * |
| `GTIN_UNO` | varchar |  | GTIN / product number * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `QCCSETREF` | [`LG_XXX_QCSET`](20-kalite-kontrol.md#lg_xxx_qcset) | * |
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](25-vergi-ve-beyanname.md#lg_xxx_addtax) | * |
| `MARKREF` | [`LG_XXX_MARK`](#lg_xxx_mark) | * |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |
| `CHARSETREF` | [`LG_XXX_CHARSET`](#lg_xxx_charset) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `NOTIFYCRDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
