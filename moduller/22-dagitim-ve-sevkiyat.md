# Dağıtım ve Sevkiyat Modülü

[← Ana sayfa](../README.md) · 13 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_DISTORD`](#lg_xxx_xx_distord) | Dağıtım emirleri | 36 |
| [`LG_XXX_XX_DISTORDLINE`](#lg_xxx_xx_distordline) | Dağıtım emri satırları | 70 |
| [`LG_XXX_DISTROUTING`](#lg_xxx_distrouting) | Dağıtım rotaları | 22 |
| [`LG_XXX_DISTROUTLINE`](#lg_xxx_distroutline) | Dağıtım rotası satırları | 12 |
| [`LG_XXX_DISTVEHICLE`](#lg_xxx_distvehicle) | Dağıtım araçları | 47 |
| [`LG_XXX_VEHICLECLSHIP`](#lg_xxx_vehicleclship) | Araçların cari hesap/sevkiyat adresi günleri | 9 |
| [`LG_XXX_VEHICLEWHOUSE`](#lg_xxx_vehiclewhouse) | Araçların ambar sevkiyat günleri | 7 |
| [`L_DRIVERS`](#l_drivers) | Şoförler | 6 |
| [`L_SHPAGENT`](#l_shpagent) | Taşıyıcı (sevkiyat) firmaları | 27 |
| [`L_SHPTYPES`](#l_shptypes) | Teslimat şekilleri | 5 |
| [`L_PCKCODES`](#l_pckcodes) | Paket/kap kodları | 5 |
| [`LG_XXX_XX_UETDSVOYAGE`](#lg_xxx_xx_uetdsvoyage) | U-ETDS sefer bildirimleri | 23 |
| [`LG_XXX_XX_UETDSCARGOINFO`](#lg_xxx_xx_uetdscargoinfo) | U-ETDS yük bilgileri | 35 |

## LG_XXX_XX_DISTORD

Dağıtım emirleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar | 17 | Dağıtım Emri Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `VEHICLEREF` | int |  | Araç referansı |
| `ROUTREF` | int |  | Dağıtım Rotası referansı |
| `STATUS` | smallint |  | Durumu (0: Öneri; 1: Sevk Edilebilir; 2: Sevk Edildi) |
| `MAXCLIENTLIMIT` | smallint |  | Azami Müşteri Limiti |
| `LOADRATE` | float |  | Yükleme Oranı |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `GODATE` | datetime |  | Dağıtım aracı başlangıç tarihi |
| `RETURNDATE` | datetime |  | Dağıtım aracı iade tarihi |
| `ORDFCWITHPAY` | smallint |  | Ödemeli sipariş fişi * |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler (0: etkilemez, 1: etkiler) |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORY` | smallint |  | Fabrika |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `VEHICLEREF` | [`LG_XXX_DISTVEHICLE`](#lg_xxx_distvehicle) |  |
| `ROUTREF` | [`LG_XXX_DISTROUTING`](#lg_xxx_distrouting) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |

**İndeksler:** `FICHENO`; `DATE_`


## LG_XXX_XX_DISTORDLINE

Dağıtım emri satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DISTORDERREF` | int |  | Dağıtım Emri Referansı |
| `ITEMREF` | int |  | Malzeme referansı |
| `LINETYPE` | smallint |  | Satır Tipi (1: İndirim; 2: Promosyon; 7: Karma Koli) |
| `ORDFICHEREF` | int |  | Sipariş fişi referansı |
| `ORDLINEREF` | int |  | Sipariş fiş satırı referansı |
| `CLIENTREF` | int |  | Müşteri referansı |
| `SALESMAN` | int |  | Satış Temsilcisi Referansı |
| `DATE_` | datetime |  | Tarih |
| `DUEDATE` | datetime |  | Sevkiyat tarihi |
| `ORDERAMOUNT` | float |  | Sipariş satırında kalan miktar |
| `SHIPAMOUNT` | float |  | Sevkiyat miktarı |
| `REMAMOUNT` | float |  | Dağıtım kalan miktar |
| `UOMREF` | int |  | Birim referansı |
| `COUNTRYCODE` | varchar | 13 | Ülke Kodu |
| `CITYCODE` | varchar | 13 | Şehir Kodu |
| `TOWNCODE` | varchar | 13 | İlçe kodu |
| `DISTRICTCODE` | varchar | 13 | Semt Kodu |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORY` | smallint |  | Fabrika Numarası |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `RISKSTATUS` | smallint |  | Risk durumu (0: Riskli Değil; 1: Riskli; 2: Stok Yetersiz) |
| `CAMPAIGNREFS1` … `CAMPAIGNREFS5` | int |  | Kampanya Kartı Referansı (5 alan) |
| `POINTCAMPREF` | int |  | Kampanya puanı referansı |
| `ITEMTRACKTYPE` | smallint |  | Malzeme İzleme Tipi |
| `LOCTRACKING` | smallint |  | Stok Yeri Takibi |
| `LINENR` | smallint |  | Satır Numarası |
| `REASONFORNOTSHP` | smallint |  | Sevk edilememe nedeni |
| `CMPGLINEREF` | int |  | Kampanya Satırı Referansı |
| `DORDSTATUS` | smallint |  | Dağıtım Emri Durumu |
| `DORDGODATE` | datetime |  | Dağıtım Emri Sevkiyat Tarihi |
| `DORDRETURNDATE` | datetime |  | Dağıtım Emri İade Tarihi |
| `UINFO1` | float |  | Çevrim Katsayısı |
| `UINFO2` | float |  | Çevrim Katsayısı |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `GROSSUINFO1` | float |  | Brüt Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Çevrim Katsayısı 2 |
| `ORDLNWITHPAY` | smallint |  | Ödemeli sipariş satırı |
| `POINTCAMPREFS1` | int |  | Puan kampanyası kartı referansı 1 |
| `POINTCAMPREFS2` | int |  | Puan kampanyası kartı referansı 2 |
| `POINTCAMPREFS3` | int |  | Puan kampanyası kartı referansı 3 |
| `POINTCAMPREFS4` | int |  | Puan kampanyası kartı referansı 4 |
| `CMPGLINEREFS1` | int |  | Kampanya satırı referansı 1 |
| `CMPGLINEREFS2` | int |  | Kampanya satırı referansı 2 |
| `CMPGLINEREFS3` | int |  | Kampanya satırı referansı 3 |
| `CMPGLINEREFS4` | int |  | Kampanya satırı referansı 4 |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler (0: etkilemez, 1: etkiler) |
| `VARIANTREF` | int |  | Varyant referansı |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `PLNSHIPDAY` | smallint |  | Planlanan sevk günü |
| `PLNSHIPTIME` | int |  | Planlanan sevk saati |
| `ACTSHIPDAY` | smallint |  | Gerçekleşen sevk günü |
| `ACTSHIPTIME` | int |  | Gerçekleşen sevk saati |
| `DISTANCE` | float |  | Mesafe |
| `PREPSTATUS` | smallint |  | Hazırlık durumu * |
| `DISTROUTELNREF` | int |  | Dağıtım rotası satırı referansı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `DISTORDERREF` | [`LG_XXX_XX_DISTORD`](#lg_xxx_xx_distord) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `ORDLINEREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `SALESMAN` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `CAMPAIGNREFS1` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS2` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS3` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS4` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS5` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `POINTCAMPREF` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CMPGLINEREF` | [`LG_XXX_CMPGNLINE`](06-satis-ve-fiyat.md#lg_xxx_cmpgnline) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `DISTORDERREF`; `ORDFICHEREF`; `ORDLINEREF` + `CLIENTREF`; `DUEDATE`; `DISTORDERREF` + `ITEMREF` + `VARIANTREF` + `LINETYPE`


## LG_XXX_DISTROUTING

Dağıtım rotaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `NAME` | varchar | 51 | Açıklama |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `ACTIVE` | smallint |  | Kullanım durumu |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`; `NAME`; `ACTIVE` + `CODE`; `ACTIVE` + `NAME`


## LG_XXX_DISTROUTLINE

Dağıtım rotası satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DISTROUTREF` | int |  | Dağıtım Rotası referansı |
| `LINENR` | smallint |  | Satır Numarası |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `BCOUNTRYCODE` | varchar | 13 | Başlangıç ülke kodu |
| `BCITYCODE` | varchar | 13 | Başlangıç şehir kodu |
| `BTOWNCODE` | varchar | 13 | Başlangıç ilçe kodu |
| `BDISTRICTCODE` | varchar | 13 | Başlangıç semt kodu |
| `ECOUNTRYCODE` | varchar | 13 | Bitiş Ülke Kodu |
| `ECITYCODE` | varchar | 13 | Bitiş Şehir Kodu |
| `ETOWNCODE` | varchar | 13 | Bitiş İlçe Kodu |
| `EDISTRICTCODE` | varchar | 13 | Bitiş Semt Kodu |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `DISTROUTREF` | [`LG_XXX_DISTROUTING`](#lg_xxx_distrouting) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |

**İndeksler:** `DISTROUTREF`; `DISTROUTREF` + `LINENR`


## LG_XXX_DISTVEHICLE

Dağıtım araçları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `DEFINITION` | varchar | 51 | Açıklama |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `PLAQUE` | varchar | 13 | Plaka |
| `WIDTH` | float |  | Genişlik |
| `LENGTH` | float |  | Uzunluk |
| `HEIGHT` | float |  | Yükseklik |
| `AREA` | float |  | Alan |
| `VOLUME_` | float |  | Hacim |
| `WEIGHT` | float |  | Ağırlık |
| `WIDTHREF` | int |  | Genişlik referansı |
| `LENGTHREF` | int |  | Uzunluk referansı |
| `HEIGHTREF` | int |  | Yükseklik referansı |
| `AREAREF` | int |  | Alan Referansı |
| `VOLUMEREF` | int |  | Hacim referansı |
| `WEIGHTREF` | int |  | Ağırlık referansı |
| `SCORE` | float |  | Puan |
| `USER1` | varchar | 51 | Kullanıcı 1 |
| `USER2` | varchar | 51 | Kullanıcı 2 |
| `ACTIVE` | smallint |  | Kullanım durumu |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `UNITCOST` | float |  | Birim maliyeti |
| `UNITCOSTCODE` | varchar |  | Birim maliyet kodu * |
| `WAITINGPRICE` | float |  | Bekleme ücreti * |
| `FIXEDPRICE` | float |  | Sabit fiyat * |
| `MINIMALPRICE` | float |  | Asgari fiyat * |
| `ITMSPECODE` | varchar |  | Malzeme özel kodu * |
| `ITMSPECODE2` | varchar |  | Malzeme özel kodu 2 * |
| `ITMSPECODE3` | varchar |  | Malzeme özel kodu 3 * |
| `ITMSPECODE4` | varchar |  | Malzeme özel kodu 4 * |
| `ITMSPECODE5` | varchar |  | Malzeme özel kodu 5 * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WIDTHREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `LENGTHREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `HEIGHTREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `AREAREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `VOLUMEREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `WEIGHTREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

**İndeksler:** `CODE`; `DEFINITION`; `ACTIVE` + `CODE`; `ACTIVE` + `DEFINITION`


## LG_XXX_VEHICLECLSHIP

Araçların cari hesap/sevkiyat adresi günleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `VEHICLEREF` | int |  | Araç referansı |
| `CLCARDREF` | int |  | Cari hesap referansı |
| `SHIPINFOREF` | int |  | Teslimat Bilgisi referansı |
| `DAYNR` | smallint |  | Gün numarası * |
| `SHIPBEGTIME` | int |  | Sevkiyat başlangıç saati |
| `SHIPENDTIME` | int |  | Sevkiyat bitiş saati |
| `CANGO` | smallint |  | Sevkiyat yapılabilir * |
| `LINENR` | smallint |  | Satır numarası |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) | * |


## LG_XXX_VEHICLEWHOUSE

Araçların ambar sevkiyat günleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `VEHICLEREF` | int |  | Araç referansı |
| `WHOUSENR` | smallint |  | Ambar numarası |
| `DAYNR` | smallint |  | Gün numarası * |
| `SHIPBEGTIME` | int |  | Sevkiyat başlangıç saati |
| `SHIPENDTIME` | int |  | Sevkiyat bitiş saati |
| `LINENR` | smallint |  | Satır numarası |


## L_DRIVERS

Şoförler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TCNO` | varchar |  | T.C. kimlik numarası |
| `NAME` | varchar |  | Ad/açıklama |
| `SURNAME` | varchar |  | Soyadı |
| `PLATENUM` | varchar |  | Plaka |
| `CHASSISNUM` | varchar |  | Dorse/şasi numarası |

**İndeksler:** `NAME`


## L_SHPAGENT

Taşıyıcı (sevkiyat) firmaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Sevkiyat firması kodu |
| `TITLE` | varchar |  | Sevkiyat firması unvanı |
| `EMAIL` | varchar |  | E-mail adresi |
| `WEBADDR` | varchar |  | İnternet adresi |
| `TRACKINGFORM` | varchar |  | İzleme formu |
| `ADDR1` | varchar | 51 | Adres satırı 1 |
| `ADDR2` | varchar | 51 | Adres satırı 2 |
| `CITY` | varchar | 41 | Şehir |
| `CITYCODE` | varchar | 13 | Şehir kodu |
| `COUNTRY` | varchar | 41 | Ülke |
| `COUNTRYCODE` | varchar | 13 | Ülke kodu |
| `TOWN` | varchar | 51 | İlçe |
| `TOWNCODE` | varchar | 13 | İlçe kodu |
| `DISTRICT` | varchar | 51 | Semt |
| `DISTRICTCODE` | varchar | 13 | Semt kodu |
| `POSTCODE` | varchar | 21 | Posta kodu |
| `TELNRS1` | varchar | 16 | Telefon numarası 1 |
| `TELNRS2` | varchar | 16 | Telefon numarası 2 |
| `FAXNR` | varchar | 16 | Faks numarası |
| `INCHARGE` | varchar | 21 | İlgili kişi |
| `CLANGUAGE` | smallint |  | Dil |
| `TAXNR` | varchar | 21 | Vergi numarası |
| `TCNO` | varchar | 21 | T.C. kimlik numarası |
| `DEFINITION_` | varchar | 201 | Açıklama |
| `NAME` | varchar | 31 | Adı |
| `SURNAME` | varchar | 31 | Soyadı |

**İndeksler:** `CODE`


## L_SHPTYPES

Teslimat şekilleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SCODE` | varchar |  | Sevkiyat türü kodu |
| `SDEF` | varchar |  | Sevkiyat türü açıklaması |
| `SDEF2` | varchar | 51 | Sevkiyat türü açıklaması 2 |
| `EDICODE` | varchar | 13 | EDI kodu |

**İndeksler:** `SCODE`


## L_PCKCODES

Paket/kap kodları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PCODE` | varchar |  | Kap cinsi kodu |
| `PDEF` | varchar |  | Açıklama |
| `PDEF2` | varchar |  | Açıklama 2 |
| `EDICODE` | varchar |  | EDI kodu |

**İndeksler:** `PCODE`


## LG_XXX_XX_UETDSVOYAGE

U-ETDS sefer bildirimleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PLATENR1` | varchar |  | Plaka 1 |
| `DRIVERTCNO1` | varchar |  | Şoför T.C. kimlik no 1 |
| `PLATENR2` | varchar |  | Plaka 2 |
| `DRIVERTCNO2` | varchar |  | Şoför T.C. kimlik no 2 |
| `VOYAGEBEGDATE` | datetime |  | Sefer başlangıç tarihi |
| `VOYAGEBEGTIME` | int |  | Sefer başlangıç saati |
| `VOYAGEENDDATE` | datetime |  | Sefer bitiş tarihi |
| `VOYAGEENDTIME` | int |  | Sefer bitiş saati |
| `FIRMVOYAGENO` | varchar |  | Firma sefer numarası |
| `VOYAGEID` | varchar |  | Sefer kimliği |
| `GENEXP` | varchar |  | Genel açıklama |

Sistem alanları: `RECSTATUS`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`


## LG_XXX_XX_UETDSCARGOINFO

U-ETDS yük bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `VOYAGEREF` | int |  | Sefer referansı |
| `TRANSPORTTYPE` | smallint |  | Taşıma türü * |
| `LOADCNTRYCODE` | varchar |  | Yükleme ülke kodu |
| `LOADCNTRYDEF` | varchar |  | Yükleme ülkesi |
| `LOADCITYCODE` | varchar |  | Yükleme il kodu |
| `LOADCITYDEF` | varchar |  | Yükleme ili |
| `LOADDSTRCTCODE` | varchar |  | Yükleme ilçe kodu |
| `LOADDSTRCTDEF` | varchar |  | Yükleme ilçesi |
| `UNLOADCNTRYCODE` | varchar |  | Boşaltma ülke kodu |
| `UNLOADCNTRYDEF` | varchar |  | Boşaltma ülkesi |
| `UNLOADCITYCODE` | varchar |  | Boşaltma il kodu |
| `UNLOADCITYDEF` | varchar |  | Boşaltma ili |
| `UNLOADDSTRCTCODE` | varchar |  | Boşaltma ilçe kodu |
| `UNLOADDSTRCTDEF` | varchar |  | Boşaltma ilçesi |
| `LOADDATE` | datetime |  | Yükleme tarihi |
| `LOADTIME` | int |  | Yükleme saati |
| `UNLOADDATE` | datetime |  | Boşaltma tarihi |
| `UNLOADTIME` | int |  | Boşaltma saati |
| `LOADTYPE` | varchar |  | Yük türü |
| `LOADTYPEDEF` | varchar |  | Yük türü açıklaması |
| `LOADAMOUNT` | float |  | Yük miktarı |
| `LOADUNIT` | varchar |  | Yük birimi |
| `TRANSPORTMODE` | smallint |  | Taşıma şekli * |
| `UNCODE` | varchar |  | UN (tehlikeli madde) kodu |
| `UNDEF` | varchar |  | UN kodu açıklaması |
| `SENDERTITLE` | varchar |  | Gönderici unvanı |
| `SENDERTAXNO` | varchar |  | Gönderici vergi numarası |
| `BUYERTITLE` | varchar |  | Alıcı unvanı |
| `BUYERTAXNO` | varchar |  | Alıcı vergi numarası |
| `FIRMCARGONO` | varchar |  | Firma yük numarası * |
| `LINEEXP` | varchar |  | Satır Açıklaması |
| `CARGOID` | varchar |  | Yük kimliği * |
| `LINENR` | smallint |  | Satır numarası |

Sistem alanları: `RECSTATUS`
