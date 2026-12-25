# Bütçe Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_ANBUDGET`](#lg_xxx_anbudget) | Bütçe kartları | 44 |
| [`LG_XXX_ANBUDGETLN`](#lg_xxx_anbudgetln) | Bütçe satırları | 32 |
| [`LG_XXX_ANBUDGETPRD`](#lg_xxx_anbudgetprd) | Bütçe satırlarının dönem tutarları | 20 |
| [`LG_XXX_ABUDGETPRD`](#lg_xxx_abudgetprd) | Bütçe dönemleri | 12 |
| [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | Bütçe aktarım fişleri | 27 |
| [`LG_XXX_XX_ANBDGTALLOCLN`](#lg_xxx_xx_anbdgtallocln) | Bütçe aktarım satırları | 48 |
| [`LG_XXX_XX_ANBDGTALLOCPRD`](#lg_xxx_xx_anbdgtallocprd) | Bütçe aktarımlarının dönem tutarları | 24 |
| [`LG_XXX_XX_ANBDGTREVFC`](#lg_xxx_xx_anbdgtrevfc) | Bütçe revizyon fişleri | 31 |
| [`LG_XXX_XX_ANBDGTREVLN`](#lg_xxx_xx_anbdgtrevln) | Bütçe revizyon satırları | 31 |
| [`LG_XXX_XX_ANBDGTREVPRD`](#lg_xxx_xx_anbdgtrevprd) | Bütçe revizyonlarının dönem tutarları | 21 |

## LG_XXX_ANBUDGET

Bütçe kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `DEFINITION_` | varchar |  | Açıklama |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `DOCODE` | varchar |  | Belge Numarası |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `STATUS` | smallint |  | Durum |
| `BDGTTYPE` | smallint |  | Bütçe türü * |
| `BDGTPRDREF` | int |  | Bütçe dönemi referansı * |
| `BDGTREVFCREF` | int |  | Bütçe revizyon fişi referansı * |
| `BDGTREVNO` | smallint |  | Bütçe revizyon numarası |
| `PARBDGTREF` | int |  | Üst bütçe referansı |
| `LOWLEVELCODES1` … `LOWLEVELCODES10` | int |  | Düşük seviye kodu * (10 alan) |
| `TOTALDEBIT` | float |  | Toplam borç |
| `TOTALCREDIT` | float |  | Toplam alacak |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BDGTREVFCREF` | [`LG_XXX_XX_ANBDGTREVFC`](#lg_xxx_xx_anbdgtrevfc) | * |

**İndeksler:** `CODE`; `DEFINITION_`; `LOWLEVELCODES1` + `LOWLEVELCODES2` + `LOWLEVELCODES3` + `LOWLEVELCODES4` + `LOWLEVELCODES5` + `LOWLEVELCODES6` + `LOWLEVELCODES7` + `LOWLEVELCODES8` + `LOGICALREF`


## LG_XXX_ANBUDGETLN

Bütçe satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BDGTREF` | int |  | Bütçe referansı |
| `BDGTPRDREF` | int |  | Bütçe dönemi referansı * |
| `SPECODE` | varchar |  | Özel Kod |
| `LINEEXP` | varchar |  | Satır Açıklaması |
| `LINENO_` | smallint |  | Satır numarası |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CRSACCREF` | int |  | Kapanmış Hesabın Genel Muhasebe Hesabı referansı |
| `CRSRACCREF` | int |  | Karşı yansıtma hesabı referansı * |
| `ACCCORPCODE1` | varchar |  | Kurumsal kod 1 |
| `ACCCORPCODE2` | varchar |  | Kurumsal kod 2 |
| `ACCCORPCODE3` | varchar |  | Kurumsal kod 3 |
| `ACCCORPCODE4` | varchar |  | Kurumsal kod 4 |
| `ACCFUNCCODE1` | varchar |  | Fonksiyonel kod 1 |
| `ACCFUNCCODE2` | varchar |  | Fonksiyonel kod 2 |
| `ACCFUNCCODE3` | varchar |  | Fonksiyonel kod 3 |
| `ACCFUNCCODE4` | varchar |  | Fonksiyonel kod 4 |
| `ACCFINCODE` | varchar |  | Finansman kodu |
| `ACCECOCODE1` | varchar |  | Ekonomik kod 1 |
| `ACCECOCODE2` | varchar |  | Ekonomik kod 2 |
| `ACCECOCODE3` | varchar |  | Ekonomik kod 3 |
| `ACCECOCODE4` | varchar |  | Ekonomik kod 4 |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `BDGTREVFCREF` | int |  | Bütçe revizyon fişi referansı * |
| `BDGTREVNO` | smallint |  | Bütçe revizyon numarası |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BDGTREVFCREF` | [`LG_XXX_XX_ANBDGTREVFC`](#lg_xxx_xx_anbdgtrevfc) | * |


## LG_XXX_ANBUDGETPRD

Bütçe satırlarının dönem tutarları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BDGTREF` | int |  | Bütçe referansı |
| `BDGTLNREF` | int |  | Bütçe satırı referansı * |
| `BDGTPRDREF` | int |  | Bütçe dönemi referansı * |
| `PRDNO` | smallint |  | Dönem numarası |
| `PRDBEGDATE` | datetime |  | Dönem başlangıç tarihi |
| `PRDENDDATE` | datetime |  | Dönem bitiş tarihi |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CRSACCREF` | int |  | Kapanmış Hesabın Genel Muhasebe Hesabı referansı |
| `CRSRACCREF` | int |  | Karşı yansıtma hesabı referansı * |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `BDGTREVFCREF` | int |  | Bütçe revizyon fişi referansı * |
| `BDGTREVNO` | smallint |  | Bütçe revizyon numarası |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BDGTREVFCREF` | [`LG_XXX_XX_ANBDGTREVFC`](#lg_xxx_xx_anbdgtrevfc) | * |


## LG_XXX_ABUDGETPRD

Bütçe dönemleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `SUBPRDNUM` | int |  | Alt dönem sayısı |
| `SUBPRDTYPE` | smallint |  | Alt dönem türü |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`; `NAME`; `BEGDATE`; `ENDDATE`


## LG_XXX_XX_ANBDGTALLOCFC

Bütçe aktarım fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar |  | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `STATUS` | smallint |  | Durum |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `DOCODE` | varchar |  | Belge Numarası |
| `SRCBDGTREF` | int |  | Kaynak bütçe referansı |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `FICHENO`; `DATE_` + `FTIME` + `FICHENO`


## LG_XXX_XX_ANBDGTALLOCLN

Bütçe aktarım satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `STATUS` | smallint |  | Durum |
| `SRCBDGTREF` | int |  | Kaynak bütçe referansı |
| `DSTBDGTREF` | int |  | Hedef bütçe referansı * |
| `BDALLOCFCREF` | int |  | Bütçe aktarım fişi referansı * |
| `LINENO_` | smallint |  | Satır numarası |
| `SRCACCREF` | int |  | Kaynak muhasebe hesabı referansı |
| `SRCCRSACCREF` | int |  | Kaynak karşı hesap referansı * |
| `SRCCRSRACCREF` | int |  | Kaynak karşı yansıtma hesabı referansı * |
| `SACCCORPCODE1` | varchar |  | Kaynak kurumsal kod 1 |
| `SACCCORPCODE2` | varchar |  | Kaynak kurumsal kod 2 |
| `SACCCORPCODE3` | varchar |  | Kaynak kurumsal kod 3 |
| `SACCCORPCODE4` | varchar |  | Kaynak kurumsal kod 4 |
| `SACCFUNCCODE1` | varchar |  | Kaynak fonksiyonel kod 1 |
| `SACCFUNCCODE2` | varchar |  | Kaynak fonksiyonel kod 2 |
| `SACCFUNCCODE3` | varchar |  | Kaynak fonksiyonel kod 3 |
| `SACCFUNCCODE4` | varchar |  | Kaynak fonksiyonel kod 4 |
| `SACCFINCODE` | varchar |  | Kaynak finansman kodu |
| `SACCECOCODE1` | varchar |  | Kaynak ekonomik kod 1 |
| `SACCECOCODE2` | varchar |  | Kaynak ekonomik kod 2 |
| `SACCECOCODE3` | varchar |  | Kaynak ekonomik kod 3 |
| `SACCECOCODE4` | varchar |  | Kaynak ekonomik kod 4 |
| `DSTACCREF` | int |  | Hedef muhasebe hesabı referansı |
| `DSTCRSACCREF` | int |  | Hedef karşı hesap referansı * |
| `DSTCRSRACCREF` | int |  | Hedef karşı yansıtma hesabı referansı * |
| `DACCCORPCODE1` | varchar |  | Hedef kurumsal kod 1 * |
| `DACCCORPCODE2` | varchar |  | Hedef kurumsal kod 2 * |
| `DACCCORPCODE3` | varchar |  | Hedef kurumsal kod 3 * |
| `DACCCORPCODE4` | varchar |  | Hedef kurumsal kod 4 * |
| `DACCFUNCCODE1` | varchar |  | Hedef fonksiyonel kod 1 * |
| `DACCFUNCCODE2` | varchar |  | Hedef fonksiyonel kod 2 * |
| `DACCFUNCCODE3` | varchar |  | Hedef fonksiyonel kod 3 * |
| `DACCFUNCCODE4` | varchar |  | Hedef fonksiyonel kod 4 * |
| `DACCFINCODE` | varchar |  | Hedef finansman kodu * |
| `DACCECOCODE1` | varchar |  | Hedef ekonomik kod 1 * |
| `DACCECOCODE2` | varchar |  | Hedef ekonomik kod 2 * |
| `DACCECOCODE3` | varchar |  | Hedef ekonomik kod 3 * |
| `DACCECOCODE4` | varchar |  | Hedef ekonomik kod 4 * |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `LINEEXP` | varchar |  | Satır Açıklaması |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |
| `SRCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `DSTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

**İndeksler:** `BDALLOCFCREF` + `LINENO_`


## LG_XXX_XX_ANBDGTALLOCPRD

Bütçe aktarımlarının dönem tutarları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `STATUS` | smallint |  | Durum |
| `SRCBDGTREF` | int |  | Kaynak bütçe referansı |
| `DSTBDGTREF` | int |  | Hedef bütçe referansı * |
| `BDALLOCFCREF` | int |  | Bütçe aktarım fişi referansı * |
| `BDALLOCLNREF` | int |  | Bütçe aktarım satırı referansı * |
| `SRCACCREF` | int |  | Kaynak muhasebe hesabı referansı |
| `SRCCRSACCREF` | int |  | Kaynak karşı hesap referansı * |
| `SRCCRSRACCREF` | int |  | Kaynak karşı yansıtma hesabı referansı * |
| `DSTACCREF` | int |  | Hedef muhasebe hesabı referansı |
| `DSTCRSACCREF` | int |  | Hedef karşı hesap referansı * |
| `DSTCRSRACCREF` | int |  | Hedef karşı yansıtma hesabı referansı * |
| `LINENO_` | smallint |  | Satır numarası |
| `PRDNO` | smallint |  | Dönem numarası |
| `PRDBEGDATE` | datetime |  | Dönem başlangıç tarihi |
| `PRDENDDATE` | datetime |  | Dönem bitiş tarihi |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |
| `SRCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `DSTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

**İndeksler:** `BDALLOCFCREF` + `BDALLOCLNREF` + `LINENO_`


## LG_XXX_XX_ANBDGTREVFC

Bütçe revizyon fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar |  | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `STATUS` | smallint |  | Durum |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `DOCODE` | varchar |  | Belge Numarası |
| `BDGTREF` | int |  | Bütçe referansı |
| `BDALLOCFCREF` | int |  | Bütçe aktarım fişi referansı * |
| `DIFFACCFCCRE` | smallint |  | Fark muhasebe fişi oluşturuldu * |
| `PRVBDRVFCREF` | int |  | Önceki bütçe revizyon fişi referansı |
| `PRVBDRVNO` | smallint |  | Önceki bütçe revizyon numarası |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |

**İndeksler:** `FICHENO`; `DATE_` + `FTIME` + `FICHENO`


## LG_XXX_XX_ANBDGTREVLN

Bütçe revizyon satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `STATUS` | smallint |  | Durum |
| `BDGTREF` | int |  | Bütçe referansı |
| `BDALLOCFCREF` | int |  | Bütçe aktarım fişi referansı * |
| `BDREVFCREF` | int |  | Bütçe revizyon fişi referansı * |
| `LINENO_` | smallint |  | Satır numarası |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CRSACCREF` | int |  | Kapanmış Hesabın Genel Muhasebe Hesabı referansı |
| `CRSRACCREF` | int |  | Karşı yansıtma hesabı referansı * |
| `ACCCORPCODE1` | varchar |  | Kurumsal kod 1 |
| `ACCCORPCODE2` | varchar |  | Kurumsal kod 2 |
| `ACCCORPCODE3` | varchar |  | Kurumsal kod 3 |
| `ACCCORPCODE4` | varchar |  | Kurumsal kod 4 |
| `ACCFUNCCODE1` | varchar |  | Fonksiyonel kod 1 |
| `ACCFUNCCODE2` | varchar |  | Fonksiyonel kod 2 |
| `ACCFUNCCODE3` | varchar |  | Fonksiyonel kod 3 |
| `ACCFUNCCODE4` | varchar |  | Fonksiyonel kod 4 |
| `ACCFINCODE` | varchar |  | Finansman kodu |
| `ACCECOCODE1` | varchar |  | Ekonomik kod 1 |
| `ACCECOCODE2` | varchar |  | Ekonomik kod 2 |
| `ACCECOCODE3` | varchar |  | Ekonomik kod 3 |
| `ACCECOCODE4` | varchar |  | Ekonomik kod 4 |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `LINEEXP` | varchar |  | Satır Açıklaması |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

**İndeksler:** `BDREVFCREF` + `LINENO_`


## LG_XXX_XX_ANBDGTREVPRD

Bütçe revizyonlarının dönem tutarları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `STATUS` | smallint |  | Durum |
| `BDGTREF` | int |  | Bütçe referansı |
| `BDALLOCFCREF` | int |  | Bütçe aktarım fişi referansı * |
| `BDREVFCREF` | int |  | Bütçe revizyon fişi referansı * |
| `BDREVLNREF` | int |  | Bütçe revizyon satırı referansı * |
| `ACCREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CRSACCREF` | int |  | Kapanmış Hesabın Genel Muhasebe Hesabı referansı |
| `CRSRACCREF` | int |  | Karşı yansıtma hesabı referansı * |
| `LINENO_` | smallint |  | Satır numarası |
| `PRDNO` | smallint |  | Dönem numarası |
| `PRDBEGDATE` | datetime |  | Dönem başlangıç tarihi |
| `PRDENDDATE` | datetime |  | Dönem bitiş tarihi |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BDALLOCFCREF` | [`LG_XXX_XX_ANBDGTALLOCFC`](#lg_xxx_xx_anbdgtallocfc) | * |
| `ACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CRSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

**İndeksler:** `BDREVFCREF` + `BDREVLNREF` + `LINENO_`
