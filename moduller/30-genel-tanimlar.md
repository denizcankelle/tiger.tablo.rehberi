# Genel Tanımlar Modülü

[← Ana sayfa](../README.md) · 22 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_SPECODES`](#lg_xxx_specodes) | Özel kodlar ve yetki kodları | 13 |
| [`LG_XXX_LNGEXCSETS`](#lg_xxx_lngexcsets) | Kayıtların diğer dillerdeki açıklamaları | 7 |
| [`L_COUNTRY`](#l_country) | Ülkeler | 6 |
| [`L_CITY`](#l_city) | Şehirler | 4 |
| [`L_TOWN`](#l_town) | İlçeler | 10 |
| [`L_DISTRICT`](#l_district) | Semtler/mahalleler | 10 |
| [`L_POSTCODE`](#l_postcode) | Posta kodları | 4 |
| [`L_CTYCODES`](#l_ctycodes) | Şehir kodları * | 3 |
| [`L_CURRENCYLIST`](#l_currencylist) | Döviz türleri | 17 |
| [`L_CURRENCYPARS`](#l_currencypars) | Döviz parametreleri | 27 |
| [`L_DAILYEXCHANGES`](#l_dailyexchanges) | Günlük döviz kurları | 10 |
| [`LG_EXCHANGE`](#lg_exchange) | Firma döviz kurları * | 11 |
| [`L_PAYTYPES`](#l_paytypes) | Ödeme türleri | 4 |
| [`L_PRICEINDEX`](#l_priceindex) | Fiyat endeksi değerleri | 4 |
| [`L_PRICEINDEXTYP`](#l_priceindextyp) | Fiyat endeksi türleri | 3 |
| [`L_REDISCINTRATES`](#l_rediscintrates) | Reeskont faiz oranları | 4 |
| [`L_SCHOOL`](#l_school) | Okullar * | 7 |
| [`L_FACULTY`](#l_faculty) | Fakülteler * | 5 |
| [`L_LDOCNUM`](#l_ldocnum) | Belge numaralama şablonları | 177 |
| [`L_ORGDEFS`](#l_orgdefs) | Organizasyon şeması tanımları * | 7 |
| [`L_POSDEFS`](#l_posdefs) | Organizasyon şeması pozisyonları * | 11 |
| [`LG_CATEGLISTS`](#lg_categlists) | Kategori listeleri * | 7 |

## LG_XXX_SPECODES

Özel kodlar ve yetki kodları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODETYPE` | smallint |  | Kod tipi (1: Özel kod, 2: Yetki kodu, 4: Satış Hedefi Stok Kodu, 5: Satıcı Pozisyon Kodu) |
| `SPECODETYPE` | smallint |  | Özel Kod Türleri (1:Stok kartı,; 2:Stok fişi,; 3:Stok fişi satırı,; 4:Alınan hizmet kartları,; 5:Verilen hizmet kartları,; 6:Alış indirim kart; 7:Alış masraf kartları; 8:Satış indirim kartları,; 9:Satış masraf kartları,; 10:Alış promosyon kartları,; 11:Satış prom. Kartları; 14:Alınan siparişler; 15:Verilen siparişler,; 16:Alınan sip.fiş satırları,; 17:Verilen sip.fiş satırları; 18:Alım irsaliyeleri,; 19:Satış irsaliyeleri; 20:Alım irsaliye satırları,; 21:Satış irsaliye satırları; 22:Alım faturaları,; 23:Satış faturaları) |
| `SPECODE` | varchar | 17 | Özel Kod |
| `DEFINITION_` | varchar | 41 | Açıklama |
| `COLOR` | smallint |  | Renk |
| `WINCOLOR` | int |  | Pencere rengi |
| `GLOBALID` | varchar | 51 | Global kimlik |
| `DEFINITION2` | varchar | 41 | Açıklama 2 |
| `DEFINITION3` | varchar | 41 | Açıklama 3 |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODETYPE` + `SPECODE` + `SPECODETYPE` + `LOGICALREF`


## LG_XXX_LNGEXCSETS

Kayıtların diğer dillerdeki açıklamaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOCID` | int |  | Kayıt Tipi (1: Malzeme, 2: Cari Hesap, 3: Banka, 4: Muhasebe) |
| `DOCREF` | int |  | Kayıt referansı |
| `FIELDID` | int |  | Alan tipi (1: Malzeme Açıklaması, 2: Cari hesap unvanı, 3: Banka adı, 4: Muhasebe hesabı açıklaması) |
| `LANGID` | smallint |  | Seçilen dil |
| `FIELDCONT` | varchar |  | Açıklama |
| `FIELDCONTUNI` | nvarchar | 256 | Alanın çevrilmiş içeriği (unicode) |

**İndeksler:** `DOCID` + `DOCREF` + `FIELDID` + `LANGID`


## L_COUNTRY

Ülkeler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Ülke kodu |
| `NAME` | varchar |  | Ülke adı |
| `COUNTRYNR` | int |  | Ülke numarası |
| `STATESTR` | varchar |  | Eyalet için ayrılan alan |
| `EDICODE` | varchar | 25 | EDI kodu |

**İndeksler:** `CODE` + `STATESTR`; `NAME`; `COUNTRYNR`


## L_CITY

Şehirler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `COUNTRY` | int |  | Ülke |
| `NAME` | varchar |  | Şehir adı |
| `CODE` | varchar | 13 | Kod |

**İndeksler:** `COUNTRY` + `NAME`; `NAME` + `LOGICALREF`


## L_TOWN

İlçeler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CTYREF` | int |  | Şehir referansı |
| `CNTRNR` | int |  | Ülke numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `NAME2` | varchar |  | Açıklama 2 |
| `NETFLAG` | varchar |  | Ağ işareti * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CTYREF` + `CODE`; `NAME`


## L_DISTRICT

Semtler/mahalleler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TOWNNR` | int |  | İlçe numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `NAME2` | varchar |  | Açıklama 2 |
| `NETFLAG` | varchar |  | Ağ işareti * |
| `POSTCODE` | varchar |  | Posta kodu |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `TOWNNR` + `CODE`; `NAME`


## L_POSTCODE

Posta kodları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `COUNTRY` | int |  | Ülke |
| `CITY` | int |  | Şehir |
| `POSTCODE` | varchar |  | Posta Kodu |

**İndeksler:** `LOGICALREF` + `COUNTRY` + `CITY` + `POSTCODE`; `COUNTRY` + `POSTCODE` + `LOGICALREF`; `POSTCODE` + `LOGICALREF`


## L_CTYCODES

Şehir kodları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CPHCODE` | varchar |  | Telefon kodu * |
| `CNAME` | varchar |  | Ad * |

**İndeksler:** `CPHCODE`


## L_CURRENCYLIST

Döviz türleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `CURTYPE` | smallint |  | Döviz türü numarası |
| `CURCODE` | varchar |  | Döviz kodu |
| `CURNAME` | varchar |  | Döviz adı |
| `COEF` | smallint |  | Katsayı * |
| `SUBDIGITS` | smallint |  | Alt birim ondalık basamak sayısı |
| `SUBNAME` | varchar |  | Küsurat adı |
| `DIVFLAG` | smallint |  | Bölerek çevir * |
| `EMUCURR` | smallint |  | Euro bölgesi para birimi |
| `EURORATE` | float |  | Euro kuru |
| `SUBLIMIT` | smallint |  | Küsurat sınırı * |
| `CURSYMBOL` | varchar |  | Döviz simgesi |
| `ROUNDMTD` | smallint |  | Yuvarlama yöntemi |
| `TRIEXCH` | smallint |  | Çapraz (üçlü) kur |
| `CURINUSE` | smallint |  | Döviz kullanımda |
| `GLOBALID` | varchar |  | Global kimlik |

**İndeksler:** `FIRMNR` + `CURTYPE`; `FIRMNR` + `CURCODE`; `GLOBALID`


## L_CURRENCYPARS

Döviz parametreleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `EXCTYPHEADS1` | varchar |  | Kur türü başlığı 1 |
| `EXCTYPHEADS2` | varchar |  | Kur türü başlığı 2 |
| `EXCTYPHEADS3` | varchar |  | Kur türü başlığı 3 |
| `EXCTYPHEADS4` | varchar |  | Kur türü başlığı 4 |
| `USEEXCTYPE` | smallint |  | Kullanılacak kur türü * |
| `PTOLERPERC` | smallint |  | Pozitif tolerans yüzdesi * |
| `NTOLERPERC` | smallint |  | Negatif tolerans yüzdesi * |
| `CHKTOLER` | smallint |  | Tolerans kontrolü * |
| `CHKTOLEREXC` | smallint |  | Kurda tolerans kontrolü * |
| `CHKTOLERTRN` | smallint |  | Harekette tolerans kontrolü * |
| `MONFRAC` | smallint |  | Para küsurat hanesi * |
| `USEEXCTYPEITM` | smallint |  | Malzemede kullanılacak kur türü * |
| `USEEXCTYPEPRCH` | smallint |  | Satınalmada kullanılacak kur türü * |
| `USEEXCTYPESALE` | smallint |  | Satışta kullanılacak kur türü * |
| `USEEXCTYPECL` | smallint |  | Cari hesapta kullanılacak kur türü * |
| `USEEXCTYPECS` | smallint |  | Çek/senette kullanılacak kur türü * |
| `USEEXCTYPEBN` | smallint |  | Bankada kullanılacak kur türü * |
| `USEEXCTYPECASH` | smallint |  | Kasada kullanılacak kur türü * |
| `USEEXCTYPEIMPORT` | smallint |  | İthalatta kullanılacak kur türü * |
| `USEEXCTYPEEXPORT` | smallint |  | İhracatta kullanılacak kur türü * |
| `CHSEXCCOL3` | smallint |  | Seçilen kur sütunu 3 * |
| `CHSEXCCOL4` | smallint |  | Seçilen kur sütunu 4 * |
| `CHSEXCCOL1` | smallint |  | Seçilen kur sütunu 1 * |
| `CHSEXCCOL2` | smallint |  | Seçilen kur sütunu 2 * |
| `CHKCURRTRNS` | smallint |  | Döviz hareketi kontrolü * |

**İndeksler:** `FIRMNR`


## L_DAILYEXCHANGES

Günlük döviz kurları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Fiziksel adres |
| `DATE_` | datetime |  | Tarih |
| `CRTYPE` | smallint |  | Döviz türü |
| `RATES1` | float |  | Oran1 |
| `RATES2` | float |  | Oran2 |
| `RATES3` | float |  | Oran3 |
| `RATES4` | float |  | Oran4 |
| `GLOBALID` | varchar | 51 | Global kimlik |
| `APPROVEDATE` | int |  | Onay tarihi |
| `APPROVE` | smallint |  | Onay durumu |

**İndeksler:** `LREF`; `CRTYPE` + `DATE_`


## LG_EXCHANGE

Firma döviz kurları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt referansı |
| `DATE_` | datetime |  | Tarih |
| `CRTYPE` | smallint |  | Tür |
| `RATES1` | float |  | Kur 1 |
| `RATES2` | float |  | Kur 2 |
| `RATES3` | float |  | Kur 3 |
| `RATES4` | float |  | Kur 4 |
| `EDATE` | datetime |  | Bitiş tarihi * |
| `GLOBALID` | varchar |  | Global kimlik |
| `APPROVE` | smallint |  | Kilit/onay bilgisi |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi |

**İndeksler:** `LREF`; `CRTYPE` + `DATE_`; `DATE_` + `CRTYPE`; `CRTYPE` + `EDATE` + `LREF`; `EDATE` + `CRTYPE` + `LREF`; `GLOBALID`; `LREF`; `CRTYPE` + `DATE_`; `DATE_` + `CRTYPE`; `CRTYPE` + `EDATE` + `LREF`; `EDATE` + `CRTYPE` + `LREF`; `GLOBALID`; `LREF`; `CRTYPE` + `DATE_`; `DATE_` + `CRTYPE`; `CRTYPE` + `EDATE` + `LREF`; `EDATE` + `CRTYPE` + `LREF`; `GLOBALID`; `LREF`; `CRTYPE` + `DATE_`; `DATE_` + `CRTYPE`; `CRTYPE` + `EDATE` + `LREF`; `EDATE` + `CRTYPE` + `LREF`; `GLOBALID`; `LREF`; `CRTYPE` + `DATE_`; `DATE_` + `CRTYPE`; `CRTYPE` + `EDATE` + `LREF`; `EDATE` + `CRTYPE` + `LREF`; `GLOBALID`


## L_PAYTYPES

Ödeme türleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `NAME2` | varchar |  | Açıklama 2 |

**İndeksler:** `CODE`


## L_PRICEINDEX

Fiyat endeksi değerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `IDXTYPREF` | int |  | Endeks türü referansı * |
| `IDXDATE` | datetime |  | Endeks tarihi |
| `PRICEIDX` | float |  | Fiyat endeksi |

**İndeksler:** `IDXTYPREF` + `IDXDATE`


## L_PRICEINDEXTYP

Fiyat endeksi türleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TYPID` | smallint |  | Fiyat endeksi türü numarası |
| `TYPNAME` | varchar |  | Tür adı |

**İndeksler:** `TYPID` + `TYPNAME`


## L_REDISCINTRATES

Reeskont faiz oranları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CRTYPE` | smallint |  | Tür |
| `RATEDATE` | datetime |  | Oran tarihi |
| `RATE` | float |  | Oran |

**İndeksler:** `CRTYPE` + `RATEDATE`


## L_SCHOOL

Okullar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TYP` | smallint |  | Tür |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `ADDR1` | varchar |  | Adres İlk Satır |
| `ADDR2` | varchar |  | Adres İkinci Satır |
| `CNTRNR` | int |  | Ülke numarası |

**İndeksler:** `TYP` + `CODE`


## L_FACULTY

Fakülteler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TYP` | smallint |  | Tür |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `CNTRNR` | int |  | Ülke numarası |

**İndeksler:** `TYP` + `CODE`


## L_LDOCNUM

Belge numaralama şablonları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOCIDEN` | int |  | Doküman no |
| `APPMODULE` | int |  | Modül no |
| `FIRMID` | int |  | Firma no |
| `DIVISID` | int |  | Bölüm no |
| `WHID` | int |  | Ambar no |
| `FACTID` | int |  | Fabrika no |
| `GROUPID` | int |  | Şablonu kullanabilecek gruplar |
| `ROLEID` | int |  | Şablonu kullanabilecek roller |
| `USERID` | int |  | Şablonu kullanabilecek kullanıcılar |
| `FIRSTNUM` | varchar |  | Başlangıç numarası |
| `LASTNUM` | varchar |  | Bitiş numarası |
| `EFFSDATE` | datetime |  | Atama başlangıç tarihi |
| `EFFEDATE` | datetime |  | Atama bitiş tarihi |
| `NUMFORM` | smallint |  | Numara formatı sayı/metin |
| `LASTASGND` | varchar |  | Son verilen belge numarası |
| `SEGMENTS1_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS1_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS1_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS1_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS1_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS1_SEGFORM` | smallint |  | Sıralama |
| `SEGMENTS1_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS1_TXTLANG` | smallint |  | Dili |
| `SEGMENTS1_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS1_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS2_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS2_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS2_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS2_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS2_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS2_SEGFORM` | smallint |  | Sıralama |
| `SEGMENTS2_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS2_TXTLANG` | smallint |  | Dili |
| `SEGMENTS2_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS2_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS3_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS3_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS3_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS3_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS3_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS3_SEGFORM` | smallint |  | Format |
| `SEGMENTS3_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS3_TXTLANG` | smallint |  | Dili |
| `SEGMENTS3_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS3_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS4_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS4_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS4_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS4_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS4_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS4_SEGFORM` | smallint |  | Format |
| `SEGMENTS4_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS4_TXTLANG` | smallint |  | Dili |
| `SEGMENTS4_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS4_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS5_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS5_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS5_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS5_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS5_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS5_SEGFORM` | smallint |  | Format |
| `SEGMENTS5_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS5_TXTLANG` | smallint |  | Dili |
| `SEGMENTS5_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS5_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS6_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS6_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS6_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS6_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS6_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS6_SEGFORM` | smallint |  | Format |
| `SEGMENTS6_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS6_TXTLANG` | smallint |  | Dili |
| `SEGMENTS6_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS6_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS7_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS7_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS7_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS7_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS7_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS7_SEGFORM` | smallint |  | Format |
| `SEGMENTS7_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS7_TXTLANG` | smallint |  | Dili |
| `SEGMENTS7_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS7_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS8_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS8_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS8_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS8_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS8_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS8_SEGFORM` | smallint |  | Format |
| `SEGMENTS8_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS8_TXTLANG` | smallint |  | Dili |
| `SEGMENTS8_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS8_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS9_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS9_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS9_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS9_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS9_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS9_SEGFORM` | smallint |  | Format |
| `SEGMENTS9_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS9_TXTLANG` | smallint |  | Dili |
| `SEGMENTS9_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS9_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS10_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS10_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS10_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS10_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS10_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS10_SEGFORM` | smallint |  | Format |
| `SEGMENTS10_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS10_TXTLANG` | smallint |  | Dili |
| `SEGMENTS10_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS10_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS11_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS11_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS11_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS11_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS11_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS11_SEGFORM` | smallint |  | Format |
| `SEGMENTS11_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS11_TXTLANG` | smallint |  | Dili |
| `SEGMENTS11_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS11_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS12_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS12_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS12_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS12_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS12_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS12_SEGFORM` | smallint |  | Format |
| `SEGMENTS12_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS12_TXTLANG` | smallint |  | Dili |
| `SEGMENTS12_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS12_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS13_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS13_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS13_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS13_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS13_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS13_SEGFORM` | smallint |  | Format |
| `SEGMENTS13_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS13_TXTLANG` | smallint |  | Dili |
| `SEGMENTS13_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS13_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS14_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS14_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS14_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS14_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS14_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS14_SEGFORM` | smallint |  | Format |
| `SEGMENTS14_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS14_TXTLANG` | smallint |  | Dili |
| `SEGMENTS14_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS14_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS15_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS15_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS15_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS15_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS15_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS15_SEGFORM` | smallint |  | Format |
| `SEGMENTS15_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS15_TXTLANG` | smallint |  | Dili |
| `SEGMENTS15_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS15_RESVD2` | int |  | Rezerve alan 2 |
| `SEGMENTS16_SEGSTART` | varchar |  | Aralık başlangıcı |
| `SEGMENTS16_SEGEND` | varchar |  | Aralık bitişi |
| `SEGMENTS16_SEGLEN` | smallint |  | Karakter sayısı |
| `SEGMENTS16_SEGATTRB` | smallint |  | Özellik |
| `SEGMENTS16_FILLCH` | smallint |  | Boşluk karakteri |
| `SEGMENTS16_SEGFORM` | smallint |  | Format |
| `SEGMENTS16_INCREM` | smallint |  | Artırımlı |
| `SEGMENTS16_TXTLANG` | smallint |  | Dili |
| `SEGMENTS16_RESVD1` | int |  | Rezerve alan 1 |
| `SEGMENTS16_RESVD2` | int |  | Rezerve alan 2 |
| `SPECODE` | varchar | 11 | Özel kod |


## L_ORGDEFS

Organizasyon şeması tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CHARTID` | int |  | Organizasyon şeması kimliği * |
| `REVDATE` | datetime |  | Geçerlilik/revizyon tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `CODE` | varchar |  | Kod |
| `EXP` | varchar |  | Açıklama |
| `GROUPING` | smallint |  | Gruplama * |

**İndeksler:** `CODE` + `REVDATE`; `CHARTID` + `REVDATE`


## L_POSDEFS

Organizasyon şeması pozisyonları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CHARTREF` | int |  | Organizasyon şeması referansı * |
| `WORKID` | int |  | Pozisyon kimliği * |
| `UPID` | int |  | Üst pozisyon kimliği * |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `DEPTNR` | smallint |  | Bölüm numarası |
| `CODE` | varchar |  | Kod |
| `EXP` | varchar |  | Açıklama |
| `UNITNR` | smallint |  | Birim Numarası |
| `ASSISTANT` | smallint |  | Yardımcı pozisyon * |
| `EXPCENTER` | varchar |  | Masraf merkezi |

**İndeksler:** `CHARTREF` + `WORKID`; `CHARTREF` + `UPID` + `CODE`


## LG_CATEGLISTS

Kategori listeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CATEGID` | int |  | Kategori kimliği * |
| `LINENO_` | smallint |  | Satır numarası |
| `TAG` | int |  | Etiket * |
| `CATDESC` | varchar |  | Kategori açıklaması * |
| `CUSTOM` | smallint |  | Genel/kişisel |
| `RECORDID` | int |  | Kayıt kimliği * |

**İndeksler:** `CATEGID` + `LINENO_`
