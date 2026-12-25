# Raporlama Modülü

[← Ana sayfa](../README.md) · 13 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`L_RPFILTS`](#l_rpfilts) | Rapor filtreleri | 23 |
| [`L_RPFILTS001`](#l_rpfilts001) | Rapor filtreleri (001 numaralı firma) | 19 |
| [`L_RPLAYS`](#l_rplays) | Rapor tasarımları | 23 |
| [`L_RPLAYS_001`](#l_rplays_001) | Rapor tasarımları (001 numaralı firma) | 19 |
| [`LOGRPFLT`](#logrpflt) | Logo rapor filtreleri * | 23 |
| [`LOGRPLAYS`](#logrplays) | Logo rapor tasarımları * | 23 |
| [`L_TABLELAYS`](#l_tablelays) | Tablo tasarımları * | 23 |
| [`L_DYNREP`](#l_dynrep) | Dinamik raporlar * | 21 |
| [`L_DYNREPUSRR`](#l_dynrepusrr) | Dinamik rapor kullanıcı yetkileri * | 7 |
| [`LG_XXX_GAUGPARAM`](#lg_xxx_gaugparam) | Gösterge (grafik) parametreleri * | 51 |
| [`LG_XXX_REPQUEUE`](#lg_xxx_repqueue) | Rapor kuyruğu * | 11 |
| [`L_RPFILTSXXX`](#l_rpfiltsxxx) | Rapor filtre şablonları | 16 |
| [`L_RPLAYS_XXX`](#l_rplays_xxx) | Rapor tasarımları | 16 |

## L_RPFILTS

Rapor filtreleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATATYPE` | smallint |  | Veri türü |
| `OWNERID` | int |  | Sahibi |
| `INSTANCE` | int |  | Örnek |
| `DEFAULTFLG` | smallint |  | Öndeğer |
| `TEMPNAME` | varchar |  | Tasarım/filtre adı |
| `EXPLANATION` | varchar |  | Açıklama |
| `DATASIZE` | int |  | Veri boyutu |
| `UPDATEINFO_CREATEDBY` | smallint |  | Oluşturan kullanıcı * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Oluşturulma tarihi * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Oluşturulma saati * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Oluşturulma dakikası * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Oluşturulma saniyesi * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Değiştiren kullanıcı * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Değiştirilme tarihi * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Değiştirilme saati * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Değiştirilme dakikası * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi * |
| `USERDEFAULT` | smallint |  | Kullanıcı öndeğeri |
| `USERNR` | int |  | Kullanıcı numarası |
| `AUTHCODE` | varchar |  | Yetki kodu * |
| `WEBDEFFLG` | smallint |  | Web öndeğeri * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`


## L_RPFILTS001

Rapor filtreleri (001 numaralı firma)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATATYPE` | smallint |  | Tasarım tipi |
| `OWNERID` | int |  | Tasarım no |
| `INSTANCE` | int |  | Örnek no |
| `DEFAULTFLG` | smallint |  | Default bayrağı 1: Default 0: Değil |
| `TEMPNAME` | varchar |  | Tasarım adı |
| `EXPLANATION` | varchar |  | Tasarım açıklaması |
| `DATASIZE` | int |  | Veri uzunluğu |
| `UPDATEINFO_CREATEDBY` | smallint |  | Kaydı Oluşturan Kullanıcının Kodu |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Kaydın Oluşturulduğu Tarih |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Kaydın Oluşturulduğu Saat |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Kaydın Oluşturulduğu Dakika |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Kaydın Oluşturulduğu Saniye |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Kaydı Değiştiren Kullanıcının Kodu |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Kaydın Değiştirildiği Tarih |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Kaydın Değiştirildiği Saat |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Kaydın Değiştirildiği Dakika |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Kaydın Değiştirildiği Saniye |
| `LDATA` | image |  | İç kullanım |

**İndeksler:** `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG` + `LOGICALREF`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME` + `LOGICALREF`


## L_RPLAYS

Rapor tasarımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATATYPE` | smallint |  | Veri türü |
| `OWNERID` | int |  | Sahibi |
| `INSTANCE` | int |  | Örnek |
| `DEFAULTFLG` | smallint |  | Öndeğer |
| `TEMPNAME` | varchar |  | Tasarım/filtre adı |
| `EXPLANATION` | varchar |  | Açıklama |
| `DATASIZE` | int |  | Veri boyutu |
| `UPDATEINFO_CREATEDBY` | smallint |  | Oluşturan kullanıcı * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Oluşturulma tarihi * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Oluşturulma saati * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Oluşturulma dakikası * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Oluşturulma saniyesi * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Değiştiren kullanıcı * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Değiştirilme tarihi * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Değiştirilme saati * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Değiştirilme dakikası * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi * |
| `USERDEFAULT` | smallint |  | Kullanıcı öndeğeri |
| `USERNR` | int |  | Kullanıcı numarası |
| `AUTHCODE` | varchar |  | Yetki kodu * |
| `WEBDEFFLG` | smallint |  | Web öndeğeri * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`


## L_RPLAYS_001

Rapor tasarımları (001 numaralı firma)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATATYPE` | smallint |  | Tasarım tipi |
| `OWNERID` | int |  | Tasarım no |
| `INSTANCE` | int |  | Örnek no |
| `DEFAULTFLG` | smallint |  | Default bayrağı 1: Default 0: Değil |
| `TEMPNAME` | varchar |  | Tasarım adı |
| `EXPLANATION` | varchar |  | Tasarım açıklaması |
| `DATASIZE` | int |  | Veri uzunluğu |
| `UPDATEINFO_CREATEDBY` | smallint |  | Kaydı Oluşturan Kullanıcının Kodu |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Kaydın Oluşturulduğu Tarih |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Kaydın Oluşturulduğu Saat |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Kaydın Oluşturulduğu Dakika |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Kaydın Oluşturulduğu Saniye |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Kaydı Değiştiren Kullanıcının Kodu |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Kaydın Değiştirildiği Tarih |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Kaydın Değiştirildiği Saat |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Kaydın Değiştirildiği Dakika |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Kaydın Değiştirildiği Saniye |
| `LDATA` | image |  | İç kullanım |

**İndeksler:** `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG` + `LOGICALREF`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME` + `LOGICALREF`


## LOGRPFLT

Logo rapor filtreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATATYPE` | smallint |  | Veri türü |
| `OWNERID` | int |  | Sahibi |
| `INSTANCE` | int |  | Örnek |
| `DEFAULTFLG` | smallint |  | Öndeğer |
| `TEMPNAME` | varchar |  | Tasarım/filtre adı |
| `EXPLANATION` | varchar |  | Açıklama |
| `DATASIZE` | int |  | Veri boyutu |
| `UPDATEINFO_CREATEDBY` | smallint |  | Oluşturan kullanıcı * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Oluşturulma tarihi * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Oluşturulma saati * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Oluşturulma dakikası * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Oluşturulma saniyesi * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Değiştiren kullanıcı * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Değiştirilme tarihi * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Değiştirilme saati * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Değiştirilme dakikası * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi * |
| `USERDEFAULT` | smallint |  | Kullanıcı öndeğeri |
| `USERNR` | int |  | Kullanıcı numarası |
| `AUTHCODE` | varchar |  | Yetki kodu * |
| `WEBDEFFLG` | smallint |  | Web öndeğeri * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`


## LOGRPLAYS

Logo rapor tasarımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATATYPE` | smallint |  | Veri türü |
| `OWNERID` | int |  | Sahibi |
| `INSTANCE` | int |  | Örnek |
| `DEFAULTFLG` | smallint |  | Öndeğer |
| `TEMPNAME` | varchar |  | Tasarım/filtre adı |
| `EXPLANATION` | varchar |  | Açıklama |
| `DATASIZE` | int |  | Veri boyutu |
| `UPDATEINFO_CREATEDBY` | smallint |  | Oluşturan kullanıcı * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Oluşturulma tarihi * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Oluşturulma saati * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Oluşturulma dakikası * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Oluşturulma saniyesi * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Değiştiren kullanıcı * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Değiştirilme tarihi * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Değiştirilme saati * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Değiştirilme dakikası * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi * |
| `USERDEFAULT` | smallint |  | Kullanıcı öndeğeri |
| `USERNR` | int |  | Kullanıcı numarası |
| `AUTHCODE` | varchar |  | Yetki kodu * |
| `WEBDEFFLG` | smallint |  | Web öndeğeri * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`


## L_TABLELAYS

Tablo tasarımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATATYPE` | smallint |  | Veri türü |
| `OWNERID` | int |  | Sahibi |
| `INSTANCE` | int |  | Örnek |
| `DEFAULTFLG` | smallint |  | Öndeğer |
| `TEMPNAME` | varchar |  | Tasarım/filtre adı |
| `EXPLANATION` | varchar |  | Açıklama |
| `DATASIZE` | int |  | Veri boyutu |
| `UPDATEINFO_CREATEDBY` | smallint |  | Oluşturan kullanıcı * |
| `UPDATEINFO_CREATEDDATE` | datetime |  | Oluşturulma tarihi * |
| `UPDATEINFO_CREATEDHOUR` | smallint |  | Oluşturulma saati * |
| `UPDATEINFO_CREATEDMIN` | smallint |  | Oluşturulma dakikası * |
| `UPDATEINFO_CREATEDSEC` | smallint |  | Oluşturulma saniyesi * |
| `UPDATEINFO_MODIFIEDBY` | smallint |  | Değiştiren kullanıcı * |
| `UPDATEINFO_MODIFIEDDATE` | datetime |  | Değiştirilme tarihi * |
| `UPDATEINFO_MODIFIEDHOUR` | smallint |  | Değiştirilme saati * |
| `UPDATEINFO_MODIFIEDMIN` | smallint |  | Değiştirilme dakikası * |
| `UPDATEINFO_MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi * |
| `USERDEFAULT` | smallint |  | Kullanıcı öndeğeri |
| `USERNR` | int |  | Kullanıcı numarası |
| `AUTHCODE` | varchar |  | Yetki kodu * |
| `WEBDEFFLG` | smallint |  | Web öndeğeri * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`; `DATATYPE` + `OWNERID` + `INSTANCE` + `DEFAULTFLG`; `DATATYPE` + `OWNERID` + `INSTANCE` + `TEMPNAME`


## L_DYNREP

Dinamik raporlar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `REPID` | int |  | Rapor kimliği * |
| `MODULEID` | smallint |  | Modül kimliği |
| `REPORTGRPID` | smallint |  | Rapor grubu kimliği * |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) |
| `REPORTOWNER` | smallint |  | Rapor sahibi * |
| `REPORTTYPE` | smallint |  | Rapor türü * |
| `GETTFROMFILTER` | smallint |  | Başlığı filtreden al * |
| `PRNTTALLPAGES` | smallint |  | Başlığı bütün sayfalara yazdır * |
| `GETSHWDETFILTER` | smallint |  | Detay gösterimini filtreden al * |
| `ENGINEVER` | int |  | Rapor motoru sürümü |
| `REPORTVER` | varchar |  | Rapor sürümü * |
| `DONTPRNTMSTRDETNOTEX` | smallint |  | Detayı olmayan ana satırı yazdırma |
| `NAME` | varchar |  | Ad/açıklama |
| `NAME_LNGLISTID` | int |  | Rapor adı dil listesi kimliği * |
| `TITLE` | varchar |  | Unvan/başlık |
| `TITLE_LNGLISTID` | int |  | Rapor başlığı dil listesi kimliği * |
| `DBTYPE` | smallint |  | Veritabanı türü * |
| `USERCANSORTGRP` | smallint |  | Kullanıcı grupları sıralayabilir * |
| `FLNAMEFORNAV` | varchar |  | Gezinme için dosya adı * |
| `LDATA` | image |  | İkili veri içeriği |

**İndeksler:** `REPID`


## L_DYNREPUSRR

Dinamik rapor kullanıcı yetkileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `REPID` | int |  | Rapor kimliği * |
| `ALLOWCUSTDSGN` | smallint |  | Tasarım değişikliğine izin ver * |
| `ALLOWCUSTDSGNSEL` | smallint |  | Tasarım seçimine izin ver * |
| `ALLOWUSEREPORT` | smallint |  | Rapor kullanımına izin ver * |
| `FIRMNR` | smallint |  | Firma Numarası |

**İndeksler:** `USERNR` + `FIRMNR`


## LG_XXX_GAUGPARAM

Gösterge (grafik) parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `GAUGTYPE` | smallint |  | Gösterge Türü |
| `CARDREF` | int |  | Kart Referansı |
| `BRANCH` | smallint |  | İşyeri |
| `CURRTYPE` | smallint |  | Döviz Türü |
| `CARDTYPE` | smallint |  | Kart Türü |
| `ANTIALS` | smallint |  | Kenar yumuşatma |
| `SHOWMARGIN` | smallint |  | Kenar boşluğunu göster |
| `SHOWCIRCLES` | smallint |  | Daireleri göster |
| `SHOWMAINTICKS` | smallint |  | Ana çizgileri göster |
| `SHOWSUBTICKS` | smallint |  | Ara çizgileri göster |
| `SHOWINDICATORMIN` | smallint |  | Alt bölge göstergesini göster |
| `SHOWINDICATORMID` | smallint |  | Orta bölge göstergesini göster |
| `SHOWINDICATORMAX` | smallint |  | Üst bölge göstergesini göster |
| `SHOWVALUES` | smallint |  | Değerleri göster |
| `SHOWCENTER` | smallint |  | Merkezi göster |
| `SHOWFRAME` | smallint |  | Çerçeveyi göster |
| `SHOW3D` | smallint |  | Üç boyutlu göster |
| `SHOWCAPTION` | smallint |  | Başlığı göster |
| `INDMIN` | int |  | Alt bölge sınırı * |
| `INDMAX` | int |  | Üst bölge sınırı * |
| `CENTRADIUS` | int |  | Merkez yarıçapı * |
| `CIRCRADIUS` | int |  | Daire yarıçapı |
| `SCALE` | int |  | Ölçek * |
| `SCALEST` | int |  | Ölçek başlangıcı * |
| `ANGLE` | int |  | Açı |
| `AWIDTH` | int |  | İbre genişliği * |
| `NMAINT` | int |  | Ana çizgi sayısı * |
| `LMAINT` | int |  | Ana çizgi uzunluğu * |
| `LSUBT` | int |  | Ara çizgi uzunluğu * |
| `CAPT` | varchar |  | Başlık metni * |
| `MINC` | int |  | Alt bölge rengi * |
| `MIDC` | int |  | Orta bölge rengi * |
| `MAXC` | int |  | Üst bölge rengi * |
| `FACEC` | int |  | Gösterge zemini rengi * |
| `TICKSC` | int |  | Çizgi rengi * |
| `VALUEC` | int |  | Değer rengi * |
| `CAPTIONC` | int |  | Başlık rengi * |
| `ARROWC` | int |  | İbre rengi * |
| `MARGINC` | int |  | Kenar rengi * |
| `CENTERC` | int |  | Merkez rengi * |
| `CIRCLEC` | int |  | Daire rengi * |
| `TIMEINTERVAL` | float |  | Zaman aralığı * |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `HORZROTATE` | smallint |  | Yatay döndürme * |
| `VERTROTATE` | smallint |  | Dikey döndürme * |
| `RATE3B` | smallint |  | Üç boyut oranı * |
| `ENLARGERATE` | smallint |  | Büyütme oranı * |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `USERNR` + `GAUGTYPE`


## LG_XXX_REPQUEUE

Rapor kuyruğu *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TASKID` | int |  | Görev kimliği * |
| `QUEUEID` | varchar |  | Kuyruk kimliği |
| `DEVTYPE` | smallint |  | Çıktı aygıtı türü * |
| `GRIDTYPE` | smallint |  | Liste türü * |
| `CUSTDSGREF` | int |  | Özel tasarım referansı * |
| `FILTERREF` | int |  | Satış etkinlikleri ağacı malzeme filtreleri referansı |
| `QUEUEDATE` | datetime |  | Kuyruğa alınma tarihi |
| `QUEUETIME` | int |  | Kuyruk süresi |
| `STATUS` | smallint |  | Durum |
| `RESULT` | smallint |  | Sonuç |


## L_RPFILTSXXX

Rapor filtre şablonları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası (birincil anahtar) |
| `DEFAULTFLG` | smallint |  | Varsayılan |
| `EXPLANATION` | varchar | 81 | Açıklama |
| `USERNR` | int |  | Kullanıcı numarası |
| `AUTHCODE` | varchar | 11 | Yetki kodu |
| `LDATA` | image |  | İkili veri içeriği |

Sistem alanları: `UPDATEINFO_CREATEDBY`, `UPDATEINFO_CREATEDDATE`, `UPDATEINFO_CREATEDHOUR`, `UPDATEINFO_CREATEDMIN`, `UPDATEINFO_CREATEDSEC`, `UPDATEINFO_MODIFIEDBY`, `UPDATEINFO_MODIFIEDDATE`, `UPDATEINFO_MODIFIEDHOUR`, `UPDATEINFO_MODIFIEDMIN`, `UPDATEINFO_MODIFIEDSEC`


## L_RPLAYS_XXX

Rapor tasarımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası (birincil anahtar) |
| `DEFAULTFLG` | smallint |  | Varsayılan |
| `EXPLANATION` | varchar | 81 | Açıklama |
| `USERNR` | int |  | Kullanıcı numarası |
| `AUTHCODE` | varchar | 11 | Yetki kodu |
| `LDATA` | image |  | İkili veri içeriği |

Sistem alanları: `UPDATEINFO_CREATEDBY`, `UPDATEINFO_CREATEDDATE`, `UPDATEINFO_CREATEDHOUR`, `UPDATEINFO_CREATEDMIN`, `UPDATEINFO_CREATEDSEC`, `UPDATEINFO_MODIFIEDBY`, `UPDATEINFO_MODIFIEDDATE`, `UPDATEINFO_MODIFIEDHOUR`, `UPDATEINFO_MODIFIEDMIN`, `UPDATEINFO_MODIFIEDSEC`
