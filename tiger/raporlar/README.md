# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Cari yaşlandırma](01-cari-yaslandirma.sql) | Açık alacağın vadeye göre 30/60/90 gün dağılımı |
| [Vadesi geçen alacaklar](02-vadesi-gecen-alacaklar.sql) | Vadesi geçmiş bakiyesi olan cariler |
| [Ambar bazında stok](03-ambar-bazinda-stok.sql) | Her ambardaki fiili stok |
| [Malzeme bazında kârlılık](04-malzeme-karliligi.sql) | Net satış, maliyet ve kâr yüzdesi |
| [KDV listesi](05-kdv-listesi.sql) | Fatura türü ve orana göre matrah ve KDV |
| [Hareketsiz stoklar](06-hareketsiz-stoklar.sql) | Uzun süredir çıkışı olmayan malzemeler |
| [Aylık satış](07-aylik-satis.sql) | Ay bazında satış, iade ve net satış |
| [Müşteri bazında ciro](08-musteri-ciro.sql) | Müşterilerin cirosu ve toplamdaki payı |
| [Stok devir hızı](09-stok-devir-hizi.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](10-satinalma-performansi.sql) | Satıcı bazında zamanında teslim, gecikme ve karşılama oranı |
| [KDV kontrolü](11-kdv-kontrolu.sql) | Kayıtlı KDV ile orandan hesaplanan KDV arasındaki farklar |

- `001` firma, `01` dönem numarasıdır; kendinize göre değiştirin.
- Tarihleri her dosyanın başındaki `DECLARE` satırlarından değiştirin.
- Sorgular yalnızca seçtiğiniz dönemi okur. Önceki dönemler, devir fişi yoksa sonuca girmez.
- Sorgular yalnızca okuma yapar.
- Sorgular uydurma örnek veriyle, SQL Server dışında bir veritabanına çevrilerek sınandı. Sonuçları kendi Tiger raporlarınızla karşılaştırmadan kullanmayın.
