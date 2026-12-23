# Kendi Veritabanınızla Doğrulama

[← Ana sayfa](../README.md)

Rehberdeki tablo ve alan adlarını kendi Tiger sürümünüzle karşılaştırabilirsiniz.

1. [semayi-listele.sql](semayi-listele.sql) dosyasındaki firma ve dönem numarasını değiştirin, SQL Server Management Studio'da Tiger veritabanında çalıştırın.
2. Sonucu CSV olarak kaydedin (*Results* alanına sağ tık → *Save Results As*). Başlıkların dahil olması gerekir: *Tools → Options → Query Results → SQL Server → Results to Grid → Include column headers*.
3. Python yüklüyse karşılaştırın:

```
python dogrulama/karsilastir.py sema.csv
```

Araç; eksik ve fazla alanları, farklı tip ve uzunlukları, sizde bulunan `†` işaretli alanları `fark-raporu.md` dosyasına yazar. Açıklamaların doğruluğunu göstermez.

> Sorgu kayıt içeriği okumaz ama firmanıza özel tablo veya alan adları varsa çıktıda görünür. CSV'yi herkese açık paylaşmadan önce gözden geçirin.
