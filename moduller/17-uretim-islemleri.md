# Üretim İşlemleri Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_PRODORD`](#lg_xxx_prodord) | Üretim emirleri | 150 |
| [`LG_XXX_DISPLINE`](#lg_xxx_displine) | İş emirleri | 113 |
| [`LG_XXX_PREVDISPLINE`](#lg_xxx_prevdispline) | İş emirleri arasındaki öncelik bağlantıları | 9 |
| [`LG_XXX_POLINE`](#lg_xxx_poline) | Üretim emri satırları | 69 |
| [`LG_XXX_PARAMASGN`](#lg_xxx_paramasgn) | Üretim emri parametreleri | 4 |
| [`LG_XXX_PEGGING`](#lg_xxx_pegging) | Üretim emri ve sipariş bağlantıları | 21 |
| [`LG_XXX_XX_PROCUREMENT`](#lg_xxx_xx_procurement) | Üretimin malzeme karşılama kayıtları | 43 |
| [`LG_XXX_OCCUPATION`](#lg_xxx_occupation) | İş emirlerinin kaynak kullanımları | 27 |
| [`LG_XXX_OCCUPATN`](#lg_xxx_occupatn) | İş emirlerine atanan çalışan ve araçlar | 20 |
| [`LG_XXX_DSPLNOPCMPPG`](#lg_xxx_dsplnopcmppg) | İş emri operasyon tamamlama kayıtları * | 10 |
| [`LG_XXX_STOPTRANS`](#lg_xxx_stoptrans) | İş emri durma hareketleri | 17 |
| [`LG_XXX_ITMWSTOT`](#lg_xxx_itmwstot) | Malzemelerin iş istasyonu toplamları | 19 |
| [`LG_XXX_XX_ITMWSTOT`](#lg_xxx_xx_itmwstot) | Malzemelerin iş istasyonu toplamları (dönem bazında) | 21 |
| [`LG_XXX_POACCREF`](#lg_xxx_poaccref) | Üretim emri muhasebe bağlantıları | 9 |

## LG_XXX_PRODORD

Üretim emirleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHETYPE` | smallint |  | Fiş türü |
| `FICHENO` | varchar | 17 | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `GENEXP1` | varchar | 51 | Genel Açıklama 1 |
| `GENEXP2` | varchar | 51 | Genel Açıklama 2 |
| `GENEXP3` | varchar | 51 | Genel Açıklama 3 |
| `GENEXP4` | varchar | 51 | Genel Açıklama 4 |
| `RELEASED` | smallint |  | Serbest bırakılmış (0: Hayır 1: Evet) |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `PRIORITY` | smallint |  | Öncelik |
| `METHOD` | smallint |  | Metod (0: Geri 1: Ileri) |
| `SCHEDULED` | smallint |  | Çizelgelenen |
| `PARTIALDEL` | smallint |  | Ambardan parçalı malzeme çekişi |
| `DIFFWHOUSEUSE` | smallint |  | Farklı ambar kullanımı |
| `AUTOMTRISSUE` | smallint |  | Otomatik Malzeme Çekişi |
| `REWORK` | smallint |  | Yeniden çalışılabilir |
| `ROUTINGREF` | int |  | Üretim rotası referansı |
| `MASTERREF` | int |  | Ürün Reçetesi Referansı |
| `REVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `UOMREF` | int |  | Birim referansı |
| `USETREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Çevrim Katsayısı |
| `UINFO2` | float |  | Çevrim Katsayısı |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `PLNAMOUNT` | float |  | Planlanan miktar |
| `ACTAMOUNT` | float |  | Gerçekleşen Miktar |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `DUEDATE` | datetime |  | Vade |
| `STOPDATE` | datetime |  | Durma tarihi |
| `STARTDATE` | datetime |  | Yeniden başlama tarihi |
| `PLNBEGDATE` | datetime |  | Planlanan başlangıç tarihi |
| `PLNENDDATE` | datetime |  | Planlanan bitiş tarihi |
| `PLNDURATION` | float |  | Planlanan süre |
| `ACTBEGDATE` | datetime |  | Gerçekleşen Başlangıç Zamanı |
| `ACTENDDATE` | datetime |  | Gerçekleşen Bitiş Tarihi |
| `ACTDURATION` | float |  | Gerçekleşen Süre |
| `STATUS` | smallint |  | Durumu |
| `STDMATERIALCOST` | float |  | Standart malzeme maliyeti |
| `STDEQUIPTCOST` | float |  | Standart araç maliyeti |
| `STDWSCOST` | float |  | Standart iş istasyonu maliyeti |
| `STDLABORCOST` | float |  | Standart işgücü maliyeti |
| `STDOVERHCOST` | float |  | Standart genel gider payı |
| `STDTOTALCOST` | float |  | Standart toplam maliyet |
| `ACTMATERIALCOST` | float |  | Gerçekleşen Malzeme Maliyeti |
| `ACTEQUIPTCOST` | float |  | Gerçekleşen Araç Maliyeti |
| `ACTWSCOST` | float |  | Gerçekleşen İş İstasyonu Maliyeti |
| `ACTLABORCOST` | float |  | Gerçekleşen Çalışan Maliyeti |
| `ACTOVERHCOST` | float |  | Gerçekleşen Genel Gider Payı |
| `ACTTOATLCOST` | float |  | Gerçekleşen toplam maliyet |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı |
| `STDMATERIALRPCOST` | float |  | RD standart malzeme maliyeti |
| `STDEQUIPTRPCOST` | float |  | RD standart araç maliyeti |
| `STDWSRPCOST` | float |  | RD standart iş istasyonu maliyeti |
| `STDLABORRPCOST` | float |  | RD standart işgücü maliyeti |
| `STDOVERHRPCOST` | float |  | RD standart genel gider payı |
| `STDTOTALRPCOST` | float |  | RD standart toplam maliyet |
| `ACTTOTALCOST` | float |  | Gerçekleşen Toplam Maliyet |
| `ACTMATERIALRPCOST` | float |  | Raporlama dövizi gerçekleşen malzeme maliyeti |
| `ACTEQUIPTRPCOST` | float |  | Raporlama dövizi gerçekleşen araç maliyeti |
| `ACTWSRPCOST` | float |  | Raporlama dövizi gerçekleşen ambar maliyeti |
| `ACTLABORRPCOST` | float |  | Raporlama dövizi gerçekleşen işgücü maliyeti |
| `ACTOVERHRPCOST` | float |  | Raporlama dövizi gerçekleşen genel gider payı |
| `ACTTOTALRPCOST` | float |  | Raporlama dövizi gerçekleşen toplam maliyet |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `NEEDRELEASE` | smallint |  | Serbest Bırakma Durumu Gerekli |
| `NEEDPROCURE` | smallint |  | Tedarik Durumu Gerekli |
| `PROCURED` | smallint |  | Temin edilen |
| `BEGTIME` | int |  | Başlangıç Zamanı |
| `ENDTIME` | int |  | Bitiş Tarihi |
| `PLNBEGTIME` | int |  | Planlanan başlangıç zamanı |
| `PLNENDTIME` | int |  | Planlanan bitiş zamanı |
| `ACTBEGTIME` | int |  | Gerçekleşen Başlama Zamanı |
| `ACTENDTIME` | int |  | Gerçekleşen Bitiş Zamanı |
| `PRINTCNT` | smallint |  | Basılmış Olanların Sayısı |
| `STDACCOUNTED` | smallint |  | Planlanan fişler (muhasebeleşen) |
| `ACTACCOUNTED` | smallint |  | Hesaplanan Güncel Fişler |
| `GROSSUINFO1` | float |  | Brüt Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Çevrim Katsayısı 2 |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `CHKRESCAP` | smallint |  | Kaynak kullanımı dikkate alınacak / Kaynak kullanımı dikkate alınmayacak |
| `PROJECTREF` | int |  | Proje Referansı |
| `GENEXP5` | varchar | 51 | Genel açıklama 5 |
| `GENEXP6` | varchar | 51 | Genel açıklama 6 |
| `DUETIME` | int |  | Vade saati |
| `APPROVE` | smallint |  | Onay durumu |
| `APPROVEDATE` | datetime |  | Onay tarihi |
| `UFRSMATERIALCOST` | float |  | UFRS malzeme maliyeti |
| `UFRSEQUIPTCOST` | float |  | UFRS araç maliyeti |
| `UFRSWSCOST` | float |  | UFRS iş istasyonu maliyeti |
| `UFRSLABORCOST` | float |  | UFRS işgücü maliyeti |
| `UFRSOVERHCOST` | float |  | UFRS genel gider payı |
| `UFRSTOTALCOST` | float |  | UFRS toplam maliyet |
| `UFRSMATERIALRPCOST` | float |  | Raporlama dövizi cinsinden UFRS malzeme maliyeti |
| `UFRSEQUIPTRPCOST` | float |  | Raporlama dövizi cinsinden UFRS araç maliyeti |
| `UFRSWSRPCOST` | float |  | Raporlama dövizi cinsinden UFRS iş istasyonu maliyeti |
| `UFRSLABORRPCOST` | float |  | Raporlama dövizi cinsinden UFRS işgücü maliyeti |
| `UFRSOVERHRPCOST` | float |  | Raporlama dövizi cinsinden UFRS genel gider payı |
| `UFRSTOTALRPCOST` | float |  | Raporlama dövizi cinsinden UFRS toplam maliyet |
| `UFRSACCOUNTED` | smallint |  | UFRS muhasebeleştirildi |
| `STDOVERHCOSTG1` … `STDOVERHCOSTG10` | float |  | Standart genel gider payı (10 alan) |
| `STDOVERHRPCOSTG1` … `STDOVERHRPCOSTG10` | float |  | Standart genel gider payı (raporlama dövizi) (10 alan) |
| `ACTCOSTCALCULATED` | smallint |  | Gerçekleşen maliyet hesaplandı |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ROUTINGREF` | [`LG_XXX_ROUTING`](16-uretim-tanimlari.md#lg_xxx_routing) |  |
| `MASTERREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `REVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |

**İndeksler:** `FICHETYPE` + `FICHENO`; `FICHETYPE` + `DATE_` + `FICHENO`; `RELEASED` + `LOGICALREF`


## LG_XXX_DISPLINE

İş emirleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `LINENO_` | varchar | 25 | Satır Numarası |
| `ROUTLINEREF` | int |  | Üretim rota satırı referansı |
| `OPERATIONREF` | int |  | İşlem referansı |
| `QCOPOK` | smallint |  | Kalite Kontrol Sonucu Uygun |
| `OPREQREF` | int |  | Operasyon İhtiyaçları referansı |
| `WSREF` | int |  | İş İstasyonu referansı |
| `WSDAILYOPTIME` | int |  | İş İstasyonu Günlük Çalışma Saati |
| `WSWORKINGDAYS` | smallint |  | İş İstasyonu Çalışma Günleri |
| `SCHEDULED` | smallint |  | Çizelgelenen |
| `RELEASED` | smallint |  | Serbest bırakılmış |
| `OPBEGDATE` | datetime |  | Planlanan işlem başlangıç tarihi |
| `OPBEGTIME` | int |  | Planlanan işlem başlangıç zamanı |
| `OPDUEDATE` | datetime |  | Planlanan işlem bitiş tarihi |
| `OPDUETIME` | int |  | Planlanan işlem bitiş zamanı |
| `SETUPTIME` | float |  | Kurulum süresi |
| `RUNTIME` | float |  | İşlem süresi |
| `ACTBEGDATE` | datetime |  | Gerçekleşen İşlem Başlangıç Tarihi |
| `ACTBEGTIME` | int |  | Gerçekleşen İşlem Başlangıç Zamanı |
| `ACTDUEDATE` | datetime |  | Gerçekleşen İşlem Bitiş Tarihi |
| `ACTDUETIME` | int |  | Gerçekleşen İşlem Bitiş Zamanı |
| `ACTDURATION` | float |  | Gerçekleşen Süre |
| `LINESTATUS` | smallint |  | Durumu (0: Başlamadı, 1: Devam Ediyor, 2: Durduruldu, 3: Tamamlandı, 4: Kapandı) |
| `STDMATERIALCOST` | float |  | Standart malzeme maliyeti |
| `STDEQUIPTCOST` | float |  | Standart araç maliyeti |
| `STDWSCOST` | float |  | Standart iş istasyonu maliyeti |
| `STDLABORCOST` | float |  | Standart işgücü maliyeti |
| `STDOVERHCOST` | float |  | Standart genel gider payı |
| `STDTOTALCOST` | float |  | Standart toplam maliyet |
| `ACTMATERIALCOST` | float |  | Gerçekleşen Malzeme Maliyeti |
| `ACTEQUIPTCOST` | float |  | Gerçekleşen Araç Maliyeti |
| `ACTWSCOST` | float |  | Gerçekleşen İş İstasyonu Maliyeti |
| `ACTLABORCOST` | float |  | Gerçekleşen Çalışan Maliyeti |
| `ACTOVERHCOST` | float |  | Gerçekleşen Genel Gider Payı |
| `ACTTOTALCOST` | float |  | Gerçekleşen Toplam Maliyet |
| `BOMLEVEL` | smallint |  | Ürün Reçetesi Seviyesi |
| `REVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `QUEUETIME` | int |  | Kuyruk süresi |
| `RUNBATCH` | float |  | İşlem partisi |
| `MOVEBATCH` | float |  | Taşıma partisi |
| `MOVETIME` | int |  | Taşıma süresi |
| `INSPTIME` | int |  | Kontrol Zamanı |
| `HEADTIME` | int |  | Operasyon öncesi bekleme süresi |
| `TAILTIME` | int |  | Operasyon sonrası bekleme süresi |
| `PLNDURATION` | float |  | Planlanan süre |
| `STDMATERIALRPCOST` | float |  | RD standart malzeme maliyeti |
| `STDEQUIPTRPCOST` | float |  | RD standart araç maliyeti |
| `STDWSRPCOST` | float |  | RD standart iş istasyonu maliyeti |
| `STDLABORRPCOST` | float |  | RD standart işgücü maliyeti |
| `STDOVERHRPCOST` | float |  | RD standart genel gider payı |
| `STDTOTALRPCOST` | float |  | RD standart toplam maliyet |
| `ACTMATERIALRPCOST` | float |  | Raporlama dövizi gerçekleşen malzeme maliyeti |
| `ACTEQUIPTRPCOST` | float |  | Raporlama dövizi gerçekleşen araç maliyeti |
| `ACTWSRPCOST` | float |  | Raporlama dövizi gerçekleşen ambar maliyeti |
| `ACTLABORRPCOST` | float |  | Raporlama dövizi gerçekleşen işgücü maliyeti |
| `ACTOVERHRPCOST` | float |  | Raporlama dövizi gerçekleşen genel gider payı |
| `ACTTOTALRPCOST` | float |  | Raporlama dövizi gerçekleşen toplam maliyet |
| `STDOVHDFORMULA` | varchar | 121 | Standart genel gider formülü |
| `STDOVHDRPFORMULA` | varchar | 121 | RD standart genel gider formülü |
| `ACTOVHDFORMULA` | varchar | 121 | Gerçekleşen Genel Gider Formülü |
| `ACTOVHDRPFORMULA` | varchar | 121 | Raporlama dövizi gerçekleşen genel gider formülü |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `OPWSBEGDATE` | datetime |  | İş İstasyonu Başlangıç Tarihi |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı |
| `STPDURATION` | float |  | Durma süresi |
| `STPCOSTDURATION` | float |  | Durma süresi |
| `DOCODE` | varchar | 25 | Belge Numarası |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `PROJECTREF` | int |  | Proje Referansı |
| `VARIANTREF` | int |  | Varyant referansı |
| `UFRSMATERIALCOST` | float |  | UFRS malzeme maliyeti |
| `UFRSEQUIPTCOST` | float |  | UFRS araç maliyeti |
| `UFRSWSCOST` | float |  | UFRS iş istasyonu maliyeti |
| `UFRSLABORCOST` | float |  | UFRS işgücü maliyeti |
| `UFRSOVERHCOST` | float |  | UFRS genel gider payı |
| `UFRSTOTALCOST` | float |  | UFRS toplam maliyet |
| `UFRSMATERIALRPCOST` | float |  | Raporlama dövizi cinsinden UFRS malzeme maliyeti |
| `UFRSEQUIPTRPCOST` | float |  | Raporlama dövizi cinsinden UFRS araç maliyeti |
| `UFRSWSRPCOST` | float |  | Raporlama dövizi cinsinden UFRS iş istasyonu maliyeti |
| `UFRSLABORRPCOST` | float |  | Raporlama dövizi cinsinden UFRS işgücü maliyeti |
| `UFRSOVERHRPCOST` | float |  | Raporlama dövizi cinsinden UFRS genel gider payı |
| `UFRSTOTALRPCOST` | float |  | Raporlama dövizi cinsinden UFRS toplam maliyet |
| `STDOVERHCOSTG1` … `STDOVERHCOSTG10` | float |  | Standart genel gider payı (10 alan) |
| `STDOVERHRPCOSTG1` … `STDOVERHRPCOSTG10` | float |  | Standart genel gider payı (raporlama dövizi) (10 alan) |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `REWORK` | smallint |  | Yeniden çalışılabilir |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `REVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](16-uretim-tanimlari.md#lg_xxx_rtngline) |  |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) |  |
| `OPREQREF` | [`LG_XXX_OPRTREQ`](16-uretim-tanimlari.md#lg_xxx_oprtreq) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `PRODORDREF` + `LINENO_`; `PRODORDREF` + `ROUTLINEREF` + `LOGICALREF`; `PRODORDREF` + `LINENO_` + `OPBEGDATE` + `OPBEGTIME` + `LOGICALREF`


## LG_XXX_PREVDISPLINE

İş emirleri arasındaki öncelik bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `DISPLINEREF` | int |  | İş emri referansı |
| `PREVLINEREF` | int |  | Önceki iş emri referansı |
| `OVERLAPPER` | float |  | Örtüşme oranı (%) |
| `LINENR` | smallint |  | Satır Numarası |
| `OVERLAPTYPE` | smallint |  | Örtüşme tipi |
| `OVERLAPAMNT` | float |  | Örtüşme miktarı |
| `OVERLAPMETHOD` | smallint |  | Örtüşme yöntemi * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `PREVLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |

**İndeksler:** `DISPLINEREF` + `PREVLINEREF`; `DISPLINEREF` + `LINENR`


## LG_XXX_POLINE

Üretim emri satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emirleri referansı |
| `DISPLINEREF` | int |  | İş emirleri referansı |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonları Referansı |
| `LINETYPE` | smallint |  | Satır Tipi |
| `LINECLSTYPE` | smallint |  | Satır Tipi (0: Malzeme, 10: Malzeme Sınıfı) |
| `LINENO_` | smallint |  | Satır Numarası |
| `OUTITEMREF` | int |  | Malzeme Kartları Referansı |
| `ITEMREF` | int |  | Malzeme Kartları Referansı |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` … `UINFO8` | float |  | Çevrim Katsayısı (8 alan) |
| `AMOUNT` | float |  | Tutar |
| `FORMULA` | varchar | 121 | Formül |
| `FORMULAITEMREF` | int |  | Malzeme Kartları Referansı |
| `SCRAPFACT` | float |  | Fire Faktörü (%) |
| `SCRAPCALC` | smallint |  | Fire Hesaplama |
| `SCALABLE` | smallint |  | Ölçeklenebilir |
| `ALTITEMUSE` | smallint |  | Alternatif Malzeme Kullanımı |
| `TEMPINUSE` | smallint |  | Konsinye Kullanımı |
| `NEXTLEVBOMREF` | int |  | Ürün Reçetesi Referansı |
| `SPECODE` | varchar | 11 | Satır Özel Kodu |
| `LINEEXP` | varchar | 51 | Satır Açıklaması |
| `INVENNO` | smallint |  | Ambar Numarası |
| `ENGINEERING` | smallint |  | Mühendislik |
| `PRODUCTION` | smallint |  | Üretim |
| `COST` | smallint |  | Maliyetlendirme |
| `COSTRATE` | float |  | Maliyet Katsayısı |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `ROUTLINEREF` | int |  | Üretim rota satırı referansı |
| `OPERATIONREF` | int |  | İşlem referansı |
| `DETLINE` | smallint |  | Detay Satırı |
| `PREVLINEREF` | int |  | Üretim Emri Satırları referansı |
| `EFFECTOPTIME` | smallint |  | Operasyon Süresini Etkiler |
| `NEXTLEVREVREF` | int |  | Ürün Reçetesi Revizyonları Referansı |
| `PARENTID` | int |  | Ana bağlantı |
| `CURRENTID` | int |  | Bağlantı Numarası |
| `GROSSUINFO1` | float |  | Brüt Birim Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Birim Çevrim Katsayısı 2 |
| `USESTDCOST` | smallint |  | Standart maliyet kullanımı |
| `PROJECTREF` | int |  | Proje Referansı |
| `VARIANTREF` | int |  | Varyant referansı |
| `FORMULAVRNTREFS1` … `FORMULAVRNTREFS10` | int |  | Formül varyant referansı * (10 alan) |
| `MEETTYPE` | smallint |  | Teslimat Şekli |
| `INVUSEPARAM` | smallint |  | 0: Tüm Ambarlar Kontrol Edilecek 1: Seçilen Ambarlar Kontrol Edilecek |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `PRODORDTYP` | smallint |  | Üretim emri türü * |
| `BOMTYPE` | smallint |  | Reçete türü |
| `NEXTLEVBOMTYPE` | smallint |  | Alt seviye reçete türü * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `OUTITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `FORMULAITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `NEXTLEVBOMREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](16-uretim-tanimlari.md#lg_xxx_rtngline) |  |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) |  |
| `PREVLINEREF` | [`LG_XXX_POLINE`](#lg_xxx_poline) |  |
| `NEXTLEVREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `DISPLINEREF` + `LINENO_`; `PRODORDREF`; `NEXTLEVREVREF`


## LG_XXX_PARAMASGN

Üretim emri parametreleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BOMPARAMREF` | int |  | Ürün Reçetesi Parametresi Referansı |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `PARAMVAL` | float |  | Parametre değeri |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BOMPARAMREF` | [`LG_XXX_BOMPARAM`](16-uretim-tanimlari.md#lg_xxx_bomparam) |  |
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |

**İndeksler:** `PRODORDREF` + `BOMPARAMREF`


## LG_XXX_PEGGING

Üretim emri ve sipariş bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PEGTYPE` | smallint |  | Hareket bağlantısı türü (0: Giriş bağlantısı; 1: Çıkış bağlantısı) |
| `PEGREF` | int |  | Hareket bağlantısı referansı |
| `RELTYPE` | smallint |  | pegType 0 ise (0: Üretim emri, 1: Verilen Sipariş), pegType 1 ise (0: Üretim emri, 1: Alınan Sipariş) |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `SUBCONTREF` | int |  | Fason sipariş referansı |
| `PORDFICHEREF` | int |  | Sipariş fişi referansı |
| `PORDLINEREF` | int |  | Sipariş satırı referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `AMOUNT` | float |  | Miktar |
| `UOMREF` | int |  | Birim referansı |
| `CANCHANGE` | smallint |  | Değişebilir |
| `DISPLINEREF` | int |  | İş emri referansı |
| `PRODLINEREF` | int |  | Üretim Emri Satır referansı |
| `OTHERPEGREF` | int |  | Diğer fiyat tespit referansı |
| `PERIODNR` | int |  | Periyot numarası |
| `MRPPROPREF` | int |  | MRP Önerisi referansı |
| `PDEMFICHEREF` | int |  | Talep Fişi referansı |
| `PDEMLINEREF` | int |  | Talep Satırı referansı |
| `VARIANTREF` | int |  | Varyant referansı |
| `FICHETYPE` | smallint |  | Fiş türü |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `PORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `PORDLINEREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `PRODLINEREF` | [`LG_XXX_POLINE`](#lg_xxx_poline) |  |
| `OTHERPEGREF` | [`LG_XXX_PEGGING`](#lg_xxx_pegging) |  |
| `MRPPROPREF` | [`LG_XXX_MRPPROPOSAL`](18-mrp.md#lg_xxx_mrpproposal) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `PEGTYPE` + `PEGREF` + `LOGICALREF`; `PEGTYPE` + `PEGREF` + `RELTYPE` + `LOGICALREF`; `PORDFICHEREF` + `LOGICALREF`; `PORDLINEREF` + `LOGICALREF`


## LG_XXX_XX_PROCUREMENT

Üretimin malzeme karşılama kayıtları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `POLINEREF` | int |  | Üretim Emri Satır referansı |
| `DISPLINEREF` | int |  | İş emri referansı |
| `INVENNR` | smallint |  | Hedef Ambar Numarası (Tedarik) |
| `ITEMREF` | int |  | Temin edilen malzeme referansı |
| `UOMREF` | int |  | Birim referansı |
| `AMOUNT` | float |  | Miktar |
| `MAINITEMREF` | int |  | Ana Malzeme referansı |
| `MAINUOMREF` | int |  | Ana Birim referansı |
| `MAINAMOUNT` | float |  | Ana miktar |
| `PROCURETYPE` | smallint |  | Temin türü |
| `FICHEREF` | int |  | Fiş referansı |
| `FICHELINEREF` | int |  | Fiş satırı referansı |
| `CLCARDREF` | int |  | Cari Hesap referansı (Temin Şekli 'Sipariş' ise) |
| `PLNSTFICHEREF` | int |  | Planlanan malzeme fişi referansı |
| `PLNSTLINEREF` | int |  | Planlanan malzeme fişi satırı referansı |
| `UINFO1` | float |  | Alternatif Malzeme Birim Çevrim Katsayısı |
| `UINFO2` | float |  | Alternatif Malzeme Birim Çevrim Katsayısı |
| `UINFO3` … `UINFO8` | float |  | Alternatif Malzeme Birim Boyut Katsayısı (6 alan) |
| `ITEMALTER` | smallint |  | Alternatif malzemeyle temin |
| `ITEMTEMP` | smallint |  | Konsinye malzemeyle temin |
| `MAINUINFO1` … `MAINUINFO8` | float |  | Ana Malzeme Birimi Çevrim Katsayısı (8 alan) |
| `GROSSUINFO1` | float |  | Brüt Alternatif Malzeme Birimi Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Alternatif Malzeme Birimi Çevrim Katsayısı 2 |
| `GROSSMAINUINFO1` | float |  | Brüt Ana Malzeme Birimi Çevrim Katsayısı 1 |
| `GROSSMAINUINFO2` | float |  | Brüt Ana Malzeme Birimi Çevrim Katsayısı 2 |
| `CONVERTED` | smallint |  | Veri Güncelleme |
| `VARIANTREF` | int |  | Varyant referansı |
| `MAINVARIANTREF` | int |  | Ana varyant referansı |
| `PRODORDTYP` | smallint |  | Üretim emri türü * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `POLINEREF` | [`LG_XXX_POLINE`](#lg_xxx_poline) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `MAINITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `MAINUOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `PLNSTFICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) |  |
| `PLNSTLINEREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) |  |
| `FICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `LOGICALREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `MAINVARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `PRODORDREF`; `POLINEREF`; `PROCURETYPE` + `FICHEREF`; `PROCURETYPE` + `FICHELINEREF`


## LG_XXX_OCCUPATION

İş emirlerinin kaynak kullanımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `DISPLINEREF` | int |  | İş emri referansı |
| `OCCSTATUS` | smallint |  | Kaynak durumu (1: Planlanan; 2: Gerçekleşen) |
| `OCCTYPE` | smallint |  | Kaynak Tipi |
| `LABORREQREF` | int |  | İşgücü İhtiyacı referansı |
| `EMPREF` | int |  | Çalışan referansı |
| `TOOLREQREF` | int |  | Araç gereksinimi referansı |
| `TOOLREF` | int |  | Araç referansı |
| `AMOUNT` | float |  | Miktar |
| `BEGDATE` | datetime |  | Başlangıç tarihi (OCCSTATUS) |
| `BEGTIME` | int |  | Başlangıç zamanı (OCCSTATUS) |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `ENDTIME` | int |  | Bitiş Tarihi |
| `DURATION` | float |  | Süre (OCCSTATUS) |
| `WIZENTRY` | smallint |  | Kullanıcı girişi |
| `COSTFACTOR` | float |  | Maliyet Katsayısı |
| `OPDURATION` | float |  | İşlem süresi |
| `OPAMOUNT` | float |  | İşlem miktarı |
| `SETUPTIME` | int |  | Kurulum Zamanı |
| `RUNBATCH` | float |  | İşlem partisi |
| `RUNTIME` | int |  | İşlem süresi |
| `MOVEBATCH` | float |  | Taşıma partisi |
| `MOVETIME` | int |  | Taşıma süresi |
| `CALCTYP` | smallint |  | İşlem süresi hesaplama türü |
| `WAITBATCH` | float |  | Bekleme parti miktarı * |
| `WAITTIME` | int |  | Bekleme süresi * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `LABORREQREF` | [`LG_XXX_LABORREQ`](16-uretim-tanimlari.md#lg_xxx_laborreq) |  |
| `EMPREF` | [`LG_XXX_EMPLOYEE`](16-uretim-tanimlari.md#lg_xxx_employee) |  |
| `TOOLREQREF` | [`LG_XXX_TOOLREQ`](16-uretim-tanimlari.md#lg_xxx_toolreq) |  |
| `TOOLREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

**İndeksler:** `PRODORDREF`; `DISPLINEREF`; `EMPREF`; `PRODORDREF` + `DISPLINEREF`; `OCCTYPE` + `EMPREF` + `OCCSTATUS` + `WIZENTRY` + `PRODORDREF` + `DISPLINEREF`


## LG_XXX_OCCUPATN

İş emirlerine atanan çalışan ve araçlar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim emirleri kartı - PRODORD tablosuna bağlantı |
| `POLINEREF` | int |  | İş emri referansı - DISPLINE tablosuna bağlantı |
| `OCCTYPE` | smallint |  | Kaynak tipi (1: Çalışan, 2: Araç) |
| `OCCEXP` | varchar |  | Kaynak açıklaması |
| `LABORREQREF` | int |  | Çalışan ihtiyaçları kartı - EMPLOYEE tablosuna bağlantı |
| `EMPREF` | int |  | Çalışan kartı referansı - EMPLOYEE tablosuna bağlantı |
| `TOOLREQREF` | int |  | Araç ihtiyaçları referansı - TOOLREQ tablosuna bağlantı |
| `TOOLREF` | int |  | Araç kartı referansı - TOOLREQ tablosuna bağlantı |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `BEGTIME` | int |  | Başlangıç saati |
| `ENDDATE` | datetime |  | Bitiş tarihi |
| `ENDTIME` | int |  | Bitiş saati |
| `DURATION` | float |  | Süre |
| `ACTBEGDATE` | datetime |  | Gerçekleşen başlangıç tarihi |
| `ACTBEGTIME` | int |  | Gerçekleşen başlangıç zamanı |
| `ACTENDDATE` | datetime |  | Gerçekleşen bitiş tarihi |
| `ACTENDTIME` | int |  | Gerçekleşen bitiş zamanı |
| `ACTDURATION` | float |  | Gerçekleşen süre |
| `AMOUNT` | float |  | Miktar |

**İndeksler:** `PRODORDREF` + `LOGICALREF`; `POLINEREF` + `LOGICALREF`


## LG_XXX_DSPLNOPCMPPG

İş emri operasyon tamamlama kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `DISPLINEREF` | int |  | İş emri referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `DETLINE` | smallint |  | Detay Satırı |
| `PARENTITEMREF` | int |  | Üst malzeme referansı * |
| `LINENO_` | smallint |  | Satır numarası |
| `CONSUMPAMNT` | float |  | Sarf miktarı * |
| `WASTEAMNT` | float |  | Fire miktarı * |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) | * |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `PRODORDREF`; `DISPLINEREF`; `PARENTITEMREF` + `LINENO_`


## LG_XXX_STOPTRANS

İş emri durma hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `DISPLINEREF` | int |  | İş emri referansı |
| `OPREF` | int |  | İşlem referansı |
| `WSREF` | int |  | İş İstasyonu referansı |
| `CAUSEREF` | int |  | Durma nedeni referansı |
| `STOPDATE` | datetime |  | Durma tarihi |
| `STOPTIME` | int |  | Durma zamanı |
| `STARTDATE` | datetime |  | Başlangıç tarihi |
| `STARTTIME` | int |  | Başlangıç zamanı |
| `STOPDURATION` | float |  | Durma süresi |
| `AFFECTSCOST` | smallint |  | Maliyeti Etkiler |
| `AFFECTSPLAN` | smallint |  | Planı Etkiler |
| `TRANSEXP` | varchar | 51 | Hareket açıklaması |
| `LINENR` | smallint |  | Satır Numarası |
| `WSPARTREF` | int |  | İş İstasyonu Parçalı referansı |
| `ACTIVEPARTNUM` | smallint |  | Aktif Parça Sayısı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](#lg_xxx_prodord) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](#lg_xxx_displine) |  |
| `OPREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `CAUSEREF` | [`LG_XXX_STOPCAUSE`](16-uretim-tanimlari.md#lg_xxx_stopcause) |  |

**İndeksler:** `DISPLINEREF` + `CAUSEREF`


## LG_XXX_ITMWSTOT

Malzemelerin iş istasyonu toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme kartı referansı - ITEMS tablosuna bağlantı |
| `WSREF` | int |  | İş istasyonu kartı referansı - WORKSTAT tablosuna bağlantı (-1 tüm iş istasyonları) |
| `DATE_` | datetime |  | Tarih ('19.05.1919' : Kümülatif toplam) |
| `PLNPRODIN` | float |  | Planlanan üretimden girişler |
| `PLNPRODOUT` | float |  | Planlanan sarf ve fireler |
| `PLNOTHERIN` | float |  | Planlanan diğer girişler |
| `PLNOTHEROUT` | float |  | Planlanan diğer çıkışlar |
| `PLNWHOUSEIN` | float |  | Planlanan ambar girişleri |
| `PLNWHOUSEOUT` | float |  | Planlanan ambar çıkışları |
| `ACTPRODIN` | float |  | Gerçekleşen üretimden girişler |
| `ACTPRODOUT` | float |  | Gerçekleşen sarf ve fireler |
| `ACTOTHERIN` | float |  | Gerçekleşen diğer girişler |
| `ACTOTHEROUT` | float |  | Gerçekleşen diğer çıkışlar |
| `ACTWHOUSEIN` | float |  | Gerçekleşen ambar girişleri |
| `ACTWHOUSEOUT` | float |  | Gerçekleşen ambar çıkışları |
| `ONHAND` | float |  | Eldeki |
| `LASTTRDATE` | datetime |  | Son hareket tarihi |
| `RESERVED` | float |  | Fiili stok |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |

**İndeksler:** `ITEMREF` + `WSREF` + `LOGICALREF`


## LG_XXX_XX_ITMWSTOT

Malzemelerin iş istasyonu toplamları (dönem bazında)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Kullanımda Değil |
| `WSREF` | int |  | Kullanımda Değil |
| `DATE_` | datetime |  | Kullanımda Değil |
| `PLNPRODIN` | float |  | Kullanımda Değil |
| `PLNPRODOUT` | float |  | Kullanımda Değil |
| `PLNOTHERIN` | float |  | Kullanımda Değil |
| `PLNOTHEROUT` | float |  | Kullanımda Değil |
| `PLNWHOUSEIN` | float |  | Kullanımda Değil |
| `PLNWHOUSEOUT` | float |  | Kullanımda Değil |
| `ACTPRODIN` | float |  | Kullanımda Değil |
| `ACTPRODOUT` | float |  | Kullanımda Değil |
| `ACTOTHERIN` | float |  | Kullanımda Değil |
| `ACTOTHEROUT` | float |  | Kullanımda Değil |
| `ACTWHOUSEIN` | float |  | Kullanımda Değil |
| `ACTWHOUSEOUT` | float |  | Kullanımda Değil |
| `ONHAND` | float |  | Kullanımda Değil |
| `LASTTRDATE` | datetime |  | Kullanımda Değil |
| `TRANSFERRED` | float |  | Kullanımda Değil |
| `AVGVALUE` | float |  | Kullanımda Değil |
| `AVGCURRVAL` | float |  | Kullanımda Değil |

**İndeksler:** `ITEMREF` + `WSREF`


## LG_XXX_POACCREF

Üretim emri muhasebe bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PORDREF` | int |  | Üretim Emri Referansı |
| `TYP` | smallint |  | Genel Muh.Hesabı Bağlantı Türü |
| `WSREF` | int |  | İş istasyonu referansı |
| `ACCOUNTREF` | int |  | Genel Muh. Hes. referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `OVHDREF` | int |  | Genel gider (çıkış) kart referansı |
| `STREF` | int |  | Malzeme referansı |
| `OVHDTRANTYP` | smallint |  | Genel gider hareket türü |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
