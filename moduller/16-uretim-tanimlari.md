# Üretim Tanımları Modülü

[← Ana sayfa](../README.md) · 43 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) | Ürün reçeteleri | 45 |
| [`LG_XXX_BOMLINE`](#lg_xxx_bomline) | Ürün reçetesi satırları | 55 |
| [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) | Ürün reçetesi revizyonları | 46 |
| [`LG_XXX_BOMPARAM`](#lg_xxx_bomparam) | Reçete parametreleri | 5 |
| [`LG_XXX_BOMVRNTFORMULA`](#lg_xxx_bomvrntformula) | Reçete satırı varyant formülleri | 15 |
| [`LG_XXX_COPRDBOM`](#lg_xxx_coprdbom) | Reçeteden çıkan yan/ek ürünler | 9 |
| [`LG_XXX_ENGCLINE`](#lg_xxx_engcline) | Mühendislik değişikliği işlemleri | 34 |
| [`LG_XXX_ITMBOMAS`](#lg_xxx_itmbomas) | Malzeme ve reçete bağlantıları | 18 |
| [`LG_XXX_ITMFACTP`](#lg_xxx_itmfactp) | Malzemenin fabrika bazındaki üretim ve planlama parametreleri | 38 |
| [`LG_XXX_ITMWSDEF`](#lg_xxx_itmwsdef) | Malzemenin iş istasyonu bazındaki stok seviyeleri | 9 |
| [`LG_XXX_ROUTING`](#lg_xxx_routing) | Üretim rotaları | 25 |
| [`LG_XXX_RTNGLINE`](#lg_xxx_rtngline) | Üretim rotası satırları | 13 |
| [`LG_XXX_OPERTION`](#lg_xxx_opertion) | Operasyon tanımları | 27 |
| [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) | Operasyonların iş istasyonu ve süre ihtiyaçları | 21 |
| [`LG_XXX_OPREQACTIVITY`](#lg_xxx_opreqactivity) | Operasyon ihtiyacına bağlı aktiviteler | 6 |
| [`LG_XXX_OPATTASG`](#lg_xxx_opattasg) | Operasyon ihtiyacının istasyon özellikleri | 4 |
| [`LG_XXX_PRVOPASG`](#lg_xxx_prvopasg) | Rotalardaki önceki operasyon bağlantıları | 8 |
| [`LG_XXX_LNOPASGN`](#lg_xxx_lnopasgn) | Reçete satırı ve operasyon eşleşmeleri | 12 |
| [`LG_XXX_LABORREQ`](#lg_xxx_laborreq) | Operasyonların çalışan ihtiyaçları | 6 |
| [`LG_XXX_TOOLREQ`](#lg_xxx_toolreq) | Operasyonların araç ihtiyaçları | 8 |
| [`LG_XXX_MOLDREQ`](#lg_xxx_moldreq) | İş istasyonlarının kalıp ihtiyaçları * | 3 |
| [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | İş istasyonları | 40 |
| [`LG_XXX_WSTATPART`](#lg_xxx_wstatpart) | İş istasyonu bölümleri * | 20 |
| [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) | İş istasyonu grupları | 35 |
| [`LG_XXX_WSGRPASS`](#lg_xxx_wsgrpass) | İş istasyonu ve grup bağlantıları | 5 |
| [`LG_XXX_WSCHCODE`](#lg_xxx_wschcode) | İş istasyonu özellikleri | 23 |
| [`LG_XXX_WSCHVAL`](#lg_xxx_wschval) | İş istasyonu özellik değerleri | 5 |
| [`LG_XXX_WSATTASG`](#lg_xxx_wsattasg) | İş istasyonuna atanan özellikler | 3 |
| [`LG_XXX_WSATTVAS`](#lg_xxx_wsattvas) | İş istasyonuna atanan özellik değerleri | 3 |
| [`LG_XXX_PRODUCTLINE`](#lg_xxx_productline) | Üretim hatları | 26 |
| [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) | Çalışanlar | 54 |
| [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) | Çalışan grupları | 30 |
| [`LG_XXX_EMGRPASS`](#lg_xxx_emgrpass) | Çalışan ve grup bağlantıları | 5 |
| [`LG_XXX_SHIFT`](#lg_xxx_shift) | Vardiyalar | 24 |
| [`LG_XXX_SHFTTIME`](#lg_xxx_shfttime) | Vardiya saatleri | 8 |
| [`LG_XXX_SHFTASGN`](#lg_xxx_shftasgn) | Vardiya atamaları | 10 |
| [`LG_XXX_WORKDAY`](#lg_xxx_workday) | Çalışma günleri | 14 |
| [`LG_XXX_EXCEPT`](#lg_xxx_except) | Çalışma takvimi istisnaları | 24 |
| [`LG_XXX_STOPCAUSE`](#lg_xxx_stopcause) | Durma nedenleri | 21 |
| [`LG_XXX_STOPASGN`](#lg_xxx_stopasgn) | İş istasyonuna atanan durma nedenleri | 5 |
| [`LG_XXX_FRMPRDPARAM`](#lg_xxx_frmprdparam) | Firma üretim parametreleri | 20 |
| [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) | Dağıtım şablonları | 22 |
| [`LG_XXX_DISTLINE`](#lg_xxx_distline) | Dağıtım şablonu satırları | 6 |

## LG_XXX_BOMASTER

Ürün reçeteleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 17 | Ürün Reçetesi Kodu |
| `NAME` | varchar | 51 | Ürün Reçetesi Açıklaması |
| `VALIDREVREF` | int |  | Geçerli revizyon referansı |
| `MAINPRODREF` | int |  | Ana Ürün referansı |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `ACTIVE` | smallint |  | Durum (0: Kullanımda, 1: Kullanım dışı) |
| `DEMONTAJ` | smallint |  | Demontaj mı (0: Hayır, 1: Evet) |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `ROUTINGREF` | int |  | Üretim rotası referansı |
| `PRODUCTLINEREF` | int |  | Üretim satırı referansı |
| `PRINTCNT` | smallint |  | Basılmış Olanların Sayısı |
| `VARIABLEDEFS1` … `VARIABLEDEFS10` | varchar | 251 | Değişken tanımı (10 alan) |
| `BOMTYPE` | smallint |  | Ürün reçetesi türü |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |
| `SPECODE2` | varchar | 11 | Özel kod 2 |
| `IMAGE2INC` | smallint |  | İkinci resim var |
| `IMAGEINC` | smallint |  | Resim var |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `VALIDREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `MAINPRODREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `PRODUCTLINEREF` | [`LG_XXX_PRODUCTLINE`](#lg_xxx_productline) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `CODE` (tekil); `NAME` + `LOGICALREF`; `MAINPRODREF` + `LOGICALREF`


## LG_XXX_BOMLINE

Ürün reçetesi satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `LINETYPE` | smallint |  | Satır Tipi |
| `LINENO_` | smallint |  | Satır Numarası |
| `OUTITEMREF` | int |  | Koşul Malzeme (Sınıf) referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Çevrim Katsayısı |
| `UINFO2` | float |  | Çevrim Katsayısı |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `AMOUNT` | float |  | Miktar |
| `SCRAPFACT` | float |  | Fire Faktörü |
| `SCRAPCALC` | smallint |  | Fire Hesaplama Yöntemi |
| `SCALABLE` | smallint |  | Ölçeklenebilir |
| `ALTITEMUSE` | smallint |  | Alternatif malzeme kullanımı |
| `TEMPINUSE` | smallint |  | Konsinye kullanımı |
| `NEXTLEVELBOMREF` | int |  | Ürün Reçetesi Referansı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `BOMLINEEXP` | varchar | 51 | Ürün Reçetesi Satır Açıklaması |
| `INVENNO` | smallint |  | Ambar Numarası |
| `ENGINEERING` | smallint |  | Mühendislik |
| `PRODUCTION` | smallint |  | Üretim |
| `COST` | smallint |  | Maliyet |
| `COSTRATE` | float |  | Maliyet Oranı |
| `FORMULA` | varchar | 121 | Formül |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı |
| `LINECLSTYPE` | smallint |  | Satır Tipi (0: Malzeme, 10: Malzeme Sınıfı) |
| `DETLINE` | smallint |  | Detay Satırı |
| `PREVLINEREF` | int |  | Üst malzeme satır referansı |
| `ROUTLINEREF` | int |  | Üretim rota satırı referansı |
| `OPERATIONREF` | int |  | İşlem referansı |
| `FORMULAITEMREF` | int |  | Malzeme Formül referansı |
| `NEXTLEVREVREF` | int |  | Reçete Revizyon referansı Sonraki Seviye |
| `EFFECTOPTIME` | smallint |  | Operasyon Süresini Etkiler |
| `DREF` | int |  | Dağıtım Şablonu referansı |
| `BYDEFAULTEXISTS` | smallint |  | Öndeğer olarak bulunur * |
| `GROSSUINFO1` | float |  | Brüt Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Çevrim Katsayısı 2 |
| `USESTDCOST` | smallint |  | Standart maliyet kullanımı |
| `OVERLAPTYPE` | smallint |  | Örtüşme tipi |
| `OVERLAPVALUE` | float |  | Örtüşme değeri |
| `OVERLAPUNIT` | smallint |  | Örtüşme birimi |
| `BOMTYPE` | smallint |  | Ürün reçetesi türü |
| `VARIANTREF` | int |  | Varyant referansı |
| `OPTIONAL` | smallint |  | Opsiyonel |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `OUTITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `NEXTLEVELBOMREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `PREVLINEREF` | [`LG_XXX_BOMLINE`](#lg_xxx_bomline) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](#lg_xxx_rtngline) |  |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |
| `FORMULAITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `NEXTLEVREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `DREF` | [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `BOMREVREF` + `LINENO_`


## LG_XXX_BOMREVSN

Ürün reçetesi revizyonları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Ürün Reçetesi Revizyon Kodu |
| `NAME` | varchar | 51 | Ürün Reçetesi Revizyon Açıklaması |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı |
| `ROUTINGREF` | int |  | Üretim rotası referansı |
| `ENGCHGREF` | int |  | Mühendislik Değişikliği Hareketleri referansı |
| `REVDATE` | datetime |  | Geçerlilik tarihi |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `QTYDEPTTIME` | int |  | Kullanımda Değil |
| `QTYUNDEPTTIME` | int |  | Kullanımda Değil |
| `STDOVHDFORMULA` | varchar | 121 | Standart genel gider maliyet formülü |
| `STDOVHDRPFORMULA` | varchar | 121 | Standart genel gider maliyet formülü (RD) |
| `QTYDEPDURATION` | float |  | Zamana bağımlı miktar (saat) |
| `QTYINDEPDURATION` | float |  | Zaman bağımsız miktar (saat) |
| `OVERLAPTYPE` | smallint |  | Örtüşme tipi |
| `OVERLAPAMNT` | float |  | Örtüşme miktarı |
| `OVERLAPPERC` | float |  | Örtüşme oranı |
| `STDOVHDFORMULA2` … `STDOVHDFORMULA10` | varchar | 121 | Standart genel gider maliyet formülü (9 alan) |
| `STDOVHDRPFORMULA2` … `STDOVHDRPFORMULA10` | varchar | 121 | Standart genel gider maliyet formülü (raporlama dövizi) (9 alan) |
| `BOMTYPE` | smallint |  | Ürün reçetesi türü |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `WSREF` | int |  | İş istasyonu referansı |
| `OPREQREF` | int |  | Operasyon ihtiyacı referansı |
| `PRINTCNT` | smallint |  | Yazdırılma sayısı |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `ENGCHGREF` | [`LG_XXX_ENGCLINE`](#lg_xxx_engcline) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | * |

**İndeksler:** `BOMMASTERREF` + `CODE`; `LOGICALREF` + `NAME`


## LG_XXX_BOMPARAM

Reçete parametreleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PARAMREF` | int |  | Parametre referansı |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı |
| `LINENR` | smallint |  | Satır Numarası |
| `PARAMDEFAULT` | float |  | Ürün Reçetesi Sabiti Öndeğeri |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PARAMREF` | [`LG_XXX_FRMPRDPARAM`](#lg_xxx_frmprdparam) |  |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |

**İndeksler:** `BOMMASTERREF` + `PARAMREF`


## LG_XXX_BOMVRNTFORMULA

Reçete satırı varyant formülleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BOMLREF` | int |  | Reçete satırı referansı * |
| `TYP` | smallint |  | Tür |
| `LINENR` | smallint |  | Satır numarası |
| `MAINITEMREF` | int |  | Ana Malzeme referansı |
| `MAINCHARREF` | int |  | Ana özellik referansı * |
| `OPERATOR` | smallint |  | İşleç |
| `ASGTYP` | smallint |  | Atama türü * |
| `CARDREF` | int |  | Kart Referansı |
| `LOGICOP` | smallint |  | Mantıksal işleç * |
| `ISITEMREFCBOML` | smallint |  | Malzeme referansı reçete satırından mı * |
| `MAINVALREF` | int |  | Ana özellik değeri referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `MAINITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |

**İndeksler:** `BOMLREF` + `TYP` + `LINENR`; `BOMLREF` + `TYP` + `ASGTYP`


## LG_XXX_COPRDBOM

Reçeteden çıkan yan/ek ürünler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `COPRODREF` | int |  | Ek Ürün referansı |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `COPRODVRNTREF` | int |  | Ek ürün varyant referansı |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `COPRODREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

**İndeksler:** `BOMMASTERREF` + `BOMREVREF` + `COPRODREF`; `COPRODREF` + `BOMMASTERREF` + `BOMREVREF`


## LG_XXX_ENGCLINE

Mühendislik değişikliği işlemleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar | 17 | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `APPSTATUS` | smallint |  | Durumu |
| `REASON` | varchar | 51 | Sebep |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı |
| `OLDREVREF` | int |  | Eski reçete revizyonu referansı |
| `NEWREVREF` | int |  | Yeni Reçete Revizyon referansı |
| `METHOD` | smallint |  | Yöntem (0: Tarih, 1: Tükenme, 2: Lot/Parti Seri No) |
| `DATEFROM` | datetime |  | Geçerlilik tarihi |
| `SERILOTFROM` | varchar | 25 | Lot / Seri Numarası |
| `BOMLINEREF` | int |  | Ürün Reçetesi Satırı referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `VALIDDATE` | datetime |  | Geçerlilik tarihi |
| `VALIDSTATUS` | smallint |  | Geçerlilik durumu |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı |
| `CLIENTREF` | int |  | Cari hesap referansı |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |
| `OLDREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `NEWREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `BOMLINEREF` | [`LG_XXX_BOMLINE`](#lg_xxx_bomline) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `FICHENO`; `FICHENO`; `DATE_` + `FICHENO` + `VALIDDATE`


## LG_XXX_ITMBOMAS

Malzeme ve reçete bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `BOMREF` | int |  | Ürün Reçetesi Referansı |
| `RELTYPE` | smallint |  | Malzeme-Ürün reçetesi ilişkisi Türü (0: Genel, 1: Mühendislik, 2: Üretim, 3: Maliyetlendirme) |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `PRIORITY` | smallint |  | Öncelik |
| `LINENR` | smallint |  | Satır Numarası |
| `MAXQUANTITY` | float |  | Azami Miktar |
| `MINQUANTITY` | float |  | Asgari Miktar |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `STDCOSTFLAG` | smallint |  | Bu reçete standart malzeme maliyetinde kullanılacak |
| `FORMRP` | smallint |  | MRP için kullanılacak |
| `ENDDATE` | datetime |  | Bitiş tarihi |
| `REVREF` | int |  | Ürün reçetesi revizyonu referansı |
| `BOMTYPE` | smallint |  | Ürün reçetesi türü |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `BOMREF` | [`LG_XXX_BOMASTER`](#lg_xxx_bomaster) |  |

**İndeksler:** `ITEMREF` + `BOMREF` + `LOGICALREF`


## LG_XXX_ITMFACTP

Malzemenin fabrika bazındaki üretim ve planlama parametreleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `SPECIALIZED` | smallint |  | (0: Hayır, 1: Evet) |
| `PROCURECLASS` | smallint |  | Temin şekli (0: Satınalma, 1: Üretim) |
| `LOWLEVELCODE` | int |  | Düşük Seviye Kodu |
| `DIVLOTSIZE` | smallint |  | Bölünebilir Lot Büyüklüğü |
| `MRPCNTRL` | smallint |  | Şu anda kullanılmıyor |
| `PLANPOLICY` | smallint |  | Planlama metodu |
| `LOTSIZINGMTD` | smallint |  | Lot belirleme yöntemi |
| `FIXEDLOTSIZE` | float |  | Sabit Lot Büyüklüğü |
| `YIELD` | float |  | Verimlilik |
| `MINORDERQTY` | float |  | Asgari Sipariş Miktarı |
| `MAXORDERQTY` | float |  | Azami Sipariş Miktarı |
| `MULTORDERQTY` | float |  | Tam Katları |
| `MINORDERDAY` | float |  | Asgari Sipariş (Gün) |
| `MAXORDERDAY` | float |  | Azami Sipariş (Gün bazında) |
| `REORDERPOINT` | float |  | Yeniden sipariş noktası |
| `AUTOMTRISSUE` | smallint |  | Otomatik Malzeme Çekişi |
| `PLANNERREF` | varchar | 25 | Planlayan referansı |
| `BUYERREF` | varchar | 25 | Müşteri referansı |
| `SELADMINREF` | varchar | 25 | Satış yönetimi referansı |
| `CSTANALYSTREF` | varchar | 25 | Maliyet Analizi referansı |
| `DEFSERILOTNO` | varchar | 25 | Lot / Seri Numarası İlk Değeri |
| `AUTOLOTOUTMTD` | smallint |  | Sarf ve firelerde lot/seri belirleme yöntemi (0: FIFO, 1: LIFO) |
| `LOTPARTY` | smallint |  | Üretimden Giriş Lot Büyüklüğü |
| `OUTLOTSIZE` | float |  | Çıkışlar Lot Büyüklüğü |
| `COUNTFORMPS` | smallint |  | MPS ye Giriş |
| `LOTSIZINGMTD2` | smallint |  | Lot belirleme yöntemi 2 |
| `FIXEDLOTSIZE2` | float |  | Sabit Lot Büyüklüğü 2 |
| `YIELD2` | float |  | Verimlilik 2 |
| `MINORDERQTY2` | float |  | Asgari Sipariş Miktarı 2 |
| `MAXORDERQTY2` | float |  | Azami Sipariş Miktarı 2 |
| `MULTORDERQTY2` | float |  | Tam Katları 2 |
| `CHECKALLINVENS` | smallint |  | Tüm Ambarlara Bakılacak |
| `PRODUCTIONFACT` | smallint |  | Üretim fabrikası |
| `PROCUREINVEN` | smallint |  | Temin ambarı |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `ITEMREF` + `FACTORYNR`


## LG_XXX_ITMWSDEF

Malzemenin iş istasyonu bazındaki stok seviyeleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `WSREF` | int |  | İş İstasyonu referansı |
| `MINLEVEL` | float |  | Asgari Stok Seviyesi |
| `MAXLEVEL` | float |  | Azami Stok Seviyesi |
| `SAFELEVEL` | float |  | Güvenlik stok seviyesi |
| `MINLEVELCTRL` | smallint |  | Asgari Stok Seviye Kontrolü |
| `MAXLEVELCTRL` | smallint |  | Azami Stok Seviyesi Kontrolü |
| `SAFELEVELCTRL` | smallint |  | Güvenlik stok seviyesi kontrolü |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |

**İndeksler:** `ITEMREF` + `WSREF` + `LOGICALREF`


## LG_XXX_ROUTING

Üretim rotaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Üretim rota kodu |
| `NAME` | varchar | 51 | Üretim rota açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `APPROVED` | smallint |  | Onay durumu. Kaynakta 0: onaylı, 1: onaysız yazıyor; ters olabilir, doğrulayın |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `PRINTCNT` | smallint |  | Basılmış Olanların Sayısı |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`, `GUID`

**İndeksler:** `CODE`; `NAME` + `LOGICALREF`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_RTNGLINE

Üretim rotası satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ROUTINGREF` | int |  | Üretim rotası referansı |
| `LINENO_` | smallint |  | Satır Numarası |
| `OPERATIONREF` | int |  | İşlem referansı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `COSTRELATED` | smallint |  | Maliyet hesaplanacak (0: Hayır 1: Evet) |
| `PLANRELATED` | smallint |  | Planlama yapılacak (0: Hayır 1: Evet) |
| `OUTITEMREF` | int |  | Koşul Malzeme (Sınıf) referansı |
| `LINEEXP` | varchar | 51 | Satır Açıklaması |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |
| `OUTITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

**İndeksler:** `ROUTINGREF` + `LOGICALREF`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_OPERTION

Operasyon tanımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | İşlem kodu |
| `NAME` | varchar | 51 | İşlem açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı |
| `QCCSETREF` | int |  | Kalite Kontrol Seti referansı |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `PRINTCNT` | smallint |  | Basılmış Olanların Sayısı |
| `DISTTYPE` | smallint |  | Dağıtım türü |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `QCCSETREF` | [`LG_XXX_QCSET`](20-kalite-kontrol.md#lg_xxx_qcset) |  |

**İndeksler:** `CODE`; `NAME` + `LOGICALREF`; `ACTIVE` + `CODE`; `NAME` + `LOGICALREF` + `ACTIVE`


## LG_XXX_OPRTREQ

Operasyonların iş istasyonu ve süre ihtiyaçları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OPERATIONREF` | int |  | İşlem kartı referansı |
| `LINENO_` | int |  | Satır Numarası |
| `GROUP_` | smallint |  | İş İstasyonu Grup Kodu |
| `WSREF` | int |  | İş İstasyonu referansı |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `FIXEDSETUPTIME` | int |  | Kurulum Zamanı |
| `BATCHQUANTITY` | float |  | İşlem partisi |
| `RUNTIME` | int |  | İşlem süresi |
| `TRANSBATCHQTY` | float |  | Taşıma partisi |
| `TRANSBATCHTIME` | int |  | Taşıma süresi |
| `INSPTIME` | int |  | Kontrol Zamanı |
| `QUETIME` | int |  | Kuyruk süresi |
| `HEADTIME` | int |  | Operasyon öncesi bekleme süresi |
| `TAILTIME` | int |  | Operasyon sonrası bekleme süresi |
| `USAGEPER` | float |  | Aktif çalışan |
| `EFFICIENCY` | float |  | Verimlilik |
| `PRIORITY` | smallint |  | Öncelik |
| `MINAMOUNT` | float |  | Asgari Miktar |
| `MAXAMOUNT` | float |  | Azami Miktar |
| `CONDITION` | varchar | 251 | Koşul |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `OPERATIONREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |

**İndeksler:** `OPERATIONREF` + `LINENO_`; `OPERATIONREF` + `GROUP_` + `WSREF`; `FIXEDSETUPTIME` + `LOGICALREF`


## LG_XXX_OPREQACTIVITY

Operasyon ihtiyacına bağlı aktiviteler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OPREQREF` | int |  | Operasyon İhtiyaçları referansı |
| `OVHDREF` | int |  | Genel gider (çıkış) referansı |
| `FORMULA` | varchar | 121 | Formül |
| `AMOUNT` | float |  | Tutar |
| `WHENHAPPEN` | smallint |  | Aktivite Zamanı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `OPREQREF` | [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) |  |
| `OVHDREF` | [`LG_XXX_OVERHEADS`](19-maliyet.md#lg_xxx_overheads) |  |


## LG_XXX_OPATTASG

Operasyon ihtiyacının istasyon özellikleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `WSATTASGREF` | int |  | İş İstasyonu Özellik Atamaları referansı |
| `WSATTVALREF` | int |  | İş İstasyonu Özellik Değeri Atamaları referansı |
| `OPREQREF` | int |  | Operasyon İhtiyaçları referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WSATTASGREF` | [`LG_XXX_WSATTASG`](#lg_xxx_wsattasg) |  |
| `WSATTVALREF` | [`LG_XXX_WSATTVAS`](#lg_xxx_wsattvas) |  |
| `OPREQREF` | [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) |  |

**İndeksler:** `WSATTASGREF` + `LOGICALREF` + `OPREQREF` + `WSATTVALREF`


## LG_XXX_PRVOPASG

Rotalardaki önceki operasyon bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ROUTINGREF` | int |  | Üretim rotası referansı |
| `ROUTLINEREF` | int |  | Rota satır referansı |
| `LINEOPREF` | int |  | Satır İşlem referansı |
| `PREVOPREF` | int |  | Önceki operasyon referansı |
| `OVERLAPPER` | float |  | Örtüşme oranı |
| `OVERLAPTYPE` | smallint |  | Örtüşme tipi |
| `OVERLAPAMNT` | float |  | Örtüşme miktarı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](#lg_xxx_rtngline) |  |
| `LINEOPREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |
| `PREVOPREF` | [`LG_XXX_OPERTION`](#lg_xxx_opertion) |  |

**İndeksler:** `ROUTINGREF` + `PREVOPREF` + `LOGICALREF`; `ROUTLINEREF` + `PREVOPREF` + `LOGICALREF`; `PREVOPREF` + `ROUTLINEREF`


## LG_XXX_LNOPASGN

Reçete satırı ve operasyon eşleşmeleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `BOMLINEREF` | int |  | Ürün Reçetesi Satırı referansı |
| `ROUTINGREF` | int |  | Üretim rotası referansı |
| `ROUTLINEREF` | int |  | Üretim rota satırı referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `UOMREF` | int |  | Birim referansı |
| `AMOUNT` | float |  | Miktar |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](#lg_xxx_bomrevsn) |  |
| `BOMLINEREF` | [`LG_XXX_BOMLINE`](#lg_xxx_bomline) |  |
| `ROUTINGREF` | [`LG_XXX_ROUTING`](#lg_xxx_routing) |  |
| `ROUTLINEREF` | [`LG_XXX_RTNGLINE`](#lg_xxx_rtngline) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

**İndeksler:** `BOMREVREF` + `BOMLINEREF` + `LOGICALREF`; `ROUTLINEREF` + `BOMLINEREF`; `LOGICALREF` + `BOMREVREF`


## LG_XXX_LABORREQ

Operasyonların çalışan ihtiyaçları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OPREQREF` | int |  | Operasyon İhtiyaçları referansı |
| `LINENO_` | int |  | Satır Numarası |
| `GROUP_` | smallint |  | Çalışan Grubu |
| `EMPREF` | int |  | Çalışan Kartı referansı |
| `AMOUNT` | float |  | Çalışan sayısı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `OPREQREF` | [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) |  |
| `EMPREF` | [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) |  |

**İndeksler:** `OPREQREF` + `GROUP_` + `EMPREF`; `OPREQREF` + `LINENO_`


## LG_XXX_TOOLREQ

Operasyonların araç ihtiyaçları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OPREQREF` | int |  | Operasyon İhtiyaçları referansı |
| `LINENO_` | int |  | Satır Numarası |
| `TOOLREF` | int |  | Araç referansı |
| `AMOUNT` | float |  | Miktar |
| `UOMREF` | int |  | Birim referansı |
| `OPERATIONREF` | int |  | İşlem referansı |
| `REVREF` | int |  | Ürün reçetesi revizyonu referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `OPREQREF` | [`LG_XXX_OPRTREQ`](#lg_xxx_oprtreq) |  |
| `TOOLREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

**İndeksler:** `OPREQREF` + `LINENO_`; `OPREQREF` + `TOOLREF`


## LG_XXX_MOLDREQ

İş istasyonlarının kalıp ihtiyaçları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `WSREF` | int |  | İş İstasyonu referansı |
| `MOLDREF` | int |  | Kalıp referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | * |

**İndeksler:** `WSREF` + `MOLDREF`


## LG_XXX_WORKSTAT

İş istasyonları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | İş İstasyonu Kodu |
| `NAME` | varchar | 51 | İş İstasyonu Açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `FACTORYDIVNR` | smallint |  | Fabrika İşyeri Numarası |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `CALENDARREF` | int |  | Takvim Referansı |
| `APPROVED` | smallint |  | Onay durumu. Kaynakta 0: onaylı, 1: onaysız yazıyor; ters olabilir, doğrulayın |
| `OPERATIONTIME` | int |  | Günlük Çalışma Saati |
| `HOURLYSTDCOST` | float |  | Saatlik Maliyet |
| `HOURLYSTDRPCOST` | float |  | Saatlik Maliyet (RD) |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `ACTIVE` | smallint |  | Kullanım durumu (0: Kullanımda, 1: Kullanım dışı) |
| `TEXTINC` | smallint |  | Detay açıklama var (0: Hayır, 1: Evet) |
| `IMAGEINC` | smallint |  | Resim İçeriyor |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `ININVENNR` | smallint |  | Mamül/Yarı Mamül Ambar Numarası |
| `OUTINVENNR` | smallint |  | Hammadde ambar numarası |
| `SHFTGRPREF` | int |  | Vardiya Tarafından Kullanılan İş İstasyonu Grubu referansı |
| `HOURDIFFACCREF` | int |  | Zaman farkı muhasebe hesabı referansı |
| `HOURDIFFCENTER` | int |  | Zaman farkı masraf merkezi referansı |
| `PAYDIFFACCREF` | int |  | Ödeme fark hesabı referansı |
| `PAYDIFFCENTER` | int |  | Ödeme farkları masraf merkezi referansı |
| `PROJECTREF` | int |  | Proje Referansı |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SHFTGRPREF` | [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) |  |
| `HOURDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `HOURDIFFCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PAYDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PAYDIFFCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |

**İndeksler:** `CODE`; `NAME` + `LOGICALREF`; `ACTIVE` + `CODE`; `ACTIVE` + `NAME` + `LOGICALREF`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_WSTATPART

İş istasyonu bölümleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `NAME` | varchar | 51 | Adı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `WORKSTATREF` | int |  | İş İstasyonları referansı |
| `ACTIVE` | smallint |  | Kullanım durumu |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE` + `WORKSTATREF`; `NAME`; `ACTIVE` + `CODE` + `WORKSTATREF`; `ACTIVE` + `NAME`


## LG_XXX_WSGRPF

İş istasyonu grupları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | İş İstasyonu Grup Kodu |
| `NAME` | varchar | 51 | İş İstasyonu Grup Açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `PLANTNR` | smallint |  | Fabrika No |
| `APPROVED` | smallint |  | Onay durumu. Kaynakta 0: onaylı, 1: onaysız yazıyor; ters olabilir, doğrulayın |
| `OPERATIONTIME` | int |  | Günlük Çalışma Saati |
| `HOURLYSTDCOST` | float |  | Saatlik Maliyet |
| `HOURLYSTDRPCOST` | float |  | Saatlik Maliyet (RD) |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `ACTIVE` | smallint |  | Kullanım durumu (0: Kullanımda, 1: Kullanım dışı) |
| `TEXTINC` | smallint |  | Detay açıklama var (0: Hayır, 1: Evet) |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `IMAGEINC` | smallint |  | Resim İçeriyor |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `HOURDIFFACCREF` | int |  | Muhasebe hesabı referansı |
| `HOURDIFFCENTER` | int |  | Zaman farkı masraf merkezi |
| `PAYDIFFACCREF` | int |  | Muhasebe hesabı referansı |
| `PAYDIFFCENTER` | int |  | Ücret Farkı (Masraf Merkezi) |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `HOURDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `PAYDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

**İndeksler:** `CODE`; `NAME` + `LOGICALREF`; `ACTIVE` + `CODE`; `ACTIVE` + `NAME` + `LOGICALREF`


## LG_XXX_WSGRPASS

İş istasyonu ve grup bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `WSGRPREF` | int |  | İş İstasyonu Grubu referansı |
| `PRIORITY` | smallint |  | Öncelik |
| `WSREF` | int |  | İş İstasyonu referansı |
| `DOMINSHFTGRP` | smallint |  | Kullanılacak Vardiya |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WSGRPREF` | [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) |  |
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |

**İndeksler:** `WSGRPREF` + `PRIORITY` + `WSREF` + `LOGICALREF`; `WSGRPREF` + `WSREF` + `LOGICALREF`


## LG_XXX_WSCHCODE

İş istasyonu özellikleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | İş İstasyonu Özellik Kodu |
| `NAME` | varchar | 51 | İş İstasyonu Özellik Açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `APPROVED` | smallint |  | Onay durumu. Kaynakta 0: onaylı, 1: onaysız yazıyor; ters olabilir, doğrulayın |
| `ACTIVE` | smallint |  | Kullanım durumu (0: Kullanımda, 1: Kullanım dışı) |
| `TEXTINC` | smallint |  | Detay açıklama var (0: Hayır, 1: Evet) |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`, `GUID`

**İndeksler:** `CODE`; `NAME` + `LOGICALREF`; `ACTIVE` + `CODE`; `ACTIVE` + `NAME` + `LOGICALREF`


## LG_XXX_WSCHVAL

İş istasyonu özellik değerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CHARCODEREF` | int |  | Özellik Kodu Referansı |
| `VALNO` | smallint |  | Değer numarası |
| `CODE` | varchar | 25 | Değer kodu |
| `NAME` | varchar | 51 | Değer açıklaması |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CHARCODEREF` | [`LG_XXX_WSCHCODE`](#lg_xxx_wschcode) |  |

**İndeksler:** `CHARCODEREF`; `VALNO` + `LOGICALREF`; `CHARCODEREF` + `CODE`; `CHARCODEREF` + `NAME` + `LOGICALREF`


## LG_XXX_WSATTASG

İş istasyonuna atanan özellikler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | smallint |  | Kayıt numarası |
| `WSREF` | smallint |  | İş İstasyonu referansı |
| `WSATTRIBREF` | smallint |  | Özellik Kodu Referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |
| `WSATTRIBREF` | [`LG_XXX_WSCHCODE`](#lg_xxx_wschcode) |  |

**İndeksler:** `WSREF` + `WSATTRIBREF` + `LOGICALREF`; `WSATTRIBREF` + `WSREF` + `LOGICALREF`


## LG_XXX_WSATTVAS

İş istasyonuna atanan özellik değerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | smallint |  | Kayıt numarası |
| `WSATTRIBASGNREF` | smallint |  | İş İstasyonu Özellik Atamaları referansı |
| `WSATTRIBVALREF` | smallint |  | Özellik Değeri Referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WSATTRIBASGNREF` | [`LG_XXX_WSATTASG`](#lg_xxx_wsattasg) |  |
| `WSATTRIBVALREF` | [`LG_XXX_WSCHVAL`](#lg_xxx_wschval) |  |

**İndeksler:** `WSATTRIBVALREF` + `WSATTRIBASGNREF` + `LOGICALREF`; `WSATTRIBASGNREF` + `WSATTRIBVALREF` + `LOGICALREF`


## LG_XXX_PRODUCTLINE

Üretim hatları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `FACTORYDIVNR` | smallint |  | Fabrika bölüm numarası |
| `DAILYCAPACHRS` | float |  | Günlük Kapasite (Saatler) |
| `MAXCAPACHRS` | float |  | Azami Kapasite (saat) |
| `MINCAPACHRS` | float |  | Asgari Kapasite (Saat) |
| `WFSTATUS` | int |  | İş akışı durumu |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`; `NAME`; `ACTIVE` + `CODE`; `ACTIVE` + `NAME`


## LG_XXX_EMPLOYEE

Çalışanlar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Çalışan Kodu |
| `NAME` | varchar | 51 | Çalışan Açıklaması |
| `FACTORYDIVNR` | smallint |  | Fabrika İşyeri |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `CALENDARREF` | int |  | Takvim Referansı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `PERSCARDREF` | int |  | Çalışan kartı referansı (İK) |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `OPERATIONTIME` | int |  | Günlük Çalışma Saati |
| `HOURLYSTDCOST` | float |  | Saatlik Maliyet |
| `HOURLYSTDRPCOST` | float |  | Saatlik Maliyet (RD) |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) |
| `IMAGEINC` | smallint |  | Resim İçeriyor |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `SHFTGRPREF` | int |  | Vardiya Tarafından Kullanılan Çalışan Grubu Referansı |
| `EMPNAME` | varchar | 51 | Çalışan adı |
| `EMPSURNAME` | varchar | 51 | Çalışan soyadı |
| `TCKNO` | varchar | 16 | T.C. kimlik numarası |
| `BIRTHDATE` | datetime |  | Doğum tarihi |
| `BLOODGRP` | varchar | 9 | Kan grubu |
| `REGISTERCODE` | varchar | 17 | Sicil numarası |
| `SOCIALSECNO` | varchar | 21 | Sosyal güvenlik numarası |
| `ADDR1` | varchar | 51 | Adres satırı 1 |
| `ADDR2` | varchar | 51 | Adres satırı 2 |
| `DISTRICT` | varchar | 51 | Semt |
| `DISTRICTCODE` | varchar | 13 | Semt kodu |
| `TOWN` | varchar | 51 | İlçe |
| `TOWNCODE` | varchar | 13 | İlçe kodu |
| `CITY` | varchar | 21 | Şehir |
| `CITYCODE` | varchar | 13 | Şehir kodu |
| `COUNTRY` | varchar | 41 | Ülke |
| `COUNTRYCODE` | varchar | 13 | Ülke kodu |
| `TELNRS1` | varchar | 16 | Telefon numarası 1 |
| `TELNRS2` | varchar | 16 | Telefon numarası 2 |
| `EMAILADDR` | varchar | 251 | E-posta adresi |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SHFTGRPREF` | [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) |  |

**İndeksler:** `CODE`; `NAME`; `SITEID` + `ORGLOGICREF`


## LG_XXX_EMPGROUP

Çalışan grupları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Çalışan Grup Kodu |
| `NAME` | varchar | 51 | Çalışan Grup Açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `OPERATIONTIME` | int |  | Günlük Çalışma Saati |
| `HOURLYSTDCOST` | float |  | Saatlik Maliyet |
| `HOURLYSTDRPCOST` | float |  | Saatlik Maliyet (RD) |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) |
| `IMAGEINC` | smallint |  | Resim İçeriyor |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |

**İndeksler:** `CODE`; `NAME`; `SITEID` + `ORGLOGICREF`


## LG_XXX_EMGRPASS

Çalışan ve grup bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `EMPGRPREF` | int |  | Çalışan Grup referansı |
| `PRIORITY` | smallint |  | Öncelik |
| `EMPREF` | int |  | Çalışan referansı |
| `DOMINSHFTGRP` | smallint |  | Kullanılacak Vardiya |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EMPGRPREF` | [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) |  |
| `EMPREF` | [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) |  |

**İndeksler:** `EMPGRPREF` + `PRIORITY` + `EMPREF`; `EMPREF` + `EMPGRPREF`


## LG_XXX_SHIFT

Vardiyalar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `NAME` | varchar | 51 | Açıklama |
| `ACTIVE` | smallint |  | Durumu |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `COSTFACTOR` | float |  | Maliyet Katsayısı |
| `WHOLEDAY` | smallint |  | Tam gün * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `CARDTYPE` | smallint |  | Kart Türü |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREADEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`

**İndeksler:** `CARDTYPE` + `CODE`; `CARDTYPE` + `NAME`; `SITEID` + `ORGLOGICREF`


## LG_XXX_SHFTTIME

Vardiya saatleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SHIFTREF` | int |  | Vardiya referansı |
| `BEGTIME` | int |  | Başlangıç Zamanı |
| `ENDTIME` | int |  | Bitiş Tarihi |
| `COSTFACTOR` | float |  | Maliyet Katsayısı |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SHIFTREF` | [`LG_XXX_SHIFT`](#lg_xxx_shift) |  |

**İndeksler:** `SHIFTREF`; `SITEID` + `ORGLOGICREF`


## LG_XXX_SHFTASGN

Vardiya atamaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SOURCETYPE` | smallint |  | Kaynak Tipi (0: Çalışan; 1: Çalışan Grubu; 2: İş İstasyonu; 3: İş İstasyonu Grubu) |
| `SOURCEREF` | int |  | Kaynak referansı |
| `SHIFTREF` | int |  | Vardiya referansı |
| `BEGDATE` | datetime |  | Başlangıç Günü |
| `LINENR` | smallint |  | Satır Numarası |
| `SHIFTTREF` | int |  | Vardiya zamanı referansı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SOURCEREF` | [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) | `SOURCETYPE = 0` |
| `SOURCEREF` | [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) | `SOURCETYPE = 1` |
| `SOURCEREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | `SOURCETYPE = 2` |
| `SOURCEREF` | [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) | `SOURCETYPE = 3` |
| `SHIFTREF` | [`LG_XXX_SHIFT`](#lg_xxx_shift) |  |
| `SHIFTTREF` | [`LG_XXX_SHFTTIME`](#lg_xxx_shfttime) |  |

**İndeksler:** `SOURCEREF` + `SHIFTREF` + `SHIFTTREF` + `SOURCETYPE`; `SHIFTREF` + `SOURCEREF` + `SHIFTTREF` + `SOURCETYPE`; `SOURCEREF` + `LINENR`; `SOURCETYPE` + `SOURCEREF` + `SHIFTREF`; `SOURCETYPE` + `SHIFTREF` + `SOURCEREF`; `SOURCETYPE` + `SOURCEREF` + `LINENR`; `SOURCEREF` + `SHIFTREF` + `SOURCETYPE` + `BEGDATE`


## LG_XXX_WORKDAY

Çalışma günleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNO` | smallint |  | Kullanıcı numarası |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `FACTORYDIVNR` | smallint |  | Fabrika İşyeri Numarası |
| `BEGDATE` | datetime |  | Başlangıç Tarihi |
| `BEGTIME` | int |  | Başlangıç Zamanı |
| `ENDTIME` | int |  | Bitiş Tarihi |
| `WORKINGDAY` | smallint |  | Çalışma Günü |
| `EXPLAIN` | varchar | 51 | Açıklama |
| `WSREF` | int |  | İş İstasyonu referansı |
| `CAUSEREF` | int |  | Durma nedeni referansı |
| `RESTYPE` | smallint |  | Kaynak Tipi |

Sistem alanları: `SITEID`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | * |

**İndeksler:** `FACTORYNR` + `FACTORYDIVNR`; `SITEID` + `ORGLOGICREF`


## LG_XXX_EXCEPT

Çalışma takvimi istisnaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BEGDATE` | datetime |  | Başlangıç Tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `BEGTIME` | int |  | Başlangıç Zamanı |
| `ENDTIME` | int |  | Bitiş Tarihi |
| `WORKINGDAY` | smallint |  | Çalışma Günü |
| `LINEEXP` | varchar | 51 | Satır Açıklaması |
| `SOURCETYPE` | smallint |  | Kaynak Tipi (0: Çalışan; 1: Çalışan Grubu; 2: İş İstasyonu; 3: İş İstasyonu Grubu) |
| `SOURCEREF` | int |  | Kaynak referansı |
| `LINENR` | smallint |  | Satır Numarası |
| `COSTFACTOR` | float |  | Maliyet Katsayısı |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SOURCEREF` | [`LG_XXX_EMPLOYEE`](#lg_xxx_employee) | `SOURCETYPE = 0` |
| `SOURCEREF` | [`LG_XXX_EMPGROUP`](#lg_xxx_empgroup) | `SOURCETYPE = 1` |
| `SOURCEREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) | `SOURCETYPE = 2` |
| `SOURCEREF` | [`LG_XXX_WSGRPF`](#lg_xxx_wsgrpf) | `SOURCETYPE = 3` |

**İndeksler:** `BEGDATE` + `ENDDATE`; `SITEID` + `ORGLOGICREF`


## LG_XXX_STOPCAUSE

Durma nedenleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `NAME` | varchar | 51 | Açıklama |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `AFFECTSCOST` | smallint |  | Maliyeti Etkiler |
| `AFFECTSPLAN` | smallint |  | Planı Etkiler |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`; `NAME`


## LG_XXX_STOPASGN

İş istasyonuna atanan durma nedenleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `WSREF` | int |  | İş İstasyonu referansı |
| `CAUSEREF` | int |  | Sebep referansı |
| `AFFECTSCOST` | smallint |  | Maliyeti Etkiler |
| `AFFECTSPLAN` | smallint |  | Planı Etkiler |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](#lg_xxx_workstat) |  |
| `CAUSEREF` | [`LG_XXX_STOPCAUSE`](#lg_xxx_stopcause) |  |

**İndeksler:** `WSREF` + `CAUSEREF`


## LG_XXX_FRMPRDPARAM

Firma üretim parametreleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `PARAMCODE` | varchar | 11 | Parametre kodu |
| `PARAMNAME` | varchar | 51 | Parametre açıklaması |
| `PARAMDEFAULT` | float |  | Parametre öndeğeri |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `SETCODE` | varchar | 17 | Firma Üretim Sabiti Kümesi Kodu |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `FIRMNR` + `SETCODE` + `PARAMCODE`; `FIRMNR` + `SETCODE` + `PARAMNAME`


## LG_XXX_DISTTEMP

Dağıtım şablonları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Dağıtım Şablonu Kodu |
| `NAME` | varchar | 51 | Dağıtım Şablonu Açıklaması |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `UOMREF` | int |  | Birim referansı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

**İndeksler:** `UOMREF` + `ITEMREF` + `CODE`; `UOMREF` + `ITEMREF` + `NAME`; `BEGDATE` + `ENDDATE` + `ITEMREF` + `UOMREF` + `LOGICALREF`; `UOMREF` + `LOGICALREF`


## LG_XXX_DISTLINE

Dağıtım şablonu satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DISTTEMPREF` | int |  | Dağıtım Şablonu referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `DISTFACT` | float |  | Dağıtım Katsayısı |
| `LINENO_` | smallint |  | Satır Numarası |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `DISTTEMPREF` | [`LG_XXX_DISTTEMP`](#lg_xxx_disttemp) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `DISTTEMPREF` + `LINENO_`; `ITEMREF` + `LOGICALREF`
