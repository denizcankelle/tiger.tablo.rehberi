# Bakım Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_MNTTEMPLATE`](#lg_xxx_mnttemplate) | Bakım şablonları | 24 |
| [`LG_XXX_MNTTEMPLATELINE`](#lg_xxx_mnttemplateline) | Bakım şablonu satırları | 26 |
| [`LG_XXX_MNTTEMPLATEASGN`](#lg_xxx_mnttemplateasgn) | Bakım şablonu atamaları | 16 |
| [`LG_XXX_MNTDEMANDFICHE`](#lg_xxx_mntdemandfiche) | Bakım talep fişleri | 34 |
| [`LG_XXX_MNTDEMANDLINE`](#lg_xxx_mntdemandline) | Bakım talep satırları | 23 |
| [`LG_XXX_MNTORDERFICHE`](#lg_xxx_mntorderfiche) | Bakım emirleri | 61 |
| [`LG_XXX_MNTORDERLINE`](#lg_xxx_mntorderline) | Bakım emri satırları | 39 |
| [`LG_XXX_MNTLIFEHIST`](#lg_xxx_mntlifehist) | Bakım/kullanım ömrü geçmişi | 15 |

## LG_XXX_MNTTEMPLATE

Bakım şablonları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `CODE`; `NAME`


## LG_XXX_MNTTEMPLATELINE

Bakım şablonu satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TEMPLATEREF` | int |  | Şablon referansı |
| `TMPLGROUPNR` | smallint |  | Şablon grup numarası * |
| `TMPLCODE` | varchar |  | Şablon satır kodu * |
| `TMPLNAME` | varchar |  | Şablon satır adı * |
| `TMPLDEF` | varchar |  | Şablon satır açıklaması * |
| `TMPLDURATION` | float |  | Şablon süresi * |
| `TMPLDURATIONTYPE` | smallint |  | Şablon süre birimi * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `VARIANTREF` | int |  | Varyant referansı |
| `AMOUNT` | float |  | Miktar/tutar |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Birim çevrim katsayısı 1 |
| `UINFO2` | float |  | Birim çevrim katsayısı 2 |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `LINENO_` | smallint |  | Satır numarası |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |

**İndeksler:** `TEMPLATEREF` + `LINENO_`


## LG_XXX_MNTTEMPLATEASGN

Bakım şablonu atamaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `TEMPLATEREF` | int |  | Şablon referansı |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `MNTPREVENTIVE` | smallint |  | Önleyici bakım |
| `MNTINCIDENTAL` | smallint |  | Arızi bakım |
| `MNTPERIODICAL` | smallint |  | Periyodik bakım |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `PRIORITY` | smallint |  | Öncelik |
| `LINENR` | smallint |  | Satır numarası |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |


## LG_XXX_MNTDEMANDFICHE

Bakım talep fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar |  | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `DOCODE` | varchar |  | Belge Numarası |
| `STATUS` | smallint |  | Durum |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `WFSTATUS` | int |  | İş akışı durumu |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `USERNO` | smallint |  | Kullanıcı numarası |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı |
| `PROJECTREF` | int |  | Proje Referansı |
| `PERREF` | int |  | Çalışan referansı * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |
| `FROMWHERE` | smallint |  | Kaynağı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |

**İndeksler:** `FICHENO`; `DATE_` + `TIME_`


## LG_XXX_MNTDEMANDLINE

Bakım talep satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DEMANDFICHEREF` | int |  | Talep Fişi referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `WSREF` | int |  | İş İstasyonu referansı |
| `MAINTTYPE` | smallint |  | Bakım türü |
| `LINETYPE` | smallint |  | Satır Tipi |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `SPECODE` | varchar |  | Özel Kod |
| `LINEEXP` | varchar |  | Satır Açıklaması |
| `STATUS` | smallint |  | Durum |
| `WFSTATUS` | int |  | İş akışı durumu |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `LINENO_` | smallint |  | Satır numarası |
| `PERREF` | int |  | Çalışan referansı * |
| `FICHEDATE` | datetime |  | Fiş tarihi |
| `PROJECTREF` | int |  | Proje Referansı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

**İndeksler:** `DEMANDFICHEREF` + `LINENO_`


## LG_XXX_MNTORDERFICHE

Bakım emirleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar |  | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `DOCODE` | varchar |  | Belge Numarası |
| `STATUS` | smallint |  | Durum |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `GENEXP1` | varchar |  | Genel açıklama 1 |
| `DEMANDLREF` | int |  | Talep satırı referansı * |
| `MAINTITEMREF` | int |  | Bakım yapılan malzeme referansı |
| `MAINTFAREGREF` | int |  | Bakım yapılan sabit kıymet referansı |
| `MAINTWSREF` | int |  | Bakım yapılan iş istasyonu referansı |
| `MAINTTYPE` | smallint |  | Bakım türü |
| `MAINTITEMTYPE` | smallint |  | Bakım yapılan malzeme türü * |
| `MAINTTMPLREF` | int |  | Bakım şablonu referansı |
| `MAINTDURATION` | float |  | Bakım süresi |
| `MAINTDURATIONTYPE` | smallint |  | Bakım süre birimi * |
| `PLNBEGDATE` | datetime |  | Planlanan başlangıç tarihi |
| `PLNBEGTIME` | int |  | Planlanan başlangıç zamanı |
| `PLNENDDATE` | datetime |  | Planlanan bitiş tarihi |
| `PLNENDTIME` | int |  | Planlanan bitiş zamanı |
| `ACTBEGDATE` | datetime |  | Gerçekleşen başlangıç tarihi |
| `ACTBEGTIME` | int |  | Gerçekleşen Başlama Zamanı |
| `ACTENDDATE` | datetime |  | Gerçekleşen Bitiş Tarihi |
| `ACTENDTIME` | int |  | Gerçekleşen Bitiş Zamanı |
| `ISEXPENSE` | smallint |  | Gider mi * |
| `ACTMTRLCOST` | float |  | Gerçekleşen malzeme maliyeti |
| `ACTSRVCOST` | float |  | Gerçekleşen hizmet maliyeti |
| `ACTEMPCOST` | float |  | Gerçekleşen çalışan maliyeti |
| `WFSTATUS` | int |  | İş akışı durumu |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı |
| `PROJECTREF` | int |  | Proje Referansı |
| `PERREF` | int |  | Çalışan referansı * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |
| `APPROVE` | smallint |  | Kilit/onay bilgisi |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `ACTMTRLRPCOST` | float |  | Gerçekleşen malzeme maliyeti (RD) |
| `ACTSRVRPCOST` | float |  | Gerçekleşen hizmet maliyeti (RD) |
| `ACTEMPRPCOST` | float |  | Gerçekleşen çalışan maliyeti (RD) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |

**İndeksler:** `FICHENO`; `DATE_` + `TIME_`


## LG_XXX_MNTORDERLINE

Bakım emri satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ORDERFICHEREF` | int |  | Bakım iş emri referansı |
| `TMPLGROUPNR` | smallint |  | Şablon grup numarası * |
| `TMPLCODE` | varchar |  | Şablon satır kodu * |
| `TMPLNAME` | varchar |  | Şablon satır adı * |
| `TMPLDEF` | varchar |  | Şablon satır açıklaması * |
| `TMPLDURATION` | float |  | Şablon süresi * |
| `TMPLDURATIONTYPE` | smallint |  | Şablon süre birimi * |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `VARIANTREF` | int |  | Varyant referansı |
| `AMOUNT` | float |  | Miktar/tutar |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Birim çevrim katsayısı 1 |
| `UINFO2` | float |  | Birim çevrim katsayısı 2 |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `USAGESLIP` | smallint |  | Sarf fişi * |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `SPECODE` | varchar |  | Özel Kod |
| `STATUS` | smallint |  | Durum |
| `WFSTATUS` | int |  | İş akışı durumu |
| `LINENO_` | smallint |  | Satır numarası |
| `PERREF` | int |  | Çalışan referansı * |
| `FICHEDATE` | datetime |  | Fiş tarihi |
| `PROJECTREF` | int |  | Proje Referansı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `OVERLAPPER` | float |  | Örtüşme oranı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

**İndeksler:** `ORDERFICHEREF` + `LINENO_`


## LG_XXX_MNTLIFEHIST

Bakım/kullanım ömrü geçmişi

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `WSREF` | int |  | İş İstasyonu referansı |
| `ORDERFICHEREF` | int |  | Bakım iş emri referansı |
| `DATE_` | datetime |  | Tarih |
| `LIFETRACKTYPE` | smallint |  | Ömür izleme türü * |
| `LIFETYPE` | smallint |  | Ömür türü * |
| `LIFEVALUE` | float |  | Ömür değeri * |
| `OLDUSAGELIFE` | float |  | Eski kullanım ömrü |
| `NEWUSAGELIFE` | float |  | Yeni kullanım ömrü |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |
