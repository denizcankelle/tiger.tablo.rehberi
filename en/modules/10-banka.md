# Banking and Loans

[← Home](../README.md) · [Türkçe](../../moduller/10-banka.md) · 12 tables

| Table | Description |
|---|---|
| [`LG_XXX_BNCARD`](#lg_xxx_bncard) | Bank cards |
| [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | Bank accounts |
| [`LG_XXX_XX_BNFICHE`](#lg_xxx_xx_bnfiche) | Bank slip headers |
| [`LG_XXX_XX_BNFLINE`](#lg_xxx_xx_bnfline) | Bank transactions |
| [`LG_XXX_XX_BNTOTFIL`](#lg_xxx_xx_bntotfil) | Monthly bank account totals |
| [`LG_XXX_XX_GNTOTBN`](#lg_xxx_xx_gntotbn) | General bank account totals |
| [`LG_XXX_BNCREDITCARD`](#lg_xxx_bncreditcard) | Bank credit cards (loan definitions) |
| [`LG_XXX_BNCREPAYTR`](#lg_xxx_bncrepaytr) | Bank loan repayment transactions |
| [`LG_XXX_CREDITLETTERS`](#lg_xxx_creditletters) | Letters of credit |
| [`L_BANKCODE`](#l_bankcode) | Bank codes |
| [`L_BNBRANCH`](#l_bnbranch) | Bank branches |
| [`LG_XXX_BNCRROTINTRATE`](#lg_xxx_bncrrotintrate) | Bank loan floating interest rates |

## LG_XXX_BNCARD

Bank cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `ACTIVE` | smallint |  | Status (0: In use, 1: Not in use) |
| `CODE` | varchar | 12 | Bank code |
| `DEFINITION_` | varchar | 51 | Bank name |
| `BRANCH` | varchar | 21 | Bank branch |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `BRANCHNO` | varchar | 17 | Branch number |
| `ADDR1` | varchar | 51 | Address line 1 |
| `ADDR2` | varchar | 51 | Second address line |
| `CITY` | varchar | 21 | City |
| `COUNTRY` | varchar | 21 | Country |
| `POSTCODE` | varchar | 11 | Postal code |
| `TELNRS1` | varchar | 16 | Phone number 1 |
| `TELNRS2` | varchar | 16 | Phone number 2 |
| `FAXNR` | varchar | 16 | Fax number |
| `INCHARGE` | varchar | 21 | Contact person |
| `EMAILADDR` | varchar | 31 | E-mail address |
| `WEBADDR` | varchar | 41 | Website address |
| `TEXTINC` | smallint |  | Contains a detailed description |
| `WFSTATUS` | int |  | Not in use |
| `CNTRYCODE` | varchar | 13 | Country code |
| `TOWN` | varchar | 21 | District |
| `DISTRICT` | varchar | 21 | Neighborhood |
| `CORRPACC` | varchar | 51 | Correspondent account |
| `VOEN` | varchar | 51 | VOEN (azerbaijan tax ID) |

System fields: `SITEID, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, RECSTATUS, GUID`

## LG_XXX_BANKACC

Bank accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDTYPE` | smallint |  | Card type (1: Commercial account, 2: Loan account, 3: Foreign currency commercial, 4: Foreign currency loan) |
| `CODE` | varchar | 17 | Bank account code |
| `DEFINITION_` | varchar | 51 | Bank account name |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `BANKREF` | int |  | Bank reference |
| `CHECKMARGIN` | float |  | Check credit margin |
| `NOTEMARGIN` | float |  | Note credit margin |
| `CHECKLIMIT` | float |  | Check credit limit |
| `NOTELIMIT` | float |  | Note credit limit |
| `CUSTINTEREST` | float |  | Customer/vendor account interest |
| `SKINTEREST` | float |  | Loan against notes (monthly) |
| `CKINTEREST` | float |  | Loan against checks (monthly) |
| `STOPAJPER` | float |  | Withholding tax rate |
| `FONPER` | float |  | Fund rate |
| `CURRENCY` | smallint |  | Account currency |
| `EXTENREF` | int |  | File extension reference |
| `ACTIVE` | smallint |  | Status (0: In use, 1: Not in use) |
| `ACCOUNTNO` | varchar | 17 | G/L account number |
| `TEXTINC` | smallint |  | Has a detailed description (1: Yes, 0: No) |
| `WFSTATUS` | int |  | Not in use |
| `KKUSAGE` | smallint |  | Credit card transactions |
| `COLLATRLLIMIT` | float |  | Collateral limit |
| `CURRATETYPE` | smallint |  | Exchange rate type |
| `IBAN` | varchar | 51 | IBAN |
| `CUTOFFDAY` | smallint |  | Statement cut-off day |
| `LASTPAYMENTDAY` | smallint |  | Last payment day |
| `CREDITCARDLIMIT` | float |  | Credit card limit |
| `CREDITCARDNO` | varchar | 25 | Credit card number |
| `POSTERMINALNUM` | varchar | 31 | POS terminal number |
| `BRANCH` | smallint |  | Division number |
| `ISPRECIOUSMETAL` | smallint |  | Precious metal account |
| `POSTERMINALNUM2` | varchar | 31 | POS terminal number 2 |
| `CRDTCRDEXPDATE` | datetime |  | Credit card expiry date |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) |  |

## LG_XXX_XX_BNFICHE

Bank slip headers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `DATE_` | datetime |  | Date |
| `FICHENO` | varchar | 9 | Slip number |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `BRANCH` | smallint |  | Division |
| `DEPARMENT` | smallint |  | Department |
| `TRCODE` | smallint |  | Transaction type (1: Bank transaction slip, 2: Transfer slip, 3: Incoming bank transfers, 4: Outgoing bank transfers) |
| `MODULENR` | smallint |  | Module number (6: Check/note; 7: Bank; 10: Cash desk) |
| `SOURCEFREF` | int |  | Linked slip reference |
| `ACCOUNTED` | smallint |  | Posted to G/L |
| `CANCELLED` | smallint |  | Canceled |
| `SIGN` | smallint |  | Debit/credit sign |
| `DEBITTOT` | float |  | Debit total |
| `CREDITTOT` | float |  | Credit total |
| `GENEXP1` | varchar | 51 | Description |
| `GENEXP2` | varchar | 51 | Description |
| `GENEXP3` | varchar | 51 | Description |
| `GENEXP4` | varchar | 51 | Description |
| `PRINTCNT` | smallint |  | Number of times printed |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `GENEXCTYP` | smallint |  | Currency type (general) |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `REPDEBIT` | float |  | Debit (RC) |
| `REPCREDIT` | float |  | Credit (RC) |
| `TEXTINC` | smallint |  | Contains a detailed description (1: Yes, 0: No) |
| `CANCELLEDACC` | smallint |  | G/L posting has been canceled |
| `WFSTATUS` | int |  | Not in use |
| `CRCARDWZD` | smallint |  | Created with the credit card wizard * |
| `BNACCOUNTREF` | int |  | Bank account reference |
| `TRANGRPNO` | varchar | 10 | Transaction group number (slip) |
| `PROJECTREF` | int |  | Project reference |
| `GENEXP5` | varchar | 51 | General description 5 |
| `GENEXP6` | varchar | 51 | General description 6 |
| `COLLATROLLREF` | int |  | Collateral slip reference |
| `COLLATTRNREF` | int |  | Collateral transaction reference |
| `BNCRREF` | int |  | Bank loan reference |
| `REFLECTED` | smallint |  | Reflected |
| `REFLACCFICHEREF` | int |  | Reflection accounting voucher reference |
| `CANCELLEDREFLACC` | smallint |  | Reflection accounting posting cancelled |
| `APPROVE` | smallint |  | Approval status |
| `APPROVEDATE` | datetime |  | Approval date |
| `COLLATCARDREF` | int |  | Collateral card reference |
| `SALESMANREF` | int |  | Salesperson reference |
| `LEASINGREF` | int |  | Leasing record reference |
| `OFFERREF` | int |  | Quotation reference |
| `PRINTDATE` | datetime |  | Print date |
| `FTIME` | int |  | Slip time |
| `STATUS` | smallint |  | Status |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, ORGLOGICREF, RECSTATUS, ORGLOGOID, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `BNACCOUNTREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `COLLATROLLREF` | [`LG_XXX_XX_COLLATRLROLL`](12-teminat.md#lg_xxx_xx_collatrlroll) | * |
| `COLLATTRNREF` | [`LG_XXX_XX_COLLATRLTRAN`](12-teminat.md#lg_xxx_xx_collatrltran) | * |
| `BNCRREF` | [`LG_XXX_BNCREDITCARD`](#lg_xxx_bncreditcard) | * |
| `REFLACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `COLLATCARDREF` | [`LG_XXX_XX_COLLATRLCARD`](12-teminat.md#lg_xxx_xx_collatrlcard) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `LEASINGREF` | [`LG_XXX_LEASINGREG`](15-sabit-kiymet.md#lg_xxx_leasingreg) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |

## LG_XXX_XX_BNFLINE

Bank transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `BANKREF` | int |  | Bank reference |
| `BNACCREF` | int |  | Bank account reference |
| `CLIENTREF` | int |  | Customer/vendor account reference |
| `ACCOUNTREF` | int |  | G/L account reference |
| `CENTERREF` | int |  | Cost center reference |
| `BNACCOUNTREF` | int |  | Bank G/L account reference |
| `BNCENTERREF` | int |  | Bank cost center reference |
| `VIRMANREF` | int |  | Transfer line reference |
| `SOURCEFREF` | int |  | Slip reference on the specified line |
| `TRANSTYPE` | smallint |  | Transaction type (bank account card type = 1, 3: Commercial account; bank account card type = 2, 4: Loan account) |
| `DATE_` | datetime |  | Date |
| `DEPARTMENT` | smallint |  | Department |
| `BRANCH` | smallint |  | Division |
| `SIGN` | smallint |  | Debit/credit sign |
| `TRCODE` | smallint |  | Transaction type (1: Bank transaction, 2: Transfer, 3: Incoming bank transfer, 4: Outgoing bank transfer, 5: Opening transaction) |
| `MODULENR` | smallint |  | Module number (6: Check/note; 7: Bank; 10: Cash desk) |
| `LINENR` | smallint |  | Line number |
| `SPECODE` | varchar | 11 | Special code |
| `CYPHCODE` | varchar | 11 | Authorization code |
| `TRANNO` | varchar | 9 | Transaction number |
| `DOCODE` | varchar | 9 | Document number |
| `LINEEXP` | varchar | 51 | Description |
| `ACCOUNTED` | smallint |  | Posted to G/L |
| `TRCURR` | smallint |  | TC type |
| `AMOUNT` | float |  | Amount |
| `TRRATE` | float |  | Transaction currency exchange rate |
| `TRNET` | float |  | Transaction currency amount |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTNET` | float |  | RC amount |
| `EXTENREF` | int |  | File extension reference |
| `ACCFICHEREF` | int |  | G/L slip reference |
| `PRINTCNT` | smallint |  | Number of times printed |
| `CANCELLED` | smallint |  | Canceled (0: No, 1: Yes) |
| `CLBNBRANCHNO` | varchar | 17 | Customer/vendor account bank number |
| `CLBNACCOUNTNO` | varchar | 17 | Customer/vendor account bank account number |
| `BNTRACKINGNO` | varchar | 21 | Bank tracking number |
| `TRNSTATE` | varchar |  | Transaction status |
| `TRADINGGRP` | varchar | 17 | Trading group |
| `LINEEXCTYP` | smallint |  | Currency type (line) |
| `DISCFLAG` | smallint |  | Discount line (yes / no) |
| `DISCRATE` | float |  | Discount rate |
| `VATRATE` | float |  | VAT rate |
| `ARCLOSEAMOUNT` | float |  | Unclear |
| `DISCACCREF` | int |  | Discount G/L account reference |
| `DISCCENREF` | int |  | Discount cost center reference |
| `VATRACCREF` | int |  | VAT G/L account reference |
| `VATRCENREF` | int |  | VAT cost center reference |
| `PAYMENTREF` | int |  | Payment plan reference |
| `BANKPROCTYPE` | smallint |  | Bank transaction type |
| `BANKPROCCODE` | smallint |  | Bank transaction code |
| `TRANSDUEDATE` | datetime |  | Transaction date |
| `OPSTAT` | smallint |  | Transaction status |
| `INFIDX` | float |  | Inflation index |
| `EXIMFICHENO` | varchar | 31 | Import/export slip no. |
| `BNTRANVATINC` | smallint |  | VAT included / excluded |
| `BNTRANVATRAT` | float |  | VAT rate |
| `BNTRANVATACCREF` | int |  | VAT G/L account reference |
| `BNTRANVATCENREF` | int |  | VAT cost center reference |
| `BNTRANVATTOT` | float |  | VAT amount |
| `CHEQINFO` | varchar | 121 | Check information |
| `EXIMINFOREF` | int |  | INVEXIMINFO reference |
| `EXIMINFOPAR` | float |  | Eximbank loan parity |
| `EXCREREF` | int |  | Export loan reference |
| `CRCARDWZD` | smallint |  | Created with the credit card wizard * |
| `COMSTYPE` | smallint |  | Commission type (1: Points commission; 2: Service commission) |
| `PROVISIONREF` | int |  | Provision reference * |
| `TRANGRPLINENO` | smallint |  | Transaction group number (slip line) |
| `PROJECTREF` | int |  | Project reference |
| `TRANGRPDATE` | datetime |  | Transaction group date |
| `TRANGRPNO` | varchar | 10 | Transaction group number (default) |
| `BANKREFNR` | varchar | 25 | Bank reference number |
| `CUSTOMDOCNR` | varchar | 17 | Customs document number * |
| `AFFECTCOLLATRL` | smallint |  | Affects collateral risk |
| `COLLATROLLREF` | int |  | Collateral slip reference |
| `COLLATTRNREF` | int |  | Collateral transaction reference |
| `COLLATCARDREF` | int |  | Collateral card reference |
| `GRPFIRMTRANS` | smallint |  | Intercompany (group company) transaction |
| `AFFECTRISK` | smallint |  | Affects risk |
| `BNCRREF` | int |  | Bank loan reference |
| `CSTRANSREF` | int |  | Cheque/promissory note transaction reference |
| `REFLECTED` | smallint |  | Reflected |
| `REFLACCFICHEREF` | int |  | Reflection accounting voucher reference |
| `IBAN` | varchar | 51 | IBAN |
| `BANKBRANCHS` | varchar | 25 | Bank branch |
| `BANKACCOUNTS` | varchar | 51 | Bank account number |
| `COSTACCOUNT` | varchar | 25 | Expense GL account code |
| `COSTACCREF` | int |  | Expense GL account reference |
| `COSTTOT` | float |  | Expense total |
| `BSMVTOT` | float |  | BSMV (banking and insurance transactions tax) amount |
| `BNBSMVACCREF` | int |  | BSMV GL account reference |
| `BNBSMVCENREF` | int |  | BSMV cost center reference |
| `REPCOSTTOT` | float |  | Expense total (reporting currency) |
| `REPBSMVTOT` | float |  | BSMV total (reporting currency) |
| `TRCOSTTOT` | float |  | Total expenses in transaction currency |
| `TRBSMVTOT` | float |  | Total BSMV (banking and insurance transaction tax) in transaction currency |
| `CLTRCURR` | smallint |  | Account transaction currency |
| `CLTRRATE` | float |  | Account transaction currency rate |
| `CLTRNET` | float |  | Net amount in account transaction currency |
| `SALESMANREF` | int |  | Salesperson reference |
| `BNINTACCREF` | int |  | Interest GL account reference |
| `BNINTCENREF` | int |  | Interest cost center reference |
| `BNKKDFACCREF` | int |  | KKDF GL account reference |
| `BNKKDFCENREF` | int |  | KKDF cost center reference |
| `CLFLINEREF` | int |  | Account transaction reference |
| `CLFICHEREF` | int |  | Customer/vendor account slip reference |
| `CRELETTERREF` | int |  | Letter of credit reference |
| `OFFERREF` | int |  | Quotation reference |
| `EMFLINEREF` | int |  | Accounting voucher line reference |
| `DOCDATE` | datetime |  | Document date |
| `PRINTDATE` | datetime |  | Print date |
| `CUSTTITLE` | varchar | 201 | Title (counterparty name) |
| `BNGPADDR` | varchar | 201 | Expense voucher address |
| `BNGPPLATE` | varchar | 17 | Expense voucher plate number |
| `BNGPTAXACCREF` | int |  | Expense voucher withholding tax GL account reference |
| `BNGPTAXCENREF` | int |  | Expense voucher withholding tax cost center reference |
| `BNGPFUNDACCREF` | int |  | Expense voucher fund share GL account reference |
| `BNGPFUNDCENREF` | int |  | Expense voucher fund share cost center reference |
| `BNGPOPTYPE` | smallint |  | Expense voucher item/service type |
| `BNGPINCOMETAXRAT` | float |  | Expense voucher withholding tax rate |
| `BNGPFUNDSHARERAT` | float |  | Expense voucher fund share rate |
| `STATUS` | smallint |  | Status |
| `TIME_` | int |  | Time |
| `SPECODE2` | varchar | 41 | Special code 2 |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF, ORGLOGOID, GUID`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) |  |
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `BNACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `BNCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `DISCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `DISCCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `VATRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATRCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `VIRMANREF` | [`LG_XXX_XX_BNFLINE`](#lg_xxx_xx_bnfline) |  |
| `SOURCEFREF` | [`LG_XXX_XX_BNFICHE`](#lg_xxx_xx_bnfiche) | MODULENR=7 AND TRCODE=BNFICHE.TRCODE |
| `SOURCEFREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | MODULENR=6 AND TRCODE="CSTRANS.TRCODE" + 5 |
| `SOURCEFREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) | MODULENR=10 AND TRCODE=1 |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `BNTRANVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNTRANVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](23-dis-ticaret.md#lg_xxx_xx_inveximinfo) | * |
| `COLLATROLLREF` | [`LG_XXX_XX_COLLATRLROLL`](12-teminat.md#lg_xxx_xx_collatrlroll) | * |
| `COLLATTRNREF` | [`LG_XXX_XX_COLLATRLTRAN`](12-teminat.md#lg_xxx_xx_collatrltran) | * |
| `COLLATCARDREF` | [`LG_XXX_XX_COLLATRLCARD`](12-teminat.md#lg_xxx_xx_collatrlcard) | * |
| `BNCRREF` | [`LG_XXX_BNCREDITCARD`](#lg_xxx_bncreditcard) | * |
| `CSTRANSREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | * |
| `REFLACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `COSTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNBSMVACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNBSMVCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `BNINTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNINTCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `BNKKDFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNKKDFCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `EMFLINEREF` | [`LG_XXX_XX_EMFLINE`](13-muhasebe.md#lg_xxx_xx_emfline) | * |
| `BNGPTAXACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNGPTAXCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `BNGPFUNDACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNGPFUNDCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

## LG_XXX_XX_BNTOTFIL

Monthly bank account totals

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Bank account reference |
| `TOTTYP` | smallint |  | Bank total type |
| `MONTH_` | smallint |  | Month |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `YEAR_` | smallint |  | Year |
| `BRANCH` | smallint |  | Division number |
| `DEPARTMENT` | smallint |  | Department number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARDREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) |  |

## LG_XXX_XX_GNTOTBN

General bank account totals

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CARDREF` | int |  | Bank account reference |
| `TOTTYP` | smallint |  | Bank total type |
| `DEBIT` | float |  | Debit |
| `CREDIT` | float |  | Credit |
| `BRANCH` | smallint |  | Division |
| `DEPARTMENT` | smallint |  | Department |

## LG_XXX_BNCREDITCARD

Bank credit cards (loan definitions)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `NAME_` | varchar |  | Name |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `CRCARDTYPE` | smallint |  | Credit card type * |
| `CREDITTYPE` | smallint |  | Loan type |
| `CRCALCTYPE` | smallint |  | Loan calculation type * |
| `GKSNO` | varchar |  | General loan agreement number * |
| `BEGDATE` | datetime |  | Start date |
| `ENDDATE` | datetime |  | End date |
| `TRCURR` | smallint |  | TC type |
| `TRTOTAL` | float |  | Credit (TC) |
| `TRRATECR` | float |  | Loan exchange rate * |
| `TRRATEACC` | float |  | G/L exchange rate * |
| `REPORTRATE` | float |  | RC exchange rate |
| `BNCRACCREF` | int |  | Loan bank account reference * |
| `BNCRREF` | int |  | Bank loan reference * |
| `BNACCREF` | int |  | Bank account reference |
| `BNREF` | int |  | Bank reference |
| `REPAYPLANREF` | int |  | Repayment plan reference |
| `INTRATE` | float |  | Interest rate |
| `INTTOTAL` | float |  | Interest amount |
| `BSMVRATE` | float |  | BSMV (banking and insurance transactions tax) rate |
| `BSMVTOTAL` | float |  | BSMV (banking and insurance transactions tax) amount |
| `KKDFRATE` | float |  | KKDF (Resource Utilization Support Fund levy) rate |
| `KKDFTOTAL` | float |  | KKDF (Resource Utilization Support Fund levy) amount |
| `COMMTOTAL` | float |  | Commission amount |
| `TEXTINC` | smallint |  | Has a detailed description |
| `BRANCH` | smallint |  | Division |
| `DUEDATE` | smallint |  | Due date |
| `REVERSEPAYMENT` | smallint |  | Reverse payment * |
| `PROJECTREF` | int |  | Project reference |
| `CREATEBNFICHE` | smallint |  | Create bank slip * |
| `PAYBEGDATE` | datetime |  | Payment start date |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `CRESTATUS` | smallint |  | Loan status * |
| `PPIASDEBT` | smallint |  | Treat prepaid interest as debt * |
| `STRUCTDATE` | datetime |  | Restructuring date * |
| `PERIODENDPAY` | smallint |  | Paid at period end * |
| `PARENTREF` | int |  | Parent record reference |
| `VALORCALC` | smallint |  | Value date calculation * |

System fields: `SITEID, RECSTATUS, ORGLOGICREF, CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | * |
| `REPAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

## LG_XXX_BNCREPAYTR

Bank loan repayment transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CREDITREF` | int |  | Loan reference |
| `PERNR` | smallint |  | Period number * |
| `TRANSTYPE` | smallint |  | Transaction type |
| `PARENTREF` | int |  | Parent record reference |
| `DUEDATE` | datetime |  | Due date |
| `OPRDATE` | datetime |  | Operation date |
| `LINENR` | smallint |  | Line number |
| `TOTAL` | float |  | Total |
| `INTTOTAL` | float |  | Interest amount |
| `BSMVTOTAL` | float |  | BSMV (banking and insurance transactions tax) amount |
| `KKDFTOTAL` | float |  | KKDF (Resource Utilization Support Fund levy) amount |
| `BNFCHREF` | int |  | Bank slip reference |
| `MODIFIED` | smallint |  | Modified |
| `BNACCREF` | int |  | Bank account reference |
| `TRRATECR` | float |  | Loan exchange rate * |
| `TRRATEACC` | float |  | G/L exchange rate * |
| `EARLYINTRATE` | float |  | Early payment interest |
| `EARLYINTTOT` | float |  | Early payment interest amount |
| `LATEINTRATE` | float |  | Late interest rate |
| `LATEINTTOT` | float |  | Late interest amount |
| `ORGLOGICALREF` | int |  | Original record reference |
| `WFSTATUS` | int |  | Workflow status |
| `LINEEXP` | varchar |  | Line description |
| `INTRATE` | float |  | Interest rate |
| `BSMVRATE` | float |  | BSMV (banking and insurance transactions tax) rate |
| `FROMCREDITCLOSE` | smallint |  | Created from loan closing * |
| `TRANLINEEXP` | varchar |  | Transaction line description |
| `TRANSPECODE` | varchar |  | Transaction special code |
| `SINTRATE` | float |  | Standard interest rate * |
| `SBSMVRATE` | float |  | Standard BSMV rate * |
| `STRUCTED` | smallint |  | Restructured * |
| `BNCRPARENTREF` | int |  | Parent loan reference * |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BNFCHREF` | [`LG_XXX_XX_BNFICHE`](#lg_xxx_xx_bnfiche) | * |
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | * |

## LG_XXX_CREDITLETTERS

Letters of credit

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `TYP` | smallint |  | Type |
| `LETTERNR` | varchar |  | Letter of credit number |
| `ISSUEDATE` | datetime |  | Date issued |
| `DUEDATE` | datetime |  | Due date |
| `DOCDELIVERYDATE` | datetime |  | Document delivery date |
| `POLICYDUE` | datetime |  | Bill of exchange maturity * |
| `SPECODE` | varchar |  | Special code |
| `CYPHCODE` | varchar |  | Authorization code |
| `EXPLAIN` | varchar |  | Description |
| `EXIMFICHEREF` | int |  | Foreign trade slip reference * |
| `CURRENCYTYPE` | smallint |  | Currency type |
| `CURRENCYRATE` | float |  | Currency exchange rate |
| `CURRTOTAL` | float |  | Foreign currency amount * |
| `REPORTRATE` | float |  | RC exchange rate |
| `REPORTNET` | float |  | RC amount |
| `TOTAL` | float |  | Total |
| `SENDLTDFLAG` | smallint |  | Shipment limit flag * |
| `TRANSFERFLAG` | smallint |  | Transferable * |
| `RETURNFLAG` | smallint |  | Return flag * |
| `CONFIRMFLAG` | smallint |  | Confirmed |
| `INSURANCERANGE` | smallint |  | Insurance coverage * |
| `USAGETYPE` | smallint |  | Usage type * |
| `BANKREF` | int |  | Bank reference |
| `BNACCREF` | int |  | Bank account reference |
| `REFERENCENR` | varchar |  | Reference number |
| `INFOBANKNAME` | varchar |  | Advising bank name * |
| `INFOBANKADDR1` | varchar |  | Advising bank address 1 * |
| `INFOBANKADDR2` | varchar |  | Advising bank address 2 * |
| `CONFBANKNAME` | varchar |  | Confirming bank name |
| `CONFBANKADDR1` | varchar |  | Confirming bank address 1 |
| `CONFBANKADDR2` | varchar |  | Confirming bank address 2 |
| `PAYMENTTYPE` | smallint |  | Payment type |
| `RAMSBANKNAME` | varchar |  | Reimbursing bank name * |
| `RAMSBANKADDR1` | varchar |  | Reimbursing bank address 1 * |
| `RAMSBANKADDR2` | varchar |  | Reimbursing bank address 2 * |
| `EXPINFLAG` | smallint |  | Domestic expense flag * |
| `EXPOUTFLAG` | smallint |  | Foreign expense flag * |
| `INFOBANKCOMMFLAG` | smallint |  | Advising bank commission flag * |
| `COMMASTBANK` | float |  | Issuing bank commission * |
| `COMINFOBANK` | float |  | Advising bank commission * |
| `DELIVERYPLACE` | varchar |  | Place of delivery |
| `DELIVERYDATE` | datetime |  | Date of delivery |
| `DELIVERYADDR` | varchar |  | Delivery address |
| `CREDITREF` | int |  | Loan reference * |
| `CREDITTOTAL` | float |  | Loan amount * |
| `CREDITCRATE` | float |  | Loan commission rate * |
| `FRGTYPCOD` | varchar |  | Transport type code |
| `STATUS` | smallint |  | Status |
| `REVOLVING` | smallint |  | Revolving letter of credit |
| `BACKTOBACK` | smallint |  | Back-to-back letter of credit |
| `STANDBY` | smallint |  | Standby letter of credit * |
| `REDCLAUSE` | smallint |  | Red clause letter of credit |
| `GREENCLAUSE` | smallint |  | Green clause letter of credit |
| `TEXTINC` | smallint |  | Has a detailed description |
| `GUID` | varchar |  | Unique record identifier (GUID) |
| `INSTALLDATE` | datetime |  | Installation date * |
| `LASTINSTALLDATE` | datetime |  | Last installation date * |
| `CLIENTREF` | int |  | Customer/vendor account reference |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC, SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) | * |
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

## L_BANKCODE

Bank codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CNTRNR` | int |  | Country number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `EDICODE` | varchar |  | EDI code |
| `BICODE` | varchar |  | BIC/SWIFT code |
| `CORRPACC` | varchar |  | Correspondent account * |
| `VOEN` | varchar |  | Tax number (Azerbaijan VÖEN) |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

## L_BNBRANCH

Bank branches

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record number |
| `CODE` | varchar |  | Code |
| `NAME` | varchar |  | Name/description |
| `CNTRNR` | int |  | Country number |
| `BANKREF` | int |  | Bank reference |
| `EDICODE` | varchar |  | EDI code |

System fields: `SITEID, RECSTATUS, ORGLOGICREF`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) | * |

## LG_XXX_BNCRROTINTRATE

Bank loan floating interest rates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOGICALREF` | int |  | Record ID (primary key) |
| `BNREF` | int |  | Bank reference |
| `BNACCREF` | int |  | Bank account reference |
| `CREDITREF` | int |  | Bank loan reference |
| `DATE_` | datetime |  | Date |
| `RATE` | float |  | Rate |

System fields: `CAPIBLOCK_CREATEDBY, CAPIBLOCK_CREADEDDATE, CAPIBLOCK_CREATEDHOUR, CAPIBLOCK_CREATEDMIN, CAPIBLOCK_CREATEDSEC, CAPIBLOCK_MODIFIEDBY, CAPIBLOCK_MODIFIEDDATE, CAPIBLOCK_MODIFIEDHOUR, CAPIBLOCK_MODIFIEDMIN, CAPIBLOCK_MODIFIEDSEC`

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | * |
