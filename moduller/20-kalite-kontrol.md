# Kalite Kontrol Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_QCSET`](#lg_xxx_qcset) | Kalite kontrol kriter setleri | 22 |
| [`LG_XXX_QCSLINE`](#lg_xxx_qcsline) | Kalite kontrol kriterleri | 25 |
| [`LG_XXX_QCLVAL`](#lg_xxx_qclval) | Kalite kontrol kriter değerleri | 8 |
| [`LG_XXX_QASGN`](#lg_xxx_qasgn) | Kalite kontrol atamaları | 26 |
| [`LG_XXX_XX_SLQCASGN`](#lg_xxx_xx_slqcasgn) | Seri/lot kalite kontrol sonuçları | 22 |
| [`LG_XXX_QCTRANSFERPARAM`](#lg_xxx_qctransferparam) | Kalite kontrol sonrası ambar transfer parametreleri * | 7 |

## LG_XXX_QCSET

Kalite kontrol kriter setleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kalite Kontrol Kodu |
| `NAME` | varchar | 51 | Kalite Kontrol Açıklaması |
| `ITYPE` | smallint |  | Kalite Kontrol Tipi |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`, `GUID`

**İndeksler:** `CODE`; `NAME` + `LOGICALREF`


## LG_XXX_QCSLINE

Kalite kontrol kriterleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kalite Kontrol Satır Kodu |
| `NAME` | varchar | 51 | Kalite kontrol satırı açıklaması |
| `SETREF` | int |  | Kalite Kontrol Seti referansı |
| `QTYPE` | smallint |  | Türü (0: Nicel, 1: Nitel) |
| `QUNIT` | varchar | 11 | Kalite Kontrol Unit |
| `TOOLCODE` | varchar | 25 | Kalite Kontrol Aracı |
| `CONTROLLER` | smallint |  | Kontrol Sorumlusu |
| `INSPPOINT` | smallint |  | Kontrol Noktası |
| `INSPFICHES1` | smallint |  | Malzeme Yönetimi Fişleri |
| `INSPFICHES2` | smallint |  | Satınalma İrsaliyeleri |
| `INSPFICHES3` | smallint |  | Satış dağıtım irsaliyeleri |
| `IMPORTANCE` | varchar | 11 | Öncelik derecesi |
| `FREQUENCY` | float |  | Kalite Kontrol Periyodu |
| `COUNTER` | float |  | Kontrol Sayısı |
| `SAMPLESIZE` | float |  | Numune miktarı |
| `NOMVAL` | float |  | Nominal değer |
| `MINVAL` | float |  | Asgari Değer |
| `MAXVAL` | float |  | Azami Değer |
| `MINTOL` | float |  | (-) Tolerans |
| `MAXTOL` | float |  | (+) Tolerans |
| `EXPLINE` | varchar | 81 | Açıklama Satırı |
| `CONFORMRATE` | smallint |  | Kabul Oranı (%) |
| `LINENO_` | smallint |  | Satır Numarası |
| `TOOLREF` | int |  | Araç referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SETREF` | [`LG_XXX_QCSET`](#lg_xxx_qcset) |  |
| `TOOLREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |

**İndeksler:** `CODE` + `LOGICALREF`; `NAME` + `LOGICALREF`; `SETREF` + `LINENO_` + `LOGICALREF`; `SETREF` + `CODE`


## LG_XXX_QCLVAL

Kalite kontrol kriter değerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kalite Kontrol Değeri Kodu |
| `NAME` | varchar | 51 | Kalite Kontrol Değeri Açıklaması |
| `SETREF` | int |  | Kalite Kontrol Seti referansı |
| `LINEREF` | int |  | Kalite Kontrol Satırı referansı |
| `TARGETFLAG` | smallint |  | Hedef işareti |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `LINENO_` | smallint |  | Satır Numarası |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SETREF` | [`LG_XXX_QCSET`](#lg_xxx_qcset) |  |
| `LINEREF` | [`LG_XXX_QCSLINE`](#lg_xxx_qcsline) |  |

**İndeksler:** `CODE` + `LOGICALREF`; `NAME` + `LOGICALREF`; `LINEREF` + `TARGETFLAG` + `LINENO_` + `LOGICALREF`; `TARGETFLAG` + `SETREF` + `LINENO_` + `LOGICALREF`; `TARGETFLAG` + `LINEREF` + `SETREF` + `LINENO_` + `LOGICALREF`; `LINEREF` + `SETREF` + `CODE` + `LOGICALREF`


## LG_XXX_QASGN

Kalite kontrol atamaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SETREF` | int |  | Kalite Kontrol Seti referansı |
| `LINEREF` | int |  | Kalite Kontrol Satırı referansı |
| `IMPORTANCE` | varchar | 11 | Öncelik derecesi |
| `FREQUENCY` | float |  | Kalite Kontrol Periyodu |
| `COUNTER` | float |  | Kontrol Sayısı |
| `SAMPLESIZE` | float |  | Numune miktarı |
| `NOMVAL` | float |  | Nominal değer |
| `MINVAL` | float |  | Asgari Değer |
| `MINTOL` | float |  | (-) Tolerans |
| `MAXVAL` | float |  | Azami Değer |
| `PLUSTOL` | float |  | (+) Tolerans |
| `INSPPOINT` | smallint |  | Kontrol Noktası |
| `INSPFICHES1` | smallint |  | Malzeme Yönetimi Fişleri |
| `INSPFICHES2` | smallint |  | Satınalma İrsaliyeleri |
| `INSPFICHES3` | smallint |  | Satış dağıtım irsaliyeleri |
| `ASGNREF` | int |  | Atama Referansı |
| `OPITEMREF` | int |  | Ek malzeme referansı |
| `ASGNTYPE` | smallint |  | Atama Türü (0: Malzeme; 2: Operasyon) |
| `VALREF` | int |  | Kalite Kontrol Değeri referansı |
| `LINENO_` | smallint |  | Satır Numarası |
| `REVISIONNO` | int |  | Revizyon numarası |
| `CONFORMRATE` | smallint |  | Kabul Oranı (%) |
| `TOOLCODE` | varchar | 25 | Arça kodu |
| `CONTROLLER` | smallint |  | Kontrol Sorumlusu |
| `TOOLREF` | int |  | Araç referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SETREF` | [`LG_XXX_QCSET`](#lg_xxx_qcset) |  |
| `LINEREF` | [`LG_XXX_QCSLINE`](#lg_xxx_qcsline) |  |
| `OPITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `VALREF` | [`LG_XXX_QCLVAL`](#lg_xxx_qclval) |  |
| `TOOLREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ASGNREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | `ASGNTYPE=0` |
| `ASGNREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) | `ASGNTYPE=2` |

**İndeksler:** `ASGNREF` + `SETREF` + `LINENO_` + `ASGNTYPE` + `LOGICALREF`; `ASGNREF` + `SETREF` + `LINEREF` + `LINENO_` + `VALREF` + `ASGNTYPE` + `LOGICALREF`; `ASGNREF` + `SETREF` + `LINEREF` + `VALREF` + `ASGNTYPE` + `LOGICALREF`; `SETREF` + `LINEREF` + `VALREF` + `LOGICALREF`; `ASGNREF` + `ASGNTYPE` + `SETREF` + `LOGICALREF`; `ASGNREF` + `SETREF` + `LINEREF` + `REVISIONNO` + `VALREF` + `ASGNTYPE` + `LOGICALREF`; `ASGNREF` + `REVISIONNO` + `ASGNTYPE` + `LOGICALREF`; `ASGNREF` + `REVISIONNO` + `SETREF` + `ASGNTYPE` + `LOGICALREF`


## LG_XXX_XX_SLQCASGN

Seri/lot kalite kontrol sonuçları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ASGNTYPE` | smallint |  | Atama Türü (0: Malzeme; 2: Operasyon) |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `FICHEREF` | int |  | Fiş referansı |
| `STTRANSREF` | int |  | Malzeme Hareketi referansı |
| `SLTRANSREF` | int |  | Lot / Seri / Stok Yeri Hareket referansı |
| `QCSETREF` | int |  | Kalite Kontrol Seti referansı |
| `QCCODEREF` | int |  | Kalite kontrol kodu referansı |
| `QCVALREF` | int |  | Kalite kontrol değeri referansı |
| `QCASGNLOGICREF` | int |  | Kalite Kontrol Ataması referansı |
| `QCREVNO` | int |  | Kalite Kontrol Ataması Revizyon Numarası |
| `QTYPE` | smallint |  | Türü (0: Nicel, 1: Nitel) |
| `LINENR` | smallint |  | Satır Numarası |
| `AMOUNT` | float |  | Miktar |
| `QVALUE` | float |  | Kalite Kontrol Değeri |
| `CONFIRMED` | smallint |  | Kalite kontrol değeri uygun (0: Hayır, 1: Evet) |
| `QDATE` | datetime |  | Kalite Kontrol Değeri Giriş Tarihi |
| `CANCELLED` | smallint |  | İptal Edilmiş (0: Hayır, 1: Evet) |
| `LINEEXP` | varchar | 201 | Satır açıklaması |
| `QTIME` | int |  | Kalite kontrol değeri giriş saati |
| `NONCONAMOUNT` | float |  | Uygun olmayan miktar |
| `QCRESULT` | smallint |  | Kalite kontrol sonucu |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | `ASGNTYPE=1` |
| `ITEMREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) | `ASGNTYPE=2` |
| `FICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | `ASGNTYPE=1` |
| `FICHEREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) | `ASGNTYPE=2` |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) | `ASGNTYPE=1` |
| `STTRANSREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) | `ASGNTYPE=2` |
| `SLTRANSREF` | [`LG_XXX_XX_SLTRANS`](01-malzeme.md#lg_xxx_xx_sltrans) |  |
| `QCSETREF` | [`LG_XXX_QCSET`](#lg_xxx_qcset) |  |
| `QCVALREF` | [`LG_XXX_QCLVAL`](#lg_xxx_qclval) |  |
| `QCASGNLOGICREF` | [`LG_XXX_QASGN`](#lg_xxx_qasgn) |  |

**İndeksler:** `ASGNTYPE` + `STTRANSREF` + `LINENR`; `ASGNTYPE` + `SLTRANSREF` + `LINENR`


## LG_XXX_QCTRANSFERPARAM

Kalite kontrol sonrası ambar transfer parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DIVNR` | smallint |  | İşyeri numarası |
| `FACTNR` | smallint |  | Fabrika numarası |
| `WHNR` | smallint |  | Ambar numarası |
| `DESTWHNR` | smallint |  | Hedef ambar numarası |
| `LINENR` | smallint |  | Satır numarası |
| `QCRESULTTYPE` | smallint |  | Kalite kontrol sonucu türü * |
