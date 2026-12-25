# Customer/vendor account

[← Home](../README.md) · [Türkçe](../../moduller/03-cari.md) · 15 tables

| Table | Description |
|---|---|
| [`LG_XXX_CLCARD`](#lg_xxx_clcard) | Customer/vendor account cards |
| [`LG_XXX_XX_CLFICHE`](#lg_xxx_xx_clfiche) | Headers of customer/vendor account slips |
| [`LG_XXX_XX_CLFLINE`](#lg_xxx_xx_clfline) | Customer/vendor account transactions |
| [`LG_XXX_XX_CLTOTFIL`](#lg_xxx_xx_cltotfil) | Monthly debit/credit totals of customer/vendor accounts |
| [`LG_XXX_XX_GNTOTCL`](#lg_xxx_xx_gntotcl) | General totals of customer/vendor accounts |
| [`LG_XXX_XX_CLRNUMS`](#lg_xxx_xx_clrnums) | Customer/vendor risk information and totals |
| [`LG_XXX_CLINTEL`](#lg_xxx_clintel) | Customer/vendor credit intelligence |
| [`LG_XXX_SHIPINFO`](#lg_xxx_shipinfo) | Shipping addresses of the customer/vendor account |
| [`LG_XXX_TRGPAR`](#lg_xxx_trgpar) | Customer risk parameters |
| [`LG_XXX_XX_CLCOLLATRLRISK`](#lg_xxx_xx_clcollatrlrisk) | Collateral risk totals of the customer/vendor account |
| [`LG_XXX_XX_CLBRANCHPAYPLANS`](#lg_xxx_xx_clbranchpayplans) | Customer/vendor payment plans by division |
| [`LG_XXX_XX_CLPARAMHEADER`](#lg_xxx_xx_clparamheader) | Customer/vendor account parameter headers * |
| [`LG_XXX_XX_CLPARAMS`](#lg_xxx_xx_clparams) | Customer/vendor account parameters * |
| [`LG_XXX_XX_REMINDHIST`](#lg_xxx_xx_remindhist) | History of reminders sent to customers/vendors |
| [`LG_XXX_COMPANSEACC`](#lg_xxx_companseacc) | Offset account mappings * |

## LG_XXX_CLCARD

Customer/vendor account cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACTIVE` | smallint |  | Status (0: In use, 1: Not in use) |
| `CARDTYPE` | smallint |  | Card type (1: Customer, 2: Vendor, 3: Customer and vendor) |
| `CODE` | varchar | 17 | Customer/vendor account code |
| `DEFINITION_` | varchar | 51 | Customer/vendor account title |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `ADDR1` | varchar | 51 | Address line 1 |
| `ADDR2` | varchar | 51 | Address line 2 |
| `CITY` | varchar | 21 | City name |
| `COUNTRY` | varchar | 21 | Country name |
| `POSTCODE` | varchar | 11 | Postal code |
| `TELNRS1` | varchar | 16 | Phone number 1 |
| `TELNRS2` | varchar | 16 | Phone number 2 |
| `FAXNR` | varchar | 16 | Fax number |
| `TAXNR` | varchar | 16 | Tax number |
| `TAXOFFICE` | varchar | 16 | Tax office |
| `INCHARGE` | varchar | 21 | Contact person |
| `DISCRATE` | float |  | Discount percentage |
| `EXTENREF` | int |  | File extension reference |
| `PAYMENTREF` | int |  | Payment plan reference |
| `EMAILADDR` | varchar | 31 | E-mail address |
| `WEBADDR` | varchar | 41 | Website address |
| `WARNMETHOD` | smallint |  | Reminder method |
| `WARNEMAILADDR` | varchar | 31 | E-mail address (reminder) |
| `WARNFAXNR` | varchar | 16 | Fax number |
| `CLANGUAGE` | smallint |  | Language |
| `VATNR` | varchar | 33 | VAT number |
| `BLOCKED` | smallint |  | Blocked status. The source says 0: yes, 1: no; this may be reversed, please verify |
| `BANKBRANCHS1 … BANKBRANCHS7` | varchar | 17 | Bank branch number (7 fields) |
| `BANKACCOUNTS1 … BANKACCOUNTS7` | varchar | 17 | Bank account number (7 fields) |
| `DELIVERYMETHOD` | varchar | 13 | Delivery method |
| `DELIVERYFIRM` | varchar | 13 | Carrier |
| `CCURRENCY` | smallint |  | Currency type |
| `TEXTINC` | smallint |  | Has a detailed description (0: No, 1: Yes) |
| `EDINO` | varchar | 25 | Data transfer no. |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `PAYMENTPROC` | smallint |  | Debt tracking (0: foreign currency (1: mixed)) |
| `CRATEDIFFPROC` | smallint |  | Unclear |
| `WFSTATUS` | int |  | Not in use |
| `PPGROUPCODE` | varchar | 11 | Payment plan group code |
| `PPGROUPREF` | int |  | Payment plan group reference |
| `TAXOFFCODE` | varchar | 17 | Tax office code |
| `TOWNCODE` | varchar | 13 | District code |
| `TOWN` | varchar | 51 | District name |
| `DISTRICTCODE` | varchar | 13 | Neighborhood code |
| `DISTRICT` | varchar | 51 | Neighborhood name |
| `CITYCODE` | varchar | 13 | City code |
| `COUNTRYCODE` | varchar | 13 | Country code |
| `ORDSENDMETHOD` | smallint |  | Order form sending method |
| `ORDSENDEMAILADDR` | varchar | 31 | Order form sending (e-mail address) |
| `ORDSENDFAXNR` | varchar | 16 | Order form sending (fax number) |
| `DSPSENDMETHOD` | smallint |  | Delivery note form sending method |
| `DSPSENDEMAILADDR` | varchar | 31 | Delivery note form sending (e-mail address) |
| `DSPSENDFAXNR` | varchar | 16 | Delivery note form sending (fax number) |
| `INVSENDMETHOD` | smallint |  | Invoice sending method |
| `INVSENDEMAILADDR` | varchar | 31 | Invoice sending (e-mail) |
| `INVSENDFAXNR` | varchar | 16 | Invoice sending (fax) |
| `SUBSCRIBERSTAT` | smallint |  | Subscriber status |
| `SUBSCRIBEREXT` | varchar | 17 | Additional subscriber information |
| `AUTOPAIDBANK` | varchar | 25 | Automatic payment bank code |
| `PAYMENTTYPE` | smallint |  | Payment type |
| `LASTSENDREMLEV` | int |  | Reminder level |
| `EXTACCESSFLAGS` | int |  | 1: Accessible in e-business, 2: Accessible at points of sale |
| `ORDSENDFORMAT` | smallint |  | Order form sending format |
| `DSPSENDFORMAT` | smallint |  | Delivery note form sending format |
| `INVSENDFORMAT` | smallint |  | Invoice sending format |
| `REMSENDFORMAT` | smallint |  | Reminder form sending format |
| `STORECREDITCARDNO` | varchar | 17 | Store credit card no. |
| `CLORDFREQ` | smallint |  | Order frequency (days) |
| `ORDDAY` | smallint |  | Order days |
| `LOGOID` | varchar | 25 | Logo ID |
| `LIDCONFIRMED` | smallint |  | Should the Logo ID be approved? (Yes / No) |
| `EXPREGNO` | varchar | 25 | Export association plate number |
| `EXPDOCNO` | varchar | 25 | Export document number |
| `EXPBUSTYPREF` | int |  | Export port permit |
| `INVPRINTCNT` | smallint |  | Invoice print count |
| `PIECEORDINFLICT` | smallint |  | Partial order delivery |
| `COLLECTINVOICING` | smallint |  | Collective invoicing |
| `EBUSDATASENDTYPE` | smallint |  | E-business data sending information |
| `INISTATUSFLAGS` | int |  | Default value for bank slips and sales invoices |
| `SLSORDERSTATUS` | smallint |  | Sets the status given to order transactions received from the customer/vendor through LDX. |
| `SLSORDERPRICE` | smallint |  | Sets the status given to order transactions received from the customer/vendor through LDX. |
| `LTRSENDMETHOD` | smallint |  | Letter sending method |
| `LTRSENDEMAILADDR` | varchar | 31 | E-mail address |
| `LTRSENDFAXNR` | varchar | 16 | Fax number |
| `LTRSENDFORMAT` | smallint |  | Letter sending format |
| `IMAGEINC` | smallint |  | Image |
| `CELLPHONE` | pstring |  | Mobile phone no. |
| `SAMEITEMCODEUSE` | smallint |  | The same material codes will be used |
| `STATECODE` | varchar | 13 | State code |
| `STATENAME` | varchar | 41 | State name |
| `WFLOWCRDREF` | int |  | Workflow card reference |
| `SPECODE2` | varchar |  | Special code 2 |
| `SPECODE3` | varchar |  | Special code 3 |
| `SPECODE4` | varchar |  | Special code 4 |
| `SPECODE5` | varchar |  | Special code 5 |
| `NAME` | varchar |  | First name (sole proprietorship) |
| `SURNAME` | varchar |  | Last name (sole proprietorship) |
| `TCKNO` | varchar |  | Turkish national ID number |
| `ISPERSCOMP` | smallint |  | Sole proprietorship (0: No, 1: Yes; if yes, TCKNO is used instead of the tax number) |
| `ACCEPTEINV` | smallint |  | Registered e-invoice (e-Fatura) user (0: No, 1: Yes) |
| `EMAILADDR2` | varchar |  | E-mail address 2 |
| `EMAILADDR3` | varchar |  | E-mail address 3 |
| `LONGITUDE` | varchar |  | Longitude |
| `LATITUTE` | varchar |  | Latitude (the field name is spelled this way in the database too) |
| `PARENTCLREF` | int |  | Parent account reference |
| `TELCODES1` | varchar | 9 | Phone area code 1 |
| `TELCODES2` | varchar | 9 | Phone area code 2 |
| `FAXCODE` | varchar | 9 | Fax area code |
| `PURCHBRWS` | smallint |  | Used in purchasing |
| `SALESBRWS` | smallint |  | Used in sales and distribution |
| `IMPBRWS` | smallint |  | Used in import |
| `EXPBRWS` | smallint |  | Used in export |
| `FINBRWS` | smallint |  | Used in finance |
| `GRPFIRMNR` | smallint |  | Group company firm number |
| `OFFSENDMETHOD` | smallint |  | Offer form sending method |
| `OFFSENDEMAILADDR` | varchar | 251 | Offer form sending e-mail address |
| `OFFSENDFAXNR` | varchar | 16 | Offer form sending fax number |
| `OFFSENDFORMAT` | smallint |  | Offer form sending format |
| `BANKNAMES1 … BANKNAMES7` | varchar | 51 | Bank name (7 fields) |
| `BANKIBANS1 … BANKIBANS7` | varchar | 51 | Bank account IBAN (7 fields) |
| `EXTSENDMETHOD` | smallint |  | Account statement form sending method |
| `EXTSENDEMAILADDR` | varchar | 251 | Account statement form sending e-mail address |
| `EXTSENDFAXNR` | varchar | 16 | Account statement form sending fax number |
| `EXTSENDFORMAT` | smallint |  | Account statement form sending format |
| `BANKBICS1 … BANKBICS7` | varchar | 25 | Bank BIC code (7 fields) |
| `INCHARGE2` | varchar | 41 | Contact person 2 |
| `INCHARGE3` | varchar | 41 | Contact person 3 |
| `PROFILEID` | smallint |  | E-Invoice profile |
| `BANKBCURRENCY1 … BANKBCURRENCY7` | varchar | 4 | Bank account currency (7 fields) |
| `SHIPBEGTIME1` | int |  | Shipping start time 1 |
| `SHIPBEGTIME2` | int |  | Shipping start time 2 |
| `SHIPBEGTIME3` | int |  | Shipping start time 3 |
| `SHIPENDTIME1` | int |  | Shipping end time 1 |
| `SHIPENDTIME2` | int |  | Shipping end time 2 |
| `SHIPENDTIME3` | int |  | Shipping end time 3 |
| `DBSLIMIT1 … DBSLIMIT7` | float |  | DBS (direct debit) limit (7 fields) |
| `DBSTOTAL1 … DBSTOTAL7` | float |  | DBS (direct debit) total (7 fields) |
| `DBSBANKNO1 … DBSBANKNO7` | smallint |  | DBS (direct debit) bank number (7 fields) |
| `DBSRISKCNTRL1 … DBSRISKCNTRL7` | smallint |  | DBS (direct debit) risk control (7 fields) |
| `DBSBANKCURRENCY1 … DBSBANKCURRENCY7` | smallint |  | DBS (direct debit) currency type (7 fields) |
| `BANKCORRPACC1 … BANKCORRPACC7` | varchar | 51 | Bank correspondent account (7 fields) |
| `BANKVOEN1 … BANKVOEN7` | varchar | 51 | Bank VOEN (tax ID) (7 fields) |
| `DEFINITION2` | varchar | 201 | Account title 2 |
| `TELEXTNUMS1` | varchar | 9 | Phone extension 1 |
| `TELEXTNUMS2` | varchar | 9 | Phone extension 2 |
| `FAXEXTNUM` | varchar | 9 | Fax extension number |
| `FACEBOOKURL` | varchar | 121 | Facebook URL |
| `TWITTERURL` | varchar | 121 | Twitter URL |
| `APPLEID` | varchar | 121 | Apple ID |
| `SKYPEID` | varchar | 121 | Skype ID |
| `GLOBALID` | varchar | 51 | Global identifier |
| `POSTLABELCODE` | varchar | 101 | E-Invoice mailbox (post box) label |
| `SENDERLABELCODE` | varchar | 101 | E-Invoice sender unit label |
| `DEFBNACCREF` | int |  | Default bank account reference |
| `PROJECTREF` | int |  | Project reference |
| `SENDMOD` | smallint |  | Sending method |
| `CURRATETYPE` | smallint |  | Exchange rate type |
| `INSTEADOFDESP` | smallint |  | Serves as a delivery note |
| `FBSSENDMETHOD` | smallint |  | BS form sending method |
| `FBSSENDEMAILADDR` | varchar | 251 | BS form sending e-mail address |
| `FBSSENDFORMAT` | smallint |  | BS form sending format |
| `FBSSENDFAXNR` | varchar | 16 | BS form sending fax number |
| `FBASENDMETHOD` | smallint |  | BA form sending method |
| `FBASENDEMAILADDR` | varchar | 251 | BA form sending e-mail address |
| `FBASENDFORMAT` | smallint |  | BA form sending format |
| `FBASENDFAXNR` | varchar | 16 | BA form sending fax number |
| `SECTORMAINREF` | int |  | Main sector reference |
| `SECTORSUBREF` | int |  | Sub-sector reference |
| `EARCEMAILADDR1` | varchar | 251 | E-Archive e-mail address 1 |
| `EARCEMAILADDR2` | varchar | 251 | E-Archive e-mail address 2 |
| `EARCEMAILADDR3` | varchar | 251 | E-Archive e-mail address 3 |
| `FACTORYDIVNR` | smallint |  | Factory division number |
| `FACTORYNR` | smallint |  | Factory number |
| `ACCEPTEDESP` | smallint |  | E-Dispatch user |
| `PROFILEIDDESP` | smallint |  | E-Dispatch profile |
| `POSTLABELCODEDESP` | varchar | 101 | E-Dispatch mailbox (post box) label |
| `SENDERLABELCODEDESP` | varchar | 101 | E-Dispatch sender unit label |
| `EXIMSENDEMAILADDR` | varchar | 251 | Import/export form sending e-mail address |
| `EXIMSENDMETHOD` | smallint |  | Import/export form sending method |
| `EXIMSENDFAXNR` | varchar | 16 | Import/export form sending fax number |
| `EXIMSENDFORMAT` | smallint |  | Import/export form sending format |
| `KVKKANONYDATE` | datetime |  | Personal data protection (KVKK) anonymization date |
| `KVKKBEGDATE` | datetime |  | Personal data protection (KVKK) consent start date |
| `KVKKPERMSTATUS` | smallint |  | Personal data protection (KVKK) consent status |
| `KVKKENDDATE` | datetime |  | Personal data protection (KVKK) consent end date |
| `KVKKANONYSTATUS` | smallint |  | Personal data protection (KVKK) anonymization status |
| `KVKKCANCELDATE` | datetime |  | Personal data protection (KVKK) consent cancellation date |
| `EXIMPAYTYPREF` | int |  | Foreign trade payment type reference |
| `EXIMCUSTOMREF` | int |  | Customs office reference |
| `EXIMFRGHTCLREF` | int |  | Freight forwarder account reference |
| `DISPPRINTCNT` | smallint |  | Dispatch note print count |
| `ORDPRINTCNT` | smallint |  | Order print count |
| `EXIMREGTYPREF` | int |  | Regime type reference |
| `EXIMNTFYCLREF` | int |  | Notify party account reference |
| `EXIMCNSLTCLREF` | int |  | Customs consultant account reference |
| `INCHTELCODES2` | varchar | 9 | Contact person 2 phone area code |
| `INCHTELCODES3` | varchar | 9 | Contact person 3 phone area code |
| `INCHTELCODES1` | varchar | 9 | Contact person 1 phone area code |
| `INCHTELNRS1` | varchar | 51 | Contact person 1 phone number |
| `INCHTELNRS2` | varchar | 51 | Contact person 2 phone number |
| `INCHTELNRS3` | varchar | 51 | Contact person 3 phone number |
| `INCHTELEXTNUMS3` | varchar | 9 | Contact person 3 phone extension |
| `INCHTELEXTNUMS1` | varchar | 9 | Contact person 1 phone extension |
| `INCHTELEXTNUMS2` | varchar | 9 | Contact person 2 phone extension |
| `INSTAGRAMURL` | varchar | 121 | Instagram URL |
| `LINKEDINURL` | varchar | 121 | LinkedIn URL |
| `WHATSAPPID` | varchar | 121 | WhatsApp ID |
| `COMMRECORDNO` | varchar | 33 | Trade registry number |
| `MERSISNO` | varchar | 17 | MERSIS (central trade registry system) number |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS, ORGLOGOID, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `PPGROUPREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

## LG_XXX_XX_CLFICHE

Headers of customer/vendor account slips

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `FICHENO` | varchar | 9 | Slip number |
| `DATE_` | datetime |  | Date |
| `DOCODE` | varchar | 9 | Document number |
| `TRCODE` | smallint |  | Transaction type (1: Cash collection, 2: Debt payment, 3: Debit memo, 4: Credit memo, 5: Transfer slip, 6: Exchange difference slip, 12: Special slip, 14: Opening slip, 41: Late charge invoice issued, 42: Late charge invoice received) |
| `SPECCODE` | varchar | 11 | Special code (`SPECODE` in newer versions) |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department (`DEPARMENT` in newer versions) |
| `GENEXP1` | varchar | 51 | Description |
| `GENEXP2` | varchar | 51 | Description |
| `GENEXP3` | varchar | 51 | Description |
| `GENEXP4` | varchar | 51 | Description |
| `DEBIT` | float |  | Debit (`DEBITTOT` in newer versions) |
| `CREDIT` | float |  | Credit (`CREDITTOT` in newer versions) |
| `REPDEBIT` | float |  | Debit (RC) |
| `REPCREDIT` | float |  | Credit (RC) |
| `ACCOUNTED` | smallint |  | Posted to the ledger? |
| `INVOREF` | int |  | Customer/vendor account transaction reference |
| `CASHACCREF` | int |  | Cash desk G/L account reference |
| `CASHCENREF` | int |  | Cash desk cost center reference |
| `PRINTCNT` | smallint |  | Number of times printed |
| `CANCELLED` | smallint |  | Canceled (0: No, 1: Yes) |
| `CANCELLEDACC` | smallint |  | G/L posting canceled (0: No, 1: Yes) |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `GENEXCTYP` | smallint |  | Currency type (general) |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `WFSTATUS` | int |  | Not in use |
| `TIME` | int |  | Time (`FTIME` in newer versions) |
| `CLCARDREF` | int |  | Customer card reference |
| `BANKACCREF` | int |  | Bank account reference |
| `BNACCREF` | int |  | G/L account reference |
| `BNCENTERREF` | int |  | Cost center reference |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `POSCOMMACCREF` | int |  | G/L account reference |
| `POSCOMMCENREF` | int |  | Cost center reference |
| `POINTCOMMACCREF` | int |  | G/L account reference |
| `POINTCOMMCENREF` | int |  | Cost center reference |
| `PROJECTREF` | int |  | Project reference |
| `GENEXP5` | varchar | 51 | General description 5 |
| `GENEXP6` | varchar | 51 | General description 6 |
| `STATUS` | smallint |  | Status |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk |
| `GRPFIRMTRANS` | smallint |  | Intercompany (group company) transaction |
| `AFFECTRISK` | smallint |  | Affects risk |
| `POSTERMINALNR` | int |  | POS terminal number |
| `POSTERMINALNUM` | varchar | 31 | POS terminal number |
| `APPROVE` | smallint |  | Approval status |
| `APPROVEDATE` | datetime |  | Approval date |
| `SALESMANREF` | int |  | Salesperson reference |
| `CSTRANSREF` | int |  | Cheque/promissory note transaction reference |
| `DOCDATE` | datetime |  | Document date |
| `DEVIR` | smallint |  | Carry-forward |
| `PRINTDATE` | datetime |  | Print date |
| `EINVOICE` | smallint |  | E-Invoice |
| `HOUR_` | smallint |  | Time |
| `MINUTE_` | smallint |  | Minute |
| `DEDUCTCODE` | varchar | 11 | VAT withholding code |
| `ELECTDOC` | smallint |  | Electronic document |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, CAPIBLOCK_CREADEDDATE, RECSTATUS, ORGLOGOID, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOREF` | [`LG_XXX_XX_CLFLINE`](#lg_xxx_xx_clfline) |  |
| `CASHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CASHCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
| `BNACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `POSCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `POINTCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `CSTRANSREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | * |

## LG_XXX_XX_CLFLINE

Customer/vendor account transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `CLACCREF` | int |  | G/L account reference of the customer/vendor account |
| `CLCENTERREF` | int |  | Cost center reference of the customer/vendor account |
| `CASHCENTERREF` | int |  | Cash desk cost center reference |
| `CASHACCOUNTREF` | int |  | Cash desk G/L account reference |
| `VIRMANREF` | int |  | Transfer line reference |
| `SOURCEFREF` | int |  | Slip reference in the specified module |
| `DATE_` | datetime |  | Date |
| `DEPARTMENT` | smallint |  | Department |
| `BRANCH` | smallint |  | Division |
| `MODULENR` | smallint |  | Module number (4: Invoice, 5: Customer/vendor account, 6: Checks/notes, 7: Bank, 10: Cash desk) |
| `TRCODE` | smallint |  | Transaction type (01: Cash collection, 02: Cash payment, 03: Debit memo, 04: Credit memo, 05: Transfer, 06: Exchange difference, 12: Special transaction, 20: Incoming bank transfers, 21: Outgoing bank transfers, 31: Purchase invoice, 32: Retail sales return invoice, 33: Wholesale return invoice, 34: Service invoice received, 35: Proforma invoice received, 36: Purchase return invoice, 37: Retail sales invoice, 38: Wholesale invoice, 39: Service invoice issued, 40: Proforma invoice issued, 41: Late charge invoice issued, 42: Late charge invoice received, 43: Price difference invoice received, 44: Price difference invoice issued, 56: Farmer receipt, 61: Check receipt, 62: Promissory note receipt, 63: Check issue to customer/vendor, 64: Promissory note issue to customer/vendor) |
| `LINENR` | smallint |  | Transaction type: transfer |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `TRANNO` | varchar | 9 | Transaction number |
| `DOCODE` | varchar | 9 | Document number |
| `LINEEXP` | varchar | 51 | Transaction description |
| `ACCOUNTED` | smallint |  | Posted to G/L |
| `SIGN` | smallint |  | Debit/credit sign (0: Debit, 1: Credit) |
| `AMOUNT` | float |  | Amount |
| `TRCURR` | smallint |  | TC type |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `TRNET` | float |  | Transaction currency amount |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTNET` | float |  | RC amount |
| `EXTENREF` | int |  | File extension reference |
| `PAYDEFREF` | int |  | Payment plan reference |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `PRINTCNT` | smallint |  | Number of times printed |
| `CANCELLED` | smallint |  | Canceled |
| `TRGFLAG` | smallint |  | Trigger flag (0: Trigger is used; 1: Trigger is not used) |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `ONLYONEPAYLINE` | smallint |  | Single-line payment plan |
| `DISCFLAG` | smallint |  | Discount line flag |
| `DISCRATE` | float |  | Discount rate |
| `VATRATE` | float |  | VAT rate |
| `CASHAMOUNT` | float |  | Cash (discounted) |
| `DISCACCREF` | int |  | Discount G/L account reference |
| `DISCCENREF` | int |  | Discount cost center reference |
| `VATRACCREF` | int |  | VAT G/L account reference |
| `VATRCENREF` | int |  | VAT cost center reference |
| `PAYMENTREF` | int |  | Payment plan reference |
| `VATAMOUNT` | float |  | VAT amount |
| `INFIDX` | float |  | Inflation index |
| `POSCOMMACCREF` | int |  | G/L account reference |
| `POSCOMMCENREF` | int |  | Cost center reference |
| `POINTCOMMACCREF` | int |  | G/L account reference |
| `POINTCOMMCENREF` | int |  | Cost center reference |
| `CHEQINFO` | varchar | 121 | Check information |
| `CREDITCNO` | varchar | 25 | Description 2 |
| `CLPRJREF` | int |  | Project reference |
| `STATUS` | smallint |  | Status |
| `EXIMFILEREF` | int |  | Import/export file reference |
| `MONTH_` | smallint |  | Month |
| `YEAR_` | smallint |  | Year |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk |
| `GRPFIRMTRANS` | smallint |  | Intercompany (group company) transaction |
| `AFFECTRISK` | smallint |  | Affects risk |
| `APPROVENUM` | varchar | 17 | Approval number |
| `SALESMANREF` | int |  | Salesperson reference |
| `BANKACCREF` | int |  | Bank account reference |
| `BNACCREF` | int |  | Bank GL account reference |
| `BNCENTERREF` | int |  | Bank cost center reference |
| `DOCDATE` | datetime |  | Document date |
| `INSTALREF` | int |  | Installment reference |
| `DEVIR` | smallint |  | Carry-forward |
| `FTIME` | int |  | Slip time |
| `OFFERREF` | int |  | Quotation reference |
| `EMFLINEREF` | int |  | Accounting voucher line reference |
| `FROMEXCHDIFF` | smallint |  | Created from exchange difference process |
| `CANDEDUCT` | smallint |  | Withholding applicable |
| `DEDUCTIONPART1` | smallint |  | Withholding rate (numerator) |
| `DEDUCTIONPART2` | smallint |  | Withholding rate (denominator) |
| `UNDERDEDUCTLIMIT` | smallint |  | Below the VAT withholding limit |
| `VATDEDUCTRATE` | float |  | VAT withholding rate |
| `VATDEDUCTACCREF` | int |  | Withholding VAT GL account reference |
| `VATDEDUCTCENREF` | int |  | Withholding VAT cost center reference |
| `PAIDINCASH` | smallint |  | Paid |
| `BRUTAMOUNT` | float |  | Gross amount |
| `NETAMOUNT` | float |  | Net amount |
| `BRUTAMOUNTTR` | float |  | Gross amount (transaction currency) |
| `NETAMOUNTTR` | float |  | Net amount in transaction currency |
| `BRUTAMOUNTREP` | float |  | Gross amount (reporting currency) |
| `NETAMOUNTREP` | float |  | Net amount in reporting currency |
| `PRINTDATE` | datetime |  | Print date |
| `AFFECTCOST` | smallint |  | Affects cost |
| `EXIMFILECODECLF` | varchar | 25 | Import/export file code |
| `SPECODE2` | varchar | 41 | Special code 2 |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREATEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, CAPIBLOCK_CREADEDDATE, SITEID, RECSTATUS, ORGLOGICREF, ORGLOGOID, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SOURCEFREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | TRCODE=3 AND MODULENR=61 |
| `SOURCEFREF` | [`LG_XXX_XX_CLFICHE`](#lg_xxx_xx_clfiche) | (TRCODE=01, 02, 03, 04, 05,06,12,14) AND MODULENR=5 |
| `SOURCEFREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | (TRCODE=31,32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44,56) AND MODULENR=4 |
| `CLACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CLCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CASHCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CASHACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |
| `SOURCEFREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) | (TRCODE = 20 , 21)  MODULENR = 7 |
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `DISCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `DISCCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `VATRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATRCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `VIRMANREF` | [`LG_XXX_XX_CLFLINE`](#lg_xxx_xx_clfline) |  |
| `SOURCEFREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) | MODULENR=10 |
| `POSCOMMACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `POINTCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `POINTCOMMACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CLPRJREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `POSCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
| `BNACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `EMFLINEREF` | [`LG_XXX_XX_EMFLINE`](13-muhasebe.md#lg_xxx_xx_emfline) | * |
| `VATDEDUCTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATDEDUCTCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_CLTOTFIL

Monthly debit/credit totals of customer/vendor accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Customer card reference |
| `TOTTYP` | smallint |  | Customer/vendor account total type |
| `MONTH_` | smallint |  | Month |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `YEAR_` | smallint |  | Year |
| `BRANCH` | smallint |  | Division number |
| `DEPARTMENT` | smallint |  | Department number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

## LG_XXX_XX_GNTOTCL

General totals of customer/vendor accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Customer card reference |
| `TOTTYP` | smallint |  | Customer/vendor account total type |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |

## LG_XXX_XX_CLRNUMS

Customer/vendor risk information and totals

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLCARDREF` | int |  | Customer/vendor account reference |
| `RISKTYPE` | smallint |  | Risk type |
| `RISKOVER` | smallint |  | Risk control |
| `PS` | float |  | Protested promissory notes |
| `KC` | float |  | Bounced checks |
| `RISKTOTAL` | float |  | Risk total |
| `DESPRISKTOTAL` | float |  | Delivery note risk total |
| `RISKLIMIT` | float |  | Risk limit |
| `RISKBALANCED` | float |  | Shipped (adjusted) risk |
| `CEKRISKFACTOR` | float |  | Check risk factor |
| `SENETRISKFACTOR` | float |  | Promissory note risk factor |
| `CEK0_DEBIT` | float |  | Check (debit) |
| `CEK0_CREDIT` | float |  | Check (credit) |
| `CEK1_DEBIT` | float |  | Check (debit) |
| `CEK1_CREDIT` | float |  | Check (credit) |
| `SENET0_DEBIT` | float |  | Promissory note - debit |
| `SENET0_CREDIT` | float |  | Promissory note - credit |
| `SENET1_DEBIT` | float |  | Promissory note - debit |
| `SENET1_CREDIT` | float |  | Promissory note - credit |
| `CEKCURR0_DEBIT` | float |  | Check (debit) |
| `CEKCURR0_CREDIT` | float |  | Check (credit) |
| `CEKCURR1_DEBIT` | float |  | Check (debit) |
| `CEKCURR1_CREDIT` | float |  | Check (credit) |
| `SENETCURR0_DEBIT` | float |  | Promissory note - debit |
| `SENETCURR0_CREDIT` | float |  | Promissory note - credit |
| `SENETCURR1_DEBIT` | float |  | Promissory note - debit |
| `SENETCURR1_CREDIT` | float |  | Promissory note - credit |
| `ORDRISKOVER` | smallint |  | Order risk limit exceeded |
| `DESPRISKOVER` | smallint |  | Delivery note risk limit exceeded |
| `USEREPRISK` | smallint |  | To be used in risk tracking |
| `REPRISKTOTAL` | float |  | RC risk total |
| `REPDESPRISKTOTAL` | float |  | RC delivery note risk total |
| `REPRISKLIMIT` | float |  | RC risk limit |
| `REPRISKBALANCED` | float |  | RC adjusted risk |
| `REPPS` | float |  | RC protested promissory notes |
| `REPKC` | float |  | RC bounced checks |
| `ORDRISKTOTAL` | float |  | Order risk total |
| `ORDRISKTOTALSUGG` | float |  | Order risk limit (suggested) |
| `REPORDRISKTOTAL` | float |  | RC order risk total |
| `REPORDRISKTOTALSUGG` | float |  | RC order risk total (suggested) |
| `CSTCEKRISKFACTOR` | float |  | Customer cheques risk factor |
| `CSTSENETRISKFACTOR` | float |  | Customer promissory notes risk factor |
| `ACCRISKOVER` | smallint |  | Action when account risk limit is exceeded |
| `CSTCSRISKOVER` | smallint |  | Action when customer cheques/notes risk limit is exceeded |
| `MYCSRISKOVER` | smallint |  | Action when own cheques/notes risk limit is exceeded |
| `ACCRISKTOTAL` | float |  | Account risk total |
| `REPACCRISKTOTAL` | float |  | Open account credit total (reporting currency) |
| `CSTCSRISKTOTAL` | float |  | Customer cheque/note risk total |
| `REPCSTCSRISKTOTAL` | float |  | Customer check/note credit total (reporting currency) |
| `MYCSRISKTOTAL` | float |  | Own cheques/notes risk total |
| `REPMYCSRISKTOTAL` | float |  | Own check/note credit total (reporting currency) |
| `ACCRISKLIMIT` | float |  | Account risk limit |
| `REPACCRISKLIMIT` | float |  | Open account credit limit (reporting currency) |
| `CSTCSRISKLIMIT` | float |  | Customer cheque/note risk limit |
| `REPCSTCSRISKLIMIT` | float |  | Customer check/note credit limit (reporting currency) |
| `MYCSRISKLIMIT` | float |  | Own cheques/notes risk limit |
| `REPMYCSRISKLIMIT` | float |  | Own check/note credit limit (reporting currency) |
| `DESPRISKLIMIT` | float |  | Dispatch risk limit |
| `REPDESPRISKLIMIT` | float |  | Dispatch credit limit (reporting currency) |
| `ORDRISKLIMIT` | float |  | Order risk limit |
| `REPORDRISKLIMIT` | float |  | Order credit limit (reporting currency) |
| `ORDRISKLIMITSUGG` | float |  | Suggested orders risk limit |
| `REPORDRISKLIMITSUGG` | float |  | Suggested orders risk limit (reporting currency) |
| `ORDRISKOVERSUGG` | smallint |  | Action when suggested orders risk limit is exceeded |
| `CSTCSCIRORISKOVER` | smallint |  | Action when endorsed customer cheques/notes risk limit is exceeded |
| `CSTCIROCEKRISKFAC` | float |  | Endorsed customer cheques risk factor |
| `CSTCIROSENETRISKFAC` | float |  | Endorsed customer promissory notes risk factor |
| `CSTCSCIRORISKLIMIT` | float |  | Endorsed customer cheque/note risk limit |
| `REPCSTCSCIRORISKLIM` | float |  | Endorsed customer check/note credit limit (reporting currency) |
| `CSTCSCIRORISKTOTAL` | float |  | Endorsed customer cheque/note risk total |
| `REPCSTCSCIRORISKTOT` | float |  | Endorsed customer check/note credit total (reporting currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

## LG_XXX_CLINTEL

Customer/vendor credit intelligence

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `LINENUM` | smallint |  | Line number |
| `INTELLINE` | varchar | 51 | Credit intelligence line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

## LG_XXX_SHIPINFO

Shipping addresses of the customer/vendor account

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `CODE` | varchar | 25 | Code |
| `NAME` | varchar | 51 | Description |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `ADDR1` | varchar | 51 | Address line 1 |
| `ADDR2` | varchar | 51 | Address line 2 |
| `CITY` | varchar | 21 | City name |
| `COUNTRY` | varchar | 21 | Country name |
| `POSTCODE` | varchar | 11 | Postal code |
| `TELNRS1` | varchar | 16 | Phone number 1 |
| `TELNRS2` | varchar | 16 | Phone number 2 |
| `FAXNR` | varchar | 16 | Fax number |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `VATNR` | varchar | 33 | VAT number |
| `TAXNR` | varchar | 16 | Tax number |
| `TAXOFFICE` | varchar | 16 | Tax office |
| `TOWNCODE` | varchar | 13 | District code |
| `TOWN` | varchar | 51 | District name |
| `DISTRICTCODE` | varchar | 13 | Neighborhood code |
| `DISTRICT` | varchar | 51 | Neighborhood name |
| `CITYCODE` | varchar | 13 | City code |
| `COUNTRYCODE` | varchar | 13 | Country code |
| `ACTIVE` | smallint |  | Usage status |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `EMAILADDR` | varchar |  | E-mail address |
| `INCHANGE` | varchar |  | Contact person |
| `TELCODES1` | varchar |  | Phone area code 1 |
| `TELCODES2` | varchar |  | Phone area code 2 |
| `FAXCODE` | varchar |  | Fax area code |
| `LONGITUDE` | varchar |  | Longitude |
| `LATITUTE` | varchar |  | Latitude |
| `CITYID` | varchar |  | City ID * |
| `TOWNID` | varchar |  | District ID * |
| `SHIPBEGTIME1` | int |  | Shipping start time 1 |
| `SHIPBEGTIME2` | int |  | Shipping start time 2 |
| `SHIPBEGTIME3` | int |  | Shipping start time 3 |
| `SHIPENDTIME1` | int |  | Shipping end time 1 |
| `SHIPENDTIME2` | int |  | Shipping end time 2 |
| `SHIPENDTIME3` | int |  | Shipping end time 3 |
| `POSTLABELCODE` | varchar |  | Mailbox label (PK, the receiver's e-invoice alias) |
| `SENDERLABELCODE` | varchar |  | Sender unit label (GB, the sender's e-invoice alias) |
| `TITLE` | varchar |  | Title |
| `DEFAULTFLG` | smallint |  | Default |
| `POSTCODELEDESP` | varchar |  | e-delivery note ("e-İrsaliye") mailbox label |
| `SENDERCODELEDESP` | varchar |  | e-delivery note ("e-İrsaliye") sender unit label |
| `ISPERSCOMP` | smallint |  | Sole proprietorship |
| `TCKNO` | varchar |  | Turkish national ID number |
| `SNAME` | varchar |  | Person's first name |
| `SSURNAME` | varchar |  | Person's last name |
| `GUID` | varchar |  | Unique record identifier (GUID) |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

## LG_XXX_TRGPAR

Customer risk parameters

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `RISKTYPE` | smallint |  | Risk total (balance - delivery note) |
| `RISKOVER` | smallint |  | Warn when the customer's general risk limit is exceeded |
| `ORDRISKOVER` | smallint |  | Warn when the customer's order risk limit is exceeded |
| `DESPRISKOVER` | smallint |  | Warn when the customer's delivery note risk limit is exceeded |
| `USEREPRISK` | smallint |  | Risk tracking (local currency or RC) |
| `PRETURNEFFECTORDER` | smallint |  | Return transaction affects the order (purchasing) |
| `SRETURNEFFECTORDER` | smallint |  | Return transaction affects the order (sales) |
| `FIRMREPCURR` | smallint |  | Company reporting currency |
| `ACCRISKOVER` | smallint |  | Action when account risk limit is exceeded |
| `MYCSRISKOVER` | smallint |  | Action when own cheques/notes risk limit is exceeded |
| `ORDRISKOVERSUGG` | smallint |  | Action when suggested orders risk limit is exceeded |

## LG_XXX_XX_CLCOLLATRLRISK

Collateral risk totals of the customer/vendor account

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLCARDREF` | int |  | Customer/vendor account reference |
| `RISKTYPE` | smallint |  | Risk total (balance - delivery note) |
| `RISKOVER` | smallint |  | Warn when the customer's general risk limit is exceeded |
| `ORDRISKOVER` | smallint |  | Warn when the customer's order risk limit is exceeded |
| `DESPRISKOVER` | smallint |  | Warn when the customer's delivery note risk limit is exceeded |
| `USEREPRISK` | smallint |  | Risk tracking (local currency or RC) |
| `PCOLLATRLTOTAL` | float |  | Total collateral received * |
| `REPPCOLLATRLTOTAL` | float |  | Total collateral received (RC) * |
| `SCOLLATRLTOTAL` | float |  | Total collateral given * |
| `REPSCOLLATRLTOTAL` | float |  | Total collateral given (RC) * |
| `RISKTOTAL` | float |  | Risk total |
| `REPRISKTOTAL` | float |  | RC risk total |
| `DESPRISKTOTAL` | float |  | Delivery note risk total |
| `REPDESPRISKTOTAL` | float |  | RC delivery note risk total |
| `RISKLIMIT` | float |  | Risk limit |
| `REPRISKLIMIT` | float |  | RC risk limit |
| `RISKBALANCED` | float |  | Shipped (adjusted) risk |
| `REPRISKBALANCED` | float |  | RC adjusted risk |
| `ORDRISKTOTAL` | float |  | Order risk total |
| `REPORDRISKTOTAL` | float |  | RC order risk total |
| `ORDRISKTOTALSUGG` | float |  | Order risk total (suggested) |
| `REPORDRISKTOTALSUGG` | float |  | RC order risk total (suggested) |
| `RISKFACTOR` | float |  | Risk coefficient |
| `SEPARATECSRISKTOTAL` | smallint |  | Track check/note risk separately * |
| `CSRISKOVER` | smallint |  | Check/note risk limit exceeded * |
| `CSRISKTOTAL` | float |  | Check/note risk total * |
| `REPCSRISKTOTAL` | float |  | Check/note risk total (RC) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) | * |

## LG_XXX_XX_CLBRANCHPAYPLANS

Customer/vendor payment plans by division

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLCARDREF` | int |  | Customer/vendor account reference |
| `BRANCH` | smallint |  | Division |
| `PAYPREF` | int |  | Payment plan reference |
| `PROJREF` | int |  | Project reference |
| `FCTYPE1 … FCTYPE13` | smallint |  | Slip type * (13 fields) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) | * |

## LG_XXX_XX_CLPARAMHEADER

Customer/vendor account parameter headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLLOGOID` | varchar |  | Logo ID of the customer/vendor account * |
| `ISDEFAULT` | smallint |  | Default |
| `INACTIVE` | smallint |  | Not in use |
| `GROUPED` | smallint |  | Grouped * |
| `GROUPTYPE` | smallint |  | Group type * |
| `BCINITIALIZED` | smallint |  | Barcode configured * |
| `BCBARCODETYPE` | smallint |  | Barcode type |
| `BCCODE128SUBSET` | smallint |  | Code 128 barcode subset |
| `BCROTATION` | smallint |  | Barcode rotation angle |
| `BCSHOWCODE` | smallint |  | Show barcode code |
| `BCBARWIDTH` | smallint |  | Barcode bar width |
| `BCBACKCOLOR` | int |  | Barcode background color |
| `BCBARCOLOR` | int |  | Barcode bar color |
| `BCFONTCOLOR` | int |  | Barcode font color |
| `CARDTYPE` | smallint |  | Card type |
| `BCINITIALIZEDEA` | smallint |  | Barcode configured (e-archive invoice, "e-Arşiv") * |
| `BCINITIALIZEDDE` | smallint |  | Barcode configured (e-delivery note, "e-İrsaliye") * |
| `BCINITIALIZEDQR` | smallint |  | QR code configured * |
| `BCINITIALIZEDQRMM` | smallint |  | QR code configured (e-farmer receipt, e-Müstahsil makbuzu) * |
| `BCINITIALIZEDQREI` | smallint |  | QR code configured (e-invoice, e-Fatura) * |
| `BCINITIALIZEDQREA` | smallint |  | QR code configured (e-archive invoice, "e-Arşiv") * |

## LG_XXX_XX_CLPARAMS

Customer/vendor account parameters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLREF` | int |  | Customer/vendor account reference |
| `HEADERREF` | int |  | Header reference |
| `PARAMTYPE` | smallint |  | Parameter type * |
| `PARAMNR` | smallint |  | Parameter number * |
| `PARAMVAL1` | int |  | Parameter value 1 * |
| `PARAMSTR1` | varchar |  | Parameter text 1 * |
| `PARAMSTR2` | varchar |  | Parameter text 2 * |
| `USERNR` | smallint |  | User number |

## LG_XXX_XX_REMINDHIST

History of reminders sent to customers/vendors

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `SENTDATE` | datetime |  | Reminder sending date |
| `REMLEVEL` | smallint |  | Reminder sending level |
| `DEBIT` | float |  | Customer/vendor account debit |
| `CREDIT` | float |  | Customer/vendor account credit |
| `PAYTRANSDATE` | datetime |  | Payment transaction date |
| `PAYTRANSTOTAL` | float |  | Payment transaction total |
| `FICHEREF` | int |  | Material slip reference |
| `PAYTRANSREF` | int |  | Payment/collection transaction reference |
| `PAYPLANREF` | int |  | Payment plan reference |
| `PAYTRCURR` | smallint |  | Payment currency type |
| `CANCELLED` | smallint |  | Canceled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |
| `FICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) |  |
| `PAYTRANSREF` | [`LG_XXX_XX_PAYTRANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_xx_paytrans) |  |
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |

## LG_XXX_COMPANSEACC

Offset account mappings *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Account card reference |
| `ACCOUNTREF` | int |  | Offset account reference |
| `TRNTYPE` | smallint |  | Transaction type |
| `MIRRORACC` | smallint |  | Offset account (0: No; 1: Yes) |
