# MRP ve Planlama Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_MRPHEAD`](#lg_xxx_mrphead) | MRP ve MPS başlıkları | 73 |
| [`LG_XXX_MRPLINE`](#lg_xxx_mrpline) | MRP satırları | 28 |
| [`LG_XXX_MRPPEGGING`](#lg_xxx_mrppegging) | MRP ihtiyaç bağlantıları | 11 |
| [`LG_XXX_MRPPROPOSAL`](#lg_xxx_mrpproposal) | MRP önerileri | 15 |
| [`LG_XXX_MRPITEM`](#lg_xxx_mrpitem) | MRP kapsamındaki malzemeler | 5 |
| [`LG_XXX_MRPITEMCHG`](#lg_xxx_mrpitemchg) | MRP sonrası değişen malzemeler * | 4 |

## LG_XXX_MRPHEAD

MRP ve MPS başlıkları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `DEFINITION_` | varchar | 51 | Açıklama |
| `RUNTYPE` | smallint |  | Planlama türü (1: MPS; 2: MRP) |
| `RUNDATE` | datetime |  | Planlama tarihi |
| `USERNO` | smallint |  | Kullanıcı numarası |
| `FACTNO` | smallint |  | Fabrika Numarası |
| `BEGDATE` | datetime |  | Başlangıç Tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `ACTIVE` | smallint |  | Kullanım durumu |
| `DAYCNT` | smallint |  | Gün sayısı |
| `WEEKCNT` | smallint |  | Hafta sayısı |
| `MONTHCNT` | smallint |  | Ay sayısı |
| `FROZCNT` | smallint |  | Sabitlenecek Günler |
| `CHANGEFROZ` | smallint |  | Kesinleşen Günler Değişim Durumu |
| `WKDYPAR` | smallint |  | Haftadan Günlere Dağıtım Parametreleri |
| `MODYPAR` | smallint |  | Aydan Günlere Dağıtım Parametreleri |
| `TMPINPAR` | smallint |  | Konsinye Girişleri Eklenecek |
| `SALORDPAR` | smallint |  | İndirilecek Alınan Siparişler |
| `PURORDPAR` | smallint |  | Verilen siparişler eklenecek |
| `PLNINPAR` | smallint |  | Planlanan girişler eklenecek |
| `PLNOUTPAR` | smallint |  | İndirilecek planlanan çıkışlar |
| `SALREZPAR` | smallint |  | Sadece rezerve satış siparişleri indirilecektir |
| `WHLIST1` | varchar | 251 | Ambar listesi 1 |
| `WHLIST2` | varchar | 251 | Ambar listesi 2 |
| `WHLIST3` | varchar | 251 | Ambar listesi 3 |
| `WHLIST4` | varchar | 251 | Ambar listesi 4 |
| `MPSFORSORD` | smallint |  | Siparişler için MPS |
| `DEMFICHEPAR` | smallint |  | Talep Fişleri Silinecek |
| `DEPMPS` | smallint |  | Bağımlı/Bağımsız MRP (0: Bağımsız; 1: Bağımlı) |
| `CHKRESOCC` | smallint |  | Kaynak kullanımı (0: Bakılmasın; 1: Bakılsın) |
| `WHLIST5` | varchar | 251 | Listedeki ambar 5 |
| `WHLIST6` | varchar | 251 | Listedeki ambar 6 |
| `WHLIST7` | varchar | 251 | Listedeki ambar 7 |
| `WHLIST8` | varchar | 251 | Listedeki ambar 8 |
| `WHLIST9` … `WHLIST40` | varchar |  | Listedeki ambar (32 alan) |
| `MEETPLNINPAR` | smallint |  | Planlanan girişle karşılama parametresi * |
| `BEGTIME` | int |  | Başlangıç saati |
| `MPSFORDEM` | smallint |  | Talepler için MPS |
| `SAFETYSTOCKLEVEL` | smallint |  | Güvenlik stoku seviyesi * |
| `FORECASTFORDEM` | smallint |  | Talepler için tahmin * |
| `PURORDPROPOSPAR` | smallint |  | Satınalma siparişi öneri parametresi * |

**İndeksler:** `RUNTYPE` + `CODE`; `RUNTYPE` + `DEFINITION_`; `RUNTYPE` + `FACTNO` + `RUNDATE`


## LG_XXX_MRPLINE

MRP satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNO` | smallint |  | Kullanıcı numarası |
| `FACTNO` | smallint |  | Fabrika Numarası |
| `RUNDATE` | datetime |  | Planlama tarihi |
| `LINETYPE` | smallint |  | Satır Tipi (1: MPS; 2: MRP) |
| `DUEDATE` | datetime |  | Vade |
| `PARITEMREF` | int |  | Malzeme Sınıfı Referansı (Malzeme sınıfı detayı içeren satırlar için) |
| `ITEMREF` | int |  | Malzeme referansı |
| `UNITREF` | int |  | Ana Birim referansı |
| `REQAMOUNT` | float |  | Toplam gereksinim miktarı |
| `PRODAMOUNT` | float |  | Toplam üretim miktarı |
| `FROZEN` | smallint |  | Dondurulmuş |
| `CUSTORDERS` | float |  | Müşteri Siparişleri Tutarı |
| `USERDEMAND` | float |  | Kullanıcı talepleri miktarı |
| `UNSIZEDAMOUNT` | float |  | Başlangıç Kullanıcı Tutarı |
| `PARENTLINEREF` | int |  | Üst MRP satırı referansı |
| `HEADERREF` | int |  | Başlık referansı |
| `USERINVEN` | float |  | Hedef stok |
| `DEMANDTOTAL` | float |  | Talep Fişleri Toplamı |
| `PLNINVENCHG` | float |  | Planlanan stok seviyesi değişimi |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonları Referansı |
| `SUPPLIERREF` | int |  | Cari Hesap referansı |
| `PRIORITY` | smallint |  | Öncelik |
| `ORDLINEREF` | int |  | Sipariş hareketleri referansı |
| `VARIANTREF` | int |  | Varyant referansı |
| `OPERATIONREF` | int |  | Operasyon referansı |
| `WSREF` | int |  | İş İstasyonu referansı |
| `BOMTYPE` | smallint |  | Reçete türü |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PARITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PARENTLINEREF` | [`LG_XXX_MRPLINE`](#lg_xxx_mrpline) |  |
| `HEADERREF` | [`LG_XXX_MRPHEAD`](#lg_xxx_mrphead) |  |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |

**İndeksler:** `LINETYPE` + `HEADERREF` + `ITEMREF` + `VARIANTREF` + `DUEDATE` + `PARENTLINEREF` + `ORDLINEREF`; `BOMREVREF`


## LG_XXX_MRPPEGGING

MRP ihtiyaç bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PARENTTYPE` | smallint |  | Talep/Kaynak Türü |
| `PARENTREF` | int |  | Ana referansı |
| `CHILDTYPE` | smallint |  | Alt Malzeme (3: MRP Satır; 4: MRP Öneri; 5: Alış Sip.; 6: Üretim Emri; 7: Fason Sip.) |
| `CHILDREF` | int |  | Alt Malzeme |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `UNITREF` | int |  | Ana Birim referansı (Malz. Kartı) |
| `AMOUNT` | float |  | Tutar |
| `ORDPERIOD` | int |  | Periyot numarası |
| `HEADERREF` | int |  | Başlık referansı |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `PARENTREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | `PARENTTYPE = 1` |
| `PARENTREF` | [`LG_XXX_MRPLINE`](#lg_xxx_mrpline) | `PARENTTYPE = 3` |
| `PARENTREF` | [`LG_XXX_MRPPROPOSAL`](#lg_xxx_mrpproposal) | `PARENTTYPE = 4` |
| `PARENTREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | `PARENTTYPE = 5` |
| `PARENTREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) | `PARENTTYPE = 6` |
| `CHILDREF` | [`LG_XXX_MRPLINE`](#lg_xxx_mrpline) | `CHILDTYPE = 3` |
| `CHILDREF` | [`LG_XXX_MRPPROPOSAL`](#lg_xxx_mrpproposal) | `CHILDTYPE = 4` |
| `CHILDREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) | `CHILDTYPE = 5` |
| `CHILDREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) | `CHILDTYPE = 6` |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `PARENTTYPE` + `HEADERREF` + `PARENTREF`; `CHILDTYPE` + `CHILDREF`


## LG_XXX_MRPPROPOSAL

MRP önerileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PROPOSALTYPE` | smallint |  | Öneri türü (0: Verilen sipariş; 1: Üretim emri; 2: Fason siparişi) |
| `PROPOSALDATE` | datetime |  | Öneri tarihi |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `UNITREF` | int |  | Birim referansı |
| `AMOUNT` | float |  | Tutar |
| `CLREF` | int |  | Müşteri referansı |
| `BOMREF` | int |  | Ürün Reçetesi Referansı |
| `REVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `PEGGEDAMOUNT` | float |  | Gerçekleşen miktar |
| `PARENTPROPREF` | int |  | Ana Öneri referansı |
| `SOURCETYPE` | smallint |  | Kaynak türü (1: MPS; 2: MRP) |
| `SOURCEREF` | int |  | Kaynak referansı |
| `MOVEDTODEMAND` | smallint |  | Talep Kısmına |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `BOMREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `REVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `PARENTPROPREF` | [`LG_XXX_MRPPROPOSAL`](#lg_xxx_mrpproposal) |  |
| `SOURCEREF` | [`LG_XXX_MRPHEAD`](#lg_xxx_mrphead) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `ITEMREF` + `VARIANTREF` + `PROPOSALDATE`


## LG_XXX_MRPITEM

MRP kapsamındaki malzemeler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `HEADERREF` | int |  | MRP ve MPS Başlık referansı |
| `ITEMREF` | int |  | Malzeme Kartları Referansı |
| `CHANGED` | smallint |  | Değişmiş / Değişmemiş |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `HEADERREF` + `ITEMREF` + `VARIANTREF`


## LG_XXX_MRPITEMCHG

MRP sonrası değişen malzemeler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme Kartları Referansı |
| `PARITEMREF` | int |  | Malzeme Kartları Referansı |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
