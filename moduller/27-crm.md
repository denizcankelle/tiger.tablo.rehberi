# CRM Modülü

[← Ana sayfa](../README.md) · 22 tablo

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
| [`LG_XXX_SECTORMAIN`](#lg_xxx_sectormain) | Ana sektörler | 17 |
| [`LG_XXX_SECTORSUB`](#lg_xxx_sectorsub) | Alt sektörler | 4 |
| [`LG_XXX_MBSCRMRELF`](#lg_xxx_mbscrmrelf) | CRM eşleştirme kayıtları (firma bazında) | 20 |
| [`LG_XXX_XX_MBSCRMRELP`](#lg_xxx_xx_mbscrmrelp) | CRM eşleştirme kayıtları (dönem bazında) | 20 |
| [`LG_OFFER`](#lg_offer) | Teklifler † | 19 |
| [`LG_OFFALTER`](#lg_offalter) | Teklif alternatifleri (tutar ve koşullarıyla) † | 79 |
| [`LG_OFFTRNS`](#lg_offtrns) | Teklif satırları † | 106 |

## LG_CSTVND

Müşteri/tedarikçi (CRM) kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACTIVE` | smallint |  | Kullanım durumu |
| `CARDTYPE` | smallint |  | Kart Türü (1: Müşteri; 2: Tedarikçi) |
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
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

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
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir (1: Evet, 0: Hayır) |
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
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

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
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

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
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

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

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |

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
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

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

Ana sektörler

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
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `CODE`; `EXPLANATION`


## LG_XXX_SECTORSUB

Alt sektörler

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

## LG_OFFER

Teklifler †

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TYP` | smallint |  | Teklif türü (1: Satış, 2: Satınalma) |
| `TRCODE` | smallint |  | Teklif türü (1: Satış, 2: Satınalma) |
| `VALIDITY` | int |  | Geçerlilik |
| `REVISNR` | varchar | 11 | Revizyon numarası |
| `REVISREF` | int |  | Revizyon referansı |
| `CUSTVNDREF` | int |  | Müşteri veya tedarikçi referansı |
| `CUSTREFNO` | varchar | 11 | Müşterinin referans numarası |
| `ACTIVITYREF` | int |  | Satış aktivitesi referansı |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `SHPTYPCOD` | varchar | 13 | Teslimat Şekli |
| `SHPAGNCOD` | varchar | 13 | Taşıyıcı Kodu |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `APPROVAL` | smallint |  | Teklif durumu |
| `VALIDALTNR` | smallint |  | Geçerli alternatifin numarası |
| `OPPORREF` | int |  | Satış fırsatı referansı |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CUSTVNDREF` | [`LG_CSTVND`](#lg_cstvnd) |  |
| `ACTIVITYREF` | [`LG_SLSACTIV`](#lg_slsactiv) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `OPPORREF` | [`LG_SLSOPPOR`](#lg_slsoppor) |  |

## LG_OFFALTER

Teklif alternatifleri (tutar ve koşullarıyla) †

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TRCODE` | smallint |  | Kullanımda Değil |
| `FICHENO` | varchar | 9 | Teklif numarası |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `CLIENTREF` | int |  | Kullanımda Değil |
| `RECVREF` | int |  | Kullanımda Değil |
| `ACCOUNTREF` | int |  | Kullanımda Değil |
| `CENTERREF` | int |  | Kullanımda Değil |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `SOURCECOSTGRP` | smallint |  | Kaynak Ambar Maliyet Grubu |
| `UPDCURR` | smallint |  | İrsaliyeye ya da faturaya aktarıldığında fiyatlandırma dövizi güncellenecek |
| `ADDDISCOUNTS` | float |  | Ek İndirimler |
| `TOTALDISCOUNTS` | float |  | Toplam İndirimler |
| `TOTALDISCOUNTED` | float |  | İndirimler Satır Toplamı |
| `ADDEXPENSES` | float |  | Ek Masraflar |
| `TOTALEXPENSES` | float |  | Toplam Masraflar |
| `TOTALPROMOTIONS` | float |  | Toplam Promosyonlar |
| `TOTALVAT` | float |  | Toplam KDV |
| `GROSSTOTAL` | float |  | Toplam |
| `NETTOTAL` | float |  | Net Toplam |
| `REPORTRATE` | float |  | RD Kuru |
| `REPORTNET` | float |  | RD Tutarı |
| `GENEXP1` | varchar | 51 | Genel açıklama 1 |
| `GENEXP2` | varchar | 51 | Genel açıklama 2 |
| `GENEXP3` | varchar | 51 | Genel açıklama 3 |
| `GENEXP4` | varchar | 51 | Genel açıklama 4 |
| `EXTENREF` | int |  | Kullanımda Değil |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `STATUS` | smallint |  | Teklifin durumu |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `SHPTYPCOD` | varchar | 13 | Teslimat Şekli |
| `SHPAGNCOD` | varchar | 13 | Taşıyıcı Kodu |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `SHIPINFOREF` | int |  | Teslimat Bilgisi referansı |
| `CUSTORDNO` | varchar | 25 | Müşteri Sipariş Fişi Numarası |
| `SENDCNT` | smallint |  | Gönderilenlerin Sayısı |
| `DLVCLIENT` | smallint |  | Teslimat Adresi Müşteri Tipi |
| `DOCTRACKINGNR` | varchar | 21 | Belge İzleme Numarası |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `ORGLOGOID` | varchar | 25 | Kaynak veri merkezi kaydı |
| `OFFERREF` | int |  | Bağlı olduğu teklif |
| `OFFALTREF` | int |  | Bağlı teklif alternatifi referansı * |
| `TYP` | smallint |  | Teklif türü (1: Satış, 2: Satınalma) * |
| `ALTNR` | smallint |  | Alternatif numarası |
| `ADVANCEPAYM` | float |  | Avans |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `TRNET` | float |  | İşlem dövizi tutarı |
| `PAYMENTTYPE` | smallint |  | Ödeme türü |
| `ONLYONEPAYLINE` | smallint |  | Tek satırlı ödeme planı |
| `OPSTAT` | smallint |  | Hareket durumu |
| `WITHPAYTRANS` | smallint |  | Ödemeli / Ödemesiz? |
| `PROJECTREF` | int |  | Proje Referansı |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OFFERREF` | [`LG_OFFER`](#lg_offer) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) | * |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |

## LG_OFFTRNS

Teklif satırları †

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STOCKREF` | int |  | Satırdaki kart; türünü LINETYPE belirler |
| `ORDFICHEREF` | int |  | Teklif alternatifi referansı * |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `LINETYPE` | smallint |  | Satır türü (0: Malzeme, 1: Promosyon, 2: İndirim, 3: Masraf, 4: Hizmet, 5: Depozito, 6: Karma koli, 7: Karma koli detayı, 8: Sabit kıymet) |
| `PREVLINEREF` | int |  | Üst Malzeme Sınıfı Satır Referansı |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası |
| `DETLINE` | smallint |  | Detay Satırı |
| `LINENO_` | smallint |  | Satır numarası |
| `TRCODE` | smallint |  | Teklif türü (1: Satış, 2: Satınalma) |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `GLOBTRANS` | smallint |  | İndirim, masraf ve promosyonun kapsamı (0: Satır, 1: Genel) |
| `CALCTYPE` | smallint |  | Tutar Hesabı |
| `CENTERREF` | int |  | Kullanımda Değil |
| `ACCOUNTREF` | int |  | Kullanımda Değil |
| `VATACCREF` | int |  | Kullanımda Değil |
| `VATCENTERREF` | int |  | Kullanımda Değil |
| `PRACCREF` | int |  | Kullanımda Değil |
| `PRCENTERREF` | int |  | Kullanımda Değil |
| `PRVATACCREF` | int |  | Kullanımda Değil |
| `PRVATCENREF` | int |  | Kullanımda Değil |
| `PROMREF` | int |  | Promosyon kartı referansı |
| `SPECODE` | varchar | 17 | Özel Kod |
| `DELVRYCODE` | varchar | 5 | Teslimat Kodu |
| `AMOUNT` | float |  | Tutar |
| `PRICE` | float |  | Fiyat |
| `TOTAL` | float |  | Toplam |
| `SHIPPEDAMOUNT` | float |  | Sevkedilen Miktar |
| `DISCPER` | float |  | İndirim yüzdesi |
| `DISTCOST` | float |  | Satıra Dağıtılan Maliyet |
| `DISTDISC` | float |  | Satıra Dağıtılan İndirim |
| `DISTEXP` | float |  | Satıra Dağıtılan Masraf |
| `DISTPROM` | float |  | Satıra Dağıtılan Promosyon |
| `VAT` | float |  | KDV |
| `VATAMNT` | float |  | Net KDV Tutarı |
| `VATMATRAH` | float |  | KDV matrahı |
| `LINEEXP` | varchar | 31 | Satır Açıklaması |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Çevrim Katsayısı |
| `UINFO2` | float |  | Çevrim Katsayısı |
| `UINFO3` | float |  | Boyut Katsayısı3 |
| `UINFO4` | float |  | Boyut Katsayısı4 |
| `UINFO5` | float |  | Boyut Katsayısı5 |
| `UINFO6` | float |  | Boyut Katsayısı6 |
| `UINFO7` | float |  | Boyut Katsayısı7 |
| `UINFO8` | float |  | Boyut Katsayısı8 |
| `VATINC` | smallint |  | KDV dahil / hariç |
| `CLOSED` | smallint |  | Teklif kapandı |
| `DORESERVE` | smallint |  | Malzeme Rezerve Edilecek |
| `INUSE` | smallint |  | Kullanımda |
| `DUEDATE` | datetime |  | Teslimat tarihi |
| `PRCURR` | smallint |  | Fiyatlandırma dövizinin türü |
| `PRPRICE` | float |  | Fiyat (Fiyatlandırma dövizi) |
| `REPORTRATE` | float |  | Raporlama dövizi kuru * |
| `BILLEDITEM` | int |  | Kullanımda Değil |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `EXTENREF` | int |  | Kullanımda Değil |
| `CPSTFLAG` | smallint |  | Karma Koli Satırı |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `SOURCECOSTGRP` | smallint |  | Kaynak Ambar Maliyet Grubu |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `LINENET` | float |  | Net Satır Toplamı |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `STATUS` | smallint |  | Kullanımda Değil |
| `DREF` | int |  | Dağıtım Şablonu referansı |
| `TRGFLAG` | smallint |  | Kullanımda Değil |
| `FACTORYNR` | smallint |  | Kullanımda Değil |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `NETDISCFLAG` | smallint |  | Net İndirim Satırı ve Tutar İşareti |
| `NETDISCPERC` | float |  | Net İndirim Oranı (%) |
| `NETDISCAMNT` | float |  | Net İndirim Tutarı |
| `CONDITIONREF` | int |  | Kullanımda Değil |
| `DISTRESERVED` | float |  | Kullanımda Değil |
| `ONVEHICLE` | float |  | Kullanımda Değil |
| `CAMPAIGNREFS1` | int |  | Kampanya Kartı Referansı 1 |
| `CAMPAIGNREFS2` | int |  | Kampanya Kartı Referansı 2 |
| `CAMPAIGNREFS3` | int |  | Kampanya Kartı Referansı 3 |
| `CAMPAIGNREFS4` | int |  | Kampanya Kartı Referansı 4 |
| `CAMPAIGNREFS5` | int |  | Kampanya Kartı Referansı 5 |
| `POINTCAMPREF` | int |  | Kampanya puanı referansı |
| `CAMPPOINT` | float |  | Kampanya Puanı |
| `PROMCLASITEMREF` | int |  | Promosyon sınıfı referansı (kampanyadan) |
| `REASONFORNOTSHP` | smallint |  | Sevk edilememe nedeni |
| `CMPGLINEREF` | int |  | Kampanya Satırı Referansı |
| `PRRATE` | float |  | Fiyatlandırma dövizi kuru |
| `GROSSUINFO1` | float |  | Brüt Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Çevrim Katsayısı 2 |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `DEMPEGGEDAMNT` | float |  | Talep karşılamada kullanılan miktar |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `OFFERREF` | int |  | Bağlı olduğu teklif |
| `ORDERPARAM` | smallint |  | Kullanımda Değil |
| `ITEMASGREF` | int |  | Kullanımda Değil |
| `EXIMAMOUNT` | float |  | Kullanımda Değil |
| `OFFTRANSREF` | int |  | Kullanımda Değil |
| `ORDEREDAMOUNT` | float |  | Siparişe dönüşen miktar |
| `ORGLOGOID` | varchar | 25 | Kaynak veri merkezi kaydı |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `WITHPAYTRANS` | smallint |  | Ödemeli / Ödemesiz? |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OFFERREF` | [`LG_OFFER`](#lg_offer) |  |
| `CLIENTREF` | [`LG_OFFALTER`](#lg_offalter) |  |
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | LINETYPE = 0, 5, 6, 7 |
| `STOCKREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) | LINETYPE = 1 |
| `STOCKREF` | [`LG_XXX_DECARDS`](06-satis-ve-fiyat.md#lg_xxx_decards) | LINETYPE = 2, 3 |
| `STOCKREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) | LINETYPE = 4 |
| `STOCKREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | LINETYPE = 8 |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
