# CRM Modülü

[← Ana sayfa](../README.md) · 19 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_CSTVND`](#lg_cstvnd) | Müşteri/tedarikçi (CRM) kartları | 48 |
| [`LG_CONTACTS`](#lg_contacts) | İlgili kişiler | 47 |
| [`LG_CONTSPECDAYS`](#lg_contspecdays) | İlgili kişilerin özel günleri | 8 |
| [`LG_CNTSLSMASG`](#lg_cntslsmasg) | İlgili kişi ve satış elemanı bağlantıları | 7 |
| [`LG_CVARPASG`](#lg_cvarpasg) | CRM kartı ve cari hesap bağlantıları | 8 |
| [`LG_CVINDASG`](#lg_cvindasg) | CRM kartı ve sektör bağlantıları | 11 |
| [`LG_INDUSTRY`](#lg_industry) | Sektörler | 19 |
| [`LG_SLSOPPOR`](#lg_slsoppor) | Satış fırsatları | 35 |
| [`LG_SLSOHISTORY`](#lg_slsohistory) | Satış fırsatı geçmişi | 17 |
| [`LG_SLSACTIV`](#lg_slsactiv) | Satış faaliyetleri | 34 |
| [`LG_ACTPEPL`](#lg_actpepl) | Faaliyete katılan kişiler | 19 |
| [`LG_SLSFILES`](#lg_slsfiles) | Faaliyet dosyaları | 19 |
| [`LG_SLSDOC`](#lg_slsdoc) | Satış dokümanları * | 6 |
| [`LG_SATI`](#lg_sati) | Satış faaliyetleri ağacı | 8 |
| [`LG_SATIFILTER`](#lg_satifilter) | Satış faaliyetleri ağacı filtreleri | 23 |
| [`LG_XXX_SECTORMAIN`](#lg_xxx_sectormain) | Ana sektörler * | 17 |
| [`LG_XXX_SECTORSUB`](#lg_xxx_sectorsub) | Alt sektörler * | 4 |
| [`LG_XXX_MBSCRMRELF`](#lg_xxx_mbscrmrelf) | CRM eşleştirme kayıtları (firma bazında) | 20 |
| [`LG_XXX_XX_MBSCRMRELP`](#lg_xxx_xx_mbscrmrelp) | CRM eşleştirme kayıtları (dönem bazında) | 20 |

## LG_CSTVND

Müşteri/tedarikçi (CRM) kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACTIVE` | smallint |  | Kullanım durumu |
| `CARDTYPE` | smallint |  | Kart Türü (1: Customer; 2: Vendor) |
| `CODE` | varchar | 17 | Kod |
| `TITLE` | varchar | 51 | Ünvan |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `ADDR1` | varchar | 51 | Adres İlk Satır |
| `ADDR2` | varchar | 51 | Adres İkinci Satır |
| `CITY` | varchar | 21 | Şehir |
| `COUNTRY` | varchar | 21 | Ülke |
| `ORIGIN` | varchar | 21 | Geldiği Ülke |
| `POSTCODE` | varchar | 11 | Posta kodu |
| `TELNR1` | varchar | 16 | Telefon Numarası 1 |
| `TELNR2` | varchar | 16 | Telefon Numarası 2 |
| `FAXNR` | varchar | 16 | Faks Numarası |
| `CLANGUAGE` | smallint |  | Dil |
| `CCURRENCY` | smallint |  | Döviz |
| `WEBURL` | varchar | 41 | WEB adresi |
| `CUSTCAT` | int |  | Tür (kategori) |
| `GROUPORG` | smallint |  | Şirket Grubu |
| `PARENTORG` | int |  | Ana Firma |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `PRIMARYCONTREF` | int |  | İlgili Kişiler referansı |
| `COUNTRYCODE` | varchar | 13 | Ülke Kodu |
| `CITYCODE` | varchar | 13 | Şehir Kodu |
| `TOWNCODE` | varchar | 13 | İlçe kodu |
| `TOWN` | varchar | 51 | İlçe açıklaması |
| `DISTRICTCODE` | varchar | 13 | Semt Kodu |
| `DISTRICT` | varchar | 51 | Semt Açıklaması |
| `RIVALFIRM` | varchar | 25 | Rakip Firma |
| `TELCODES1` | varchar |  | Telefon alan kodu 1 * |
| `TELCODES2` | varchar |  | Telefon alan kodu 2 * |
| `FAXCODE` | varchar |  | Faks alan kodu * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`

**İndeksler:** `CARDTYPE` + `CODE`; `CARDTYPE` + `TITLE`; `ACTIVE` + `CARDTYPE` + `CODE`; `ACTIVE` + `CARDTYPE` + `TITLE`


## LG_CONTACTS

İlgili kişiler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NAME` | varchar | 21 | Adı |
| `MIDINIT` | varchar | 11 | İkinci ad * |
| `FAMNAME` | varchar | 21 | Soyadı |
| `TITLE` | varchar | 21 | Ünvan |
| `CSTVNDREF` | int |  | Müşteri / Tedarikçi referansı |
| `JOBTITLE` | varchar | 51 | İş Tanımı (Ünvanı) |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `WORKPHONE` | varchar | 16 | İş telefonu |
| `HOMEPHONE` | varchar | 16 | Ev Tel. |
| `MOBPHONE` | varchar | 16 | Mobil Telefon |
| `ASSTPHONE` | varchar | 16 | Asistan telefonu * |
| `OFFICEFAX` | varchar | 16 | Ofis faks num. |
| `EMAILADDR` | varchar | 51 | E-Posta Adresi |
| `ADDR1` | varchar | 51 | Adres İlk Satır |
| `ADDR2` | varchar | 51 | Adres İkinci Satır |
| `CITY` | varchar | 21 | Şehir |
| `COUNTRY` | varchar | 21 | Ülke |
| `POSTCODE` | varchar | 11 | Posta kodu |
| `CONTCAT` | int |  | Kategori |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir (1- Evet, 0- Hayır) |
| `COUNTRYCODE` | varchar | 13 | Ülke Kodu |
| `CITYCODE` | varchar | 13 | Şehir Kodu |
| `TOWNCODE` | varchar | 13 | İlçe kodu |
| `TOWN` | varchar | 51 | İlçe açıklaması |
| `DISTRICTCODE` | varchar | 13 | Semt Kodu |
| `DISTRICT` | varchar | 51 | Semt Açıklaması |
| `WORKPHCOD` | varchar |  | İş telefonu alan kodu * |
| `HOMEPHCOD` | varchar |  | Ev telefonu alan kodu * |
| `MOBPHCOD` | varchar |  | Cep telefonu alan kodu * |
| `ASSTPHCOD` | varchar |  | Asistan telefonu alan kodu * |
| `OFFFAXCOD` | varchar |  | İş faksı alan kodu * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |

**İndeksler:** `CSTVNDREF` + `NAME` + `FAMNAME`; `CSTVNDREF` + `FAMNAME` + `NAME`


## LG_CONTSPECDAYS

İlgili kişilerin özel günleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CONTREF` | int |  | Müşteri / Tedarikçi Bağlantıları |
| `SPECDATE` | datetime |  | Özel gün tarihi |
| `SPEDAYCAT` | int |  | Özel gün kategorisi |
| `PERSNOTE` | varchar | 201 | Özel not |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CONTREF` + `SPECDATE`; `SPECDATE` + `SPEDAYCAT` + `CONTREF`


## LG_CNTSLSMASG

İlgili kişi ve satış elemanı bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SLSMREF` | int |  | Satış Temsilcisi Referansı |
| `CONTREF` | int |  | İlgili Kişi referansı |
| `ENTRYID` | varchar | 51 | Microsoft Outlook hesabı referansı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SLSMREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `CONTREF` | [`LG_CONTACTS`](#lg_contacts) |  |

**İndeksler:** `SLSMREF` + `CONTREF`


## LG_CVARPASG

CRM kartı ve cari hesap bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CSTVNDREF` | int |  | Müşteri / Tedarikçi referansı |
| `ARPREF` | int |  | Cari Hesap referansı |
| `FIRMNO` | smallint |  | Firma Numarası |
| `DEFAULTFLG` | smallint |  | Cari Hesap Öndeğer |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |
| `ARPREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

**İndeksler:** `CSTVNDREF` + `FIRMNO` + `ARPREF`


## LG_CVINDASG

CRM kartı ve sektör bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CSTVNDREF` | int |  | Müşteri / Tedarikçi referansı |
| `INDREF` | int |  | Sektör referansı |
| `PRIMARYFLG` | smallint |  | Ana Sektör İşareti |
| `ANNVOLUME` | float |  | Yıllık Hacim |
| `VOLCURR` | smallint |  | Hacim dövizi * |
| `ANNVOLUMERC` | float |  | Yıllık Hacim (Raporlama Dövizi) |
| `EMPLOYEECNT` | float |  | Çalışan sayısı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INDREF` | [`LG_INDUSTRY`](#lg_industry) |  |
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |

**İndeksler:** `CSTVNDREF` + `INDREF`


## LG_INDUSTRY

Sektörler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 17 | Sektör kodu |
| `DESCRIPTION` | varchar | 51 | Sektör açıklaması |
| `INDCAT` | int |  | Sektör kategorisi |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`

**İndeksler:** `CODE`; `DESCRIPTION`


## LG_SLSOPPOR

Satış fırsatları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OPPNO` | varchar | 17 | Numara |
| `DESCRIPTION` | varchar | 121 | Açıklama |
| `DATE_` | datetime |  | Tarih |
| `EXPECDATE` | datetime |  | Tahmini Gerçekleşme Tarihi |
| `CLOSEDATE` | datetime |  | Tahmini Kapanış Tarihi |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `CSTVNDREF` | int |  | Müşteri / Tedarikçi referansı |
| `CONTACTREF` | int |  | İlgili Kişi referansı |
| `EXPECREV` | float |  | Tahmini Kazanç |
| `REVCURR` | smallint |  | Döviz Türü |
| `REVRATE` | float |  | Döviz Kuru |
| `REVCAMOUNT` | float |  | Döviz Türünden Gelir |
| `SUCCPROB` | float |  | Başarı oranı |
| `STAGE` | smallint |  | Durumu |
| `COMMENTS` | varchar | 121 | Açıklama (Başarılı / Hatalı) |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `REPORTRATE` | float |  | RD Kuru |
| `REPORTREV` | float |  | Beklenen gelir (RD) * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |
| `CONTACTREF` | [`LG_CONTACTS`](#lg_contacts) |  |

**İndeksler:** `DATE_` + `OPPNO`; `SALESMANREF` + `DATE_` + `OPPNO`; `OPPNO`; `DESCRIPTION`


## LG_SLSOHISTORY

Satış fırsatı geçmişi

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SLSOPPREF` | int |  | Satış fırsatları referansı |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `RECDATE` | datetime |  | Kayıt tarihi |
| `RECTIME` | int |  | Kayıt zamanı |
| `STATUS` | smallint |  | Durumu |
| `EXPLANATION` | varchar | 51 | Açıklama |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `SLSOPPREF` + `RECDATE` + `RECTIME`; `EXPLANATION`


## LG_SLSACTIV

Satış faaliyetleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `ACTTYPE` | smallint |  | Aktivite Türü |
| `OPPORREF` | int |  | Satış fırsatları referansı |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `CSTVNDREF` | int |  | Müşteri / Tedarikçi referansı |
| `ACTORDER` | int |  | Aktivite Emri |
| `DESCRIPTION` | varchar | 121 | Açıklama |
| `PRIORITY` | smallint |  | Öncelik |
| `APPROVAL` | smallint |  | Durumu |
| `DUEDATE` | datetime |  | Son Tarih |
| `DUETIME` | int |  | Son Tarih |
| `SENDVIA` | smallint |  | Tanzim Türü |
| `SENDREF` | int |  | Alıcı referansı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `LASTREVISION` | smallint |  | Son Revizyon |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `DESCRIPTION2` | varchar |  | Açıklama 2 * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `OPPORREF` | [`LG_SLSOPPOR`](#lg_slsoppor) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `CSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |
| `SENDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |

**İndeksler:** `OPPORREF` + `ACTTYPE`; `OPPORREF` + `DESCRIPTION`; `OPPORREF` + `DATE_` + `TIME_`


## LG_ACTPEPL

Faaliyete katılan kişiler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NAME` | varchar | 21 | Adı |
| `MIDINIT` | varchar | 11 | İkinci ad * |
| `FAMNAME` | varchar | 21 | Soyadı |
| `ACTREF` | int |  | Aktivite Referansı |
| `EMAILADDR` | varchar | 51 | E-Posta Adresi |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACTREF` | [`LG_SLSACTIV`](#lg_slsactiv) |  |

**İndeksler:** `ACTREF` + `NAME` + `FAMNAME`; `ACTREF` + `FAMNAME` + `NAME`


## LG_SLSFILES

Faaliyet dosyaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PATH` | varchar | 101 | Dosya yolu |
| `FILENAME_` | varchar | 101 | Dosya Adı |
| `FILETYPE` | int |  | Dosya Türü |
| `INDISK` | smallint |  | Diske kaydedilecek |
| `ACTREF` | int |  | Aktivite Referansı |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACTREF` | [`LG_SLSACTIV`](#lg_slsactiv) |  |

**İndeksler:** `ACTREF` + `FILENAME_`


## LG_SLSDOC

Satış dokümanları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt referansı |
| `INFOTYP` | smallint |  | Bilgi türü * |
| `INFOREF` | int |  | Bilgi kaydı referansı * |
| `DOCTYP` | int |  | Doküman türü * |
| `DOCNR` | int |  | Doküman numarası * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `LREF`; `INFOTYP` + `INFOREF` + `DOCTYP` + `DOCNR`


## LG_SATI

Satış faaliyetleri ağacı

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERID` | int |  | Kullanıcı numarası |
| `CUSTOM` | smallint |  | Genel / Kişisel |
| `ITEMTYP` | smallint |  | Malzeme Türü |
| `ITEMEXP` | varchar | 25 | Malzeme Açıklaması |
| `PARENTREF` | int |  | Satış etkinlikleri ağacı malzeme referansı |
| `HASCHILD` | smallint |  | Alt Malzeme |
| `FILTERREF` | int |  | Satış etkinlikleri ağacı malzeme filtreleri referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `USERID` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `PARENTREF` | [`LG_SATI`](#lg_sati) |  |
| `FILTERREF` | [`LG_SATIFILTER`](#lg_satifilter) |  |

**İndeksler:** `USERID` + `ITEMTYP`; `USERID` + `ITEMEXP`


## LG_SATIFILTER

Satış faaliyetleri ağacı filtreleri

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


## LG_XXX_SECTORMAIN

Ana sektörler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `EXPLANATION` | varchar |  | Açıklama |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `CODE`; `EXPLANATION`


## LG_XXX_SECTORSUB

Alt sektörler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MAINSECTORREF` | int |  | Ana sektör referansı * |
| `CODE` | varchar |  | Kod |
| `EXPLANATION` | varchar |  | Açıklama |

**İndeksler:** `CODE`; `EXPLANATION`


## LG_XXX_MBSCRMRELF

CRM eşleştirme kayıtları (firma bazında)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `RECTYPE` | smallint |  | Kayıt türü |
| `LOGOREF` | int |  | Kayıt referansı (LOGO) |
| `LOGOCREATEDDATE` | datetime |  | Oluşturulma Tarihi (LOGO) |
| `LOGOCREATEDHOUR` | smallint |  | Oluşturulma Saati (LOGO) |
| `LOGOCREATEDMIN` | smallint |  | Oluşturulma Dakikası (LOGO) |
| `LOGOCREATEDSEC` | smallint |  | Oluşturulma Saniyesi (LOGO) |
| `LOGOMODIFIEDDATE` | datetime |  | Değiştirilme Tarihi (LOGO) |
| `LOGOMODIFIEDHOUR` | smallint |  | Değiştirilme Saati (LOGO) |
| `LOGOMODIFIEDMIN` | smallint |  | Değiştirilme Dakikası (LOGO) |
| `LOGOMODIFIEDSEC` | smallint |  | Değiştirilme Saniyesi (LOGO) |
| `CRMGUID` | varchar | 41 | Kayıt referansı (CRM) |
| `CRMCREATEDDATE` | datetime |  | Oluşturulma Tarihi (CRM) |
| `CRMCREATEDHOUR` | smallint |  | Oluşturulma Saati (CRM) |
| `CRMCREATEDMIN` | smallint |  | Oluşturulma Dakikası (CRM) |
| `CRMCREATEDSEC` | smallint |  | Oluşturulma Saniyesi (CRM) |
| `CRMMODIFIEDDATE` | datetime |  | Değiştirilme Tarihi (CRM) |
| `CRMMODIFIEDHOUR` | smallint |  | Değiştirilme Saati (CRM) |
| `CRMMODIFIEDMIN` | smallint |  | Değiştirilme Dakikası (CRM) |
| `CRMMODIFIEDSEC` | smallint |  | Değiştirilme Saniyesi (CRM) |

**İndeksler:** `LOGOREF` + `RECTYPE`; `CRMGUID` + `RECTYPE`; `RECTYPE`


## LG_XXX_XX_MBSCRMRELP

CRM eşleştirme kayıtları (dönem bazında)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `RECTYPE` | smallint |  | Kayıt türü |
| `LOGOREF` | int |  | Kayıt referansı (LOGO) |
| `LOGOCREATEDDATE` | datetime |  | Oluşturulma Tarihi (LOGO) |
| `LOGOCREATEDHOUR` | smallint |  | Oluşturulma Saati (LOGO) |
| `LOGOCREATEDMIN` | smallint |  | Oluşturulma Dakikası (LOGO) |
| `LOGOCREATEDSEC` | smallint |  | Oluşturulma Saniyesi (LOGO) |
| `LOGOMODIFIEDDATE` | datetime |  | Değiştirilme Tarihi (LOGO) |
| `LOGOMODIFIEDHOUR` | smallint |  | Değiştirilme Saati (LOGO) |
| `LOGOMODIFIEDMIN` | smallint |  | Değiştirilme Dakikası (LOGO) |
| `LOGOMODIFIEDSEC` | smallint |  | Değiştirilme Saniyesi (LOGO) |
| `CRMGUID` | varchar | 41 | Kayıt referansı (CRM) |
| `CRMCREATEDDATE` | datetime |  | Oluşturulma Tarihi (CRM) |
| `CRMCREATEDHOUR` | smallint |  | Oluşturulma Saati (CRM) |
| `CRMCREATEDMIN` | smallint |  | Oluşturulma Dakikası (CRM) |
| `CRMCREATEDSEC` | smallint |  | Oluşturulma Saniyesi (CRM) |
| `CRMMODIFIEDDATE` | datetime |  | Değiştirilme Tarihi (CRM) |
| `CRMMODIFIEDHOUR` | smallint |  | Değiştirilme Saati (CRM) |
| `CRMMODIFIEDMIN` | smallint |  | Değiştirilme Dakikası (CRM) |
| `CRMMODIFIEDSEC` | smallint |  | Değiştirilme Saniyesi (CRM) |

**İndeksler:** `LOGOREF` + `RECTYPE`; `CRMGUID` + `RECTYPE`; `RECTYPE`
