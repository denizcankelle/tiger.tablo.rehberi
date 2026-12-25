[Türkçe](../README.md)

# Logo Tiger Tables

A reference to the tables of the Logo Tiger database, grouped by module. Logo Tiger is a Turkish ERP system that runs on SQL Server. 607 tables and 15,485 fields with their types, descriptions, relationships and indexes. 68 more payroll tables are listed by name and purpose.

> **Note:** Some of the descriptions were prepared with the help of AI. This project is not official Logo Yazılım documentation and may contain errors. Tables can change by version; check them in your own database before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/tiger.tablo.rehberi/en/)** (works on phones too)

## Modules

| Module | Tables |
|---|---|
| [Material Management](modules/01-malzeme.md) | 42 |
| [Units, Barcodes and Variants](modules/02-birim-ve-varyant.md) | 12 |
| [Customer/vendor account](modules/03-cari.md) | 15 |
| [Invoice](modules/04-fatura.md) | 10 |
| [Orders, Requisitions and Quotations](modules/05-siparis-ve-talep.md) | 15 |
| [Sales Definitions, Prices and Campaigns](modules/06-satis-ve-fiyat.md) | 19 |
| [Service](modules/07-hizmet.md) | 4 |
| [Checks and Promissory Notes](modules/08-cek-ve-senet.md) | 4 |
| [Cash Desk](modules/09-kasa.md) | 5 |
| [Banking and Loans](modules/10-banka.md) | 12 |
| [Payments, Collections and Cash Flow](modules/11-odeme-ve-nakit-akisi.md) | 12 |
| [Collateral](modules/12-teminat.md) | 4 |
| [General Ledger](modules/13-muhasebe.md) | 26 |
| [Budget](modules/14-butce.md) | 10 |
| [Fixed Assets and Leasing](modules/15-sabit-kiymet.md) | 16 |
| [Production Definitions](modules/16-uretim-tanimlari.md) | 43 |
| [Production Operations](modules/17-uretim-islemleri.md) | 14 |
| [MRP and Planning](modules/18-mrp.md) | 6 |
| [Costing and Overheads](modules/19-maliyet.md) | 28 |
| [Quality Control](modules/20-kalite-kontrol.md) | 6 |
| [Maintenance](modules/21-bakim.md) | 8 |
| [Distribution and Shipping](modules/22-dagitim-ve-sevkiyat.md) | 13 |
| [Foreign Trade](modules/23-dis-ticaret.md) | 26 |
| [e-Documents](modules/24-e-belge.md) | 23 |
| [Taxes and Tax Returns](modules/25-vergi-ve-beyanname.md) | 10 |
| [Vendors and Vendor Evaluation](modules/26-tedarikci-degerlendirme.md) | 11 |
| [CRM](modules/27-crm.md) | 22 |
| [Workflow and Approval](modules/28-is-akisi-ve-onay.md) | 13 |
| [Project](modules/29-proje.md) | 1 |
| [General Definitions](modules/30-genel-tanimlar.md) | 22 |
| [Documents, History and Design](modules/31-dokuman-ve-gecmis.md) | 32 |
| [Reporting](modules/32-raporlama.md) | 13 |
| [System and Administration](modules/33-sistem.md) | 68 |
| [Payroll and Human Resources (Bordro Plus)](modules/34-bordro.md) | 110 |

## Other files

- [List of all tables](https://denizcankelle.github.io/tiger.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Versions and changes](CHANGELOG.md)
- [Quick start: most used tables and codes](guide/tables.md)
- [Ready-made reports](reports/README.md): 21 reports; aging, account statement, open orders, trial balance, cash, bank, checks and notes, stock by warehouse, profitability, VAT, inventory turnover, purchasing performance, VAT check and more
- How to: [Logo Tiger: open orders query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/logo-tiger-acik-siparisler.html), [Logo Tiger: customer and vendor balance query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/logo-tiger-cari-bakiye.html), [Logo Tiger: account statement query with running balance](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/logo-tiger-cari-ekstre.html), [Logo Tiger: sales invoice query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/logo-tiger-satis-faturalari.html), [Logo Tiger: which table holds the stock balance?](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/logo-tiger-stok-bakiyesi.html), [Logo Tiger TRCODE list: invoice and material slip types](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/logo-tiger-trcode-kodlari.html)
- [Example queries](guide/example-queries.sql)
- [Table relationships](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/logo-tiger.html))
- [Common mistakes](guide/common-mistakes.md)
- [Checking against your own database](guide/verification.md)

Other guides: [Netsis](https://github.com/denizcankelle/netsis.tablo.rehberi), [SAP S/4HANA](https://github.com/denizcankelle/sap.hana.tablo.rehberi)

Search all programs at once and compare tables: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- In table names `XXX` is the company number and `XX` is the period number: `LG_XXX_XX_INVOICE` → `LG_001_01_INVOICE`.
- Descriptions ending in `*` were interpreted only from the table or field name; verify them before use.
- Fields ending in `†` appear only in an old version's table list; your version may not have them.
- Fields ending in `‡` exist in newer versions. They were added because open source Tiger software uses them; check their types and codes in your own version.
- Text lengths come from old version documentation; they may be longer in newer versions.
- RC means reporting currency, TC means transaction currency.
- IFRS and VUK are parallel accounting bases; VUK is the Turkish Tax Procedure Law.
- Fields whose names end in `REF` usually point to the `LOGICALREF` field of another table.
- The example queries only read data.

### Terms

| Logo term | In this guide |
|---|---|
| Cari hesap | Customer/vendor account |
| Fiş | Slip (a transaction document) |
| İrsaliye | Delivery note |
| İşyeri | Division |
| Ambar, stok yeri | Warehouse, storage location |
| Çek, senet, bordro | Check, promissory note, check/note slip |
| Muhasebeleştirme | Posting to the general ledger (G/L) |
| Tevkifat | VAT withholding |
| Stopaj | Withholding tax |
| Karma koli | Mixed package |
| Müstahsil makbuzu | Farmer receipt (issued when buying from a farmer) |

### System fields

These fields are common to many tables and are listed in a single line on the module pages.

| Field | Description |
|---|---|
| `SITEID` | Data center number |
| `RECSTATUS` | Record status |
| `ORGLOGICREF` | Reference of the original record |
| `CAPIBLOCK_CREATEDBY` | User who created the record |
| `CAPIBLOCK_CREADEDDATE` | Creation date (the field name is spelled this way in the database too) |
| `CAPIBLOCK_CREATEDHOUR`, `MIN`, `SEC` | Creation hour, minute, second |
| `CAPIBLOCK_MODIFIEDBY` | User who last modified the record |
| `CAPIBLOCK_MODIFIEDDATE` | Last modification date |
| `CAPIBLOCK_MODIFIEDHOUR`, `MIN`, `SEC` | Last modification hour, minute, second |

## Sources

This guide was compiled from the open source projects below. The texts were merged and edited, missing descriptions were added, and everything was then translated into English.

- [canberkdoger/logo-tiger-araclar](https://github.com/canberkdoger/logo-tiger-araclar), MIT ([license text](../lisanslar/MIT-logo-tiger-araclar.txt))
- [ugurozpinar/Logo](https://github.com/ugurozpinar/Logo), Apache 2.0 ([license text](../lisanslar/Apache-2.0.txt))
- [serkansonmez/LogoSQL](https://github.com/serkansonmez/LogoSQL), GPL 3.0: used to check field names and codes in the payroll tables; no text or code was taken
- [Data transfer tables (November 2012)](https://www.sdmyazilim.com.tr/var/uploads/1500538501-aktarimlar.pdf), Logo: field names of 25 payroll tables only; descriptions were written here
- [kadirbxs/logo-tiger-docs](https://github.com/kadirbxs/logo-tiger-docs), CC BY 4.0 ([license](https://creativecommons.org/licenses/by/4.0/)): used to check field names against the schema of a Tiger 3 database, and for new fields and their descriptions. The texts were shortened and edited

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/tiger.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real customer data, passwords or connection details. English descriptions are kept in `ceviri/en.json`; the pages in `en/modules` are generated from it. After a change run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order.

## License

[Apache 2.0](../LICENSE). The notices of the source projects are in the [NOTICE](../NOTICE) file.

Logo and Tiger are trademarks of their respective owners.
