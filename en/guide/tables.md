# Tiger: Most Used Tables and Codes

[← Home](../README.md) · [Türkçe](../../tiger/tablolar.md)

## How to read table names

| Pattern | Meaning | Example |
|---|---|---|
| `LG_XXX_XX_TABLE` | Transaction table for a company and period | `LG_001_01_INVOICE` |
| `LG_XXX_TABLE` | Card/definition table for a company | `LG_001_CLCARD` |
| `LG_TABLE`, `L_TABLE` | Table shared by all companies | `L_CAPIFIRM` |

`XXX` is the company number and `XX` is the period number.

## Main tables

| Table | Contents | Key fields |
|---|---|---|
| [`LG_XXX_CLCARD`](../modules/03-cari.md#lg_xxx_clcard) | Customer/vendor account cards | `CODE`, `DEFINITION_`, `TAXNR` |
| [`LG_XXX_XX_CLFLINE`](../modules/03-cari.md#lg_xxx_xx_clfline) | Customer/vendor account transactions | `CLIENTREF`, `DATE_`, `MODULENR`, `TRCODE`, `SIGN`, `AMOUNT` |
| [`LG_XXX_ITEMS`](../modules/01-malzeme.md#lg_xxx_items) | Material cards | `CODE`, `NAME`, `CARDTYPE`, `STGRPCODE` |
| [`LG_XXX_XX_STFICHE`](../modules/01-malzeme.md#lg_xxx_xx_stfiche) | Material slip and delivery note headers | `TRCODE`, `FICHENO`, `DATE_`, `INVOICEREF` |
| [`LG_XXX_XX_STLINE`](../modules/01-malzeme.md#lg_xxx_xx_stline) | Invoice, delivery note and slip lines | `STOCKREF`, `INVOICEREF`, `STFICHEREF`, `LINETYPE`, `AMOUNT`, `PRICE`, `LINENET` |
| [`LG_XXX_XX_STINVTOT`](../modules/01-malzeme.md#lg_xxx_xx_stinvtot) | Daily warehouse totals | `STOCKREF`, `INVENNO`, `DATE_`, `ONHAND` |
| [`LG_XXX_XX_INVOICE`](../modules/04-fatura.md#lg_xxx_xx_invoice) | Invoice headers | `TRCODE`, `FICHENO`, `DATE_`, `CLIENTREF`, `NETTOTAL` |
| [`LG_XXX_XX_ORFICHE`](../modules/05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | Order headers | `TRCODE`, `FICHENO`, `DATE_`, `CLIENTREF`, `STATUS` |
| [`LG_XXX_XX_ORFLINE`](../modules/05-siparis-ve-talep.md#lg_xxx_xx_orfline) | Order lines | `ORDFICHEREF`, `STOCKREF`, `AMOUNT`, `SHIPPEDAMOUNT` |
| [`LG_XXX_XX_CSCARD`](../modules/08-cek-ve-senet.md#lg_xxx_xx_cscard) | Checks and promissory notes | `DOC`, `CURRSTAT`, `DUEDATE`, `AMOUNT` |
| [`LG_XXX_XX_KSLINES`](../modules/09-kasa.md#lg_xxx_xx_kslines) | Cash desk transactions | `CARDREF`, `DATE_`, `TRCODE`, `SIGN`, `AMOUNT` |
| [`LG_XXX_XX_BNFLINE`](../modules/10-banka.md#lg_xxx_xx_bnfline) | Bank transactions | `BNACCREF`, `DATE_`, `TRCODE`, `SIGN`, `AMOUNT` |
| [`LG_XXX_XX_PAYTRANS`](../modules/11-odeme-ve-nakit-akisi.md#lg_xxx_xx_paytrans) | Payments/collections and debt closing | `CARDREF`, `DATE_`, `TOTAL`, `PAID` |
| [`LG_XXX_EMUHACC`](../modules/13-muhasebe.md#lg_xxx_emuhacc) | Chart of accounts | `CODE`, `DEFINITION_` |
| [`LG_XXX_XX_EMFLINE`](../modules/13-muhasebe.md#lg_xxx_xx_emfline) | G/L slip lines | `ACCOUNTREF`, `ACCFICHEREF`, `DATE_`, `DEBIT`, `CREDIT` |

## Invoice types (`INVOICE.TRCODE`)

| Code | Invoice |
|---|---|
| 1 | Purchase |
| 2 | Retail sales return |
| 3 | Wholesale return |
| 4 | Service received |
| 5 | Proforma received |
| 6 | Purchase return |
| 7 | Retail sales |
| 8 | Wholesale |
| 9 | Service issued |
| 10 | Proforma issued |
| 13 | Price difference received |
| 14 | Price difference issued |
| 26 | Farmer receipt |

## Material slip types (`STFICHE.TRCODE`, `STLINE.TRCODE`)

| Code | Slip |
|---|---|
| 1 | Purchase delivery note |
| 2 | Retail sales return delivery note |
| 3 | Wholesale return delivery note |
| 4 | Outgoing consignment return delivery note |
| 5 | Incoming consignment delivery note |
| 6 | Purchase return delivery note |
| 7 | Retail sales delivery note |
| 8 | Wholesale delivery note |
| 9 | Outgoing consignment delivery note |
| 10 | Incoming consignment return delivery note |
| 11 | Scrap slip |
| 12 | Consumption slip |
| 13 | Receipt from production slip |
| 14 | Opening balance slip |
| 25 | Warehouse transfer slip |
| 26 | Farmer delivery note |
| 50 | Count surplus slip |
| 51 | Count shortage slip |

## Line types (`STLINE.LINETYPE`)

| Code | Line |
|---|---|
| 0 | Material |
| 1 | Promotion |
| 2 | Discount |
| 3 | Expense |
| 4 | Service |
| 5 | Deposit |
| 6 | Mixed package |
| 7 | Mixed package line |
| 8 | Fixed asset |
| 9 | Additional material |
| 10 | Material class |
| 11 | Subcontracting |

## Checks and promissory notes (`CSCARD`)

`DOC`: 1 customer check, 2 customer note, 3 own check, 4 own note payable.

| `CURRSTAT` | Status |
|---|---|
| 1 | In portfolio |
| 2 | Endorsed |
| 3 | Given as collateral |
| 4 | Sent for collection |
| 5 | Protested and sent for collection |
| 6 | Returned |
| 7 | Protested |
| 8 | Collected |
| 9 | Own check |
| 10 | Own note payable |
| 11 | Bounced |
| 12 | Uncollectible |

## Debit and credit

In customer/vendor account, cash desk and bank transactions, `SIGN` is 0 for debit and 1 for credit.
