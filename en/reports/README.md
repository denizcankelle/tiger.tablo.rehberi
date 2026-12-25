# Ready-Made Reports

[← Home](../README.md) · [Türkçe](../../tiger/raporlar/README.md)

| Report | What it shows |
|---|---|
| [Customer/vendor aging](01-cari-yaslandirma.sql) | Open receivables split into 30/60/90 days by due date |
| [Overdue receivables](02-vadesi-gecen-alacaklar.sql) | Accounts with an overdue balance |
| [Stock by warehouse](03-ambar-bazinda-stok.sql) | Actual stock in each warehouse |
| [Profitability by material](04-malzeme-karliligi.sql) | Net sales, cost and profit percentage |
| [VAT list](05-kdv-listesi.sql) | VAT base and VAT by invoice type and rate |
| [Slow-moving stock](06-hareketsiz-stoklar.sql) | Materials without an issue for a long time |
| [Monthly sales](07-aylik-satis.sql) | Sales, returns and net sales by month |
| [Revenue by customer](08-musteri-ciro.sql) | Customer revenue and share of the total |
| [Inventory turnover](09-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](10-satinalma-performansi.sql) | On-time delivery, delay and fill rate by vendor |
| [VAT check](11-kdv-kontrolu.sql) | Differences between recorded VAT and VAT calculated from the rate |
| [Open orders](12-acik-siparisler.sql) | Customer orders not shipped yet and days late |
| [Trial balance](13-mizan.sql) | Debit, credit and balance by account |
| [Cash balances](14-kasa-bakiyeleri.sql) | Cash in, cash out and balance by cash account |
| [Bank balances](15-banka-bakiyeleri.sql) | Balance by bank account |
| [Checks and notes on hand](16-cek-senet-portfoyu.sql) | Customer checks and notes by status and due month |
| [Items below minimum stock](17-asgari-stok.sql) | Items below the minimum level by warehouse |
| [Best-selling items](18-en-cok-satan-malzemeler.sql) | Top 20 items by net sales |
| [Sales by salesperson](19-satis-elemani-cirosu.sql) | Net sales and share by salesperson |
| [Dispatch notes not invoiced](20-faturalanmamis-irsaliyeler.sql) | Sales dispatch notes without an invoice and days waiting |
| [Account statement](21-cari-ekstre.sql) | Movements of an account with a running balance |

- `001` is the company number and `01` is the period number; change them to your own.
- Change the dates in the `DECLARE` lines or in the `P` section at the top of each file.
- The queries read only the period you choose. Earlier periods are not included unless there is an opening balance slip.
- The queries only read data.
- The queries were tested with made-up sample data, converted to a database other than SQL Server. Compare the results with your own Tiger reports before you rely on them.
