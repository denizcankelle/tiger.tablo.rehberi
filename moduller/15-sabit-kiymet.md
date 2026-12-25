# Sabit Kıymet ve Leasing Modülü

[← Ana sayfa](../README.md) · 16 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | Sabit kıymet kayıtları | 119 |
| [`LG_XXX_FAYEAR`](#lg_xxx_fayear) | Sabit kıymetlerin yıllık amortisman ve değerleme bilgileri | 57 |
| [`LG_XXX_FAYEARSTOP`](#lg_xxx_fayearstop) | Amortismanın durdurulduğu dönemler | 8 |
| [`LG_XXX_FATRANS`](#lg_xxx_fatrans) | Sabit kıymet zimmet hareketleri | 41 |
| [`LG_XXX_FAEXPENSE`](#lg_xxx_faexpense) | Sabit kıymete bağlanan giderler * | 12 |
| [`LG_XXX_FAREGNEWVALUE`](#lg_xxx_faregnewvalue) | Sabit kıymet yeni değer kayıtları | 11 |
| [`LG_XXX_FAPRODNUMS`](#lg_xxx_faprodnums) | Sabit kıymetin aylık üretim miktarları | 8 |
| [`LG_XXX_GUARANTEELINE`](#lg_xxx_guaranteeline) | Sabit kıymet garanti bilgileri | 20 |
| [`LG_XXX_MAINTANENCELINE`](#lg_xxx_maintanenceline) | Sabit kıymet bakım kayıtları | 22 |
| [`LG_XXX_MOBILEASSET`](#lg_xxx_mobileasset) | Mobil cihaz/hat kayıtları * | 6 |
| [`LG_XXX_LEASINGREG`](#lg_xxx_leasingreg) | Leasing (finansal kiralama) kayıtları | 40 |
| [`LG_XXX_LEASINGREGLN`](#lg_xxx_leasingregln) | Leasing kaydına bağlı sabit kıymetler | 7 |
| [`LG_XXX_LEASINGPAYMENTS`](#lg_xxx_leasingpayments) | Leasing ödeme planları | 25 |
| [`LG_XXX_LEASINGPAYMENTSLNS`](#lg_xxx_leasingpaymentslns) | Leasing ödeme planı satırları | 39 |
| [`L_FAREGEXPC`](#l_faregexpc) | Sabit kıymet gider kodları * | 3 |
| [`L_FAREGTYPES`](#l_faregtypes) | Sabit kıymet türleri * | 3 |

## LG_XXX_FAREGIST

Sabit kıymet kayıtları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `REGCODE` | varchar | 17 | Kayıt kodu |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `TRANSFER` | smallint |  | Devir / Yeni Kayıt (1: Aktarım İçin; 0: Satınalma için) |
| `CRDREF` | int |  | Kart Referansı |
| `FICHEREF` | int |  | Hareket referansı (Malzeme fişi / İrsaliye) |
| `DATEIN` | datetime |  | Alım Tarihi |
| `DATEOFDEPR` | datetime |  | Amortisman Başlangıcı |
| `QUANTITY` | float |  | Miktar |
| `TOTOUT` | float |  | İndirilen Miktar |
| `INVALUE` | float |  | Giriş Maliyeti |
| `VATAMOUNT` | float |  | İndirilecek KDV |
| `VATDUR` | smallint |  | KDV süresi |
| `DEPRRATE` | float |  | Amortisman Oranı |
| `DEPRDUR` | smallint |  | Amortisman Periyodu |
| `DEPRTYPE` | smallint |  | Amortisman Türü |
| `REVFLAG` | smallint |  | Değerleme İşareti |
| `REVDEPFLAG` | smallint |  | Değerleme Amortisman İşareti |
| `PARTDEP` | smallint |  | Parçalı Amortisman |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `REPORTRATE` | float |  | RD Kuru |
| `INVALUEX` | float |  | Giriş Maliyeti (RD) |
| `EXPTOTAL` | float |  | Toplam masraf |
| `ACCUMDEPR` | float |  | Toplam amortisman |
| `ACCUMREVAL` | float |  | Toplam yeniden değerleme |
| `EXPTOTALX` | float |  | Toplam masraf (RD) |
| `ACCUMDEPRX` | float |  | Birikmiş Amortisman (Raporlama Dövizi) |
| `ACCUMREVALX` | float |  | Yeniden Değerleme (RD) |
| `DEPRTYPE2` | smallint |  | Alternatif Amortisman Türü |
| `DEPRRATE2` | float |  | Alternatif Amortisman Oranı |
| `DEPRDUR2` | smallint |  | Alternatif Amortisman Periyodu |
| `REVALFLAG2` | smallint |  | Alternatif Yeniden Değerleme İşareti |
| `REVDEPRFLAG2` | smallint |  | Alternatif Amortisman Değerleme İşareti |
| `BEGREVAL` | float |  | Kayıtlı sabit kıymet değerleme |
| `BEGDEPR` | float |  | Kayıtlı sabit kıymet amortismanı |
| `BEGREVDEPR` | float |  | Kayıtlı sabit kıymet değerleme amortismanı |
| `BEGREVALX` | float |  | Kayıtlı sabit kıymet değerleme (RD) |
| `BEGDEPRX` | float |  | Kayıtlı sabit kıymet amortismanı (RD) |
| `BEGREVDEPRX` | float |  | Kayıtlı sabit kıymet değerleme amortismanı (RD) |
| `OPVALS_BEGREVAL` | float |  | Kayıtlı sabit kıymet değerleme (açılışta) |
| `OPVALS_BEGDEPR` | float |  | Kayıtlı sabit kıymet amortismanı (açılışta) |
| `OPVALS_BEGREVDEPR` | float |  | Kayıtlı sabit kıymet değerleme amortismanı (açılışta) |
| `OPVALSX_BEGREVAL` | float |  | Kayıtlı sabit kıymet değerleme (açılışta, RD) |
| `OPVALSX_BEGDEPR` | float |  | Kayıtlı sabit kıymet amortismanı (açılışta, RD) |
| `OPVALSX_BEGREVDEPR` | float |  | Kayıtlı sabit kıymet değerleme amortismanı (açılışta, RD) |
| `DATEOFDEPR2` | int |  | Amortisman Başlangıcı 2 |
| `PARTDEP2` | smallint |  | Parçalı Amortisman 2 |
| `DEPRTYPE3` | smallint |  | Enflasyon Muhasebesi Amortisman Türü |
| `DEPRRATE3` | float |  | Enflasyon Muhasebesi Amortisman Oranı |
| `DEPRDUR3` | smallint |  | Enflasyon Muhasebesi Amortisman Periyodu |
| `PARTDEP3` | smallint |  | Enflasyon Muhasebesi Parçalı Amortisman |
| `DATEOFDEPR3` | int |  | Enflasyon Muhasebesi Amortisman Tarihi |
| `OPVALSINF_BEGREVAL` | float |  | Enflasyon Muhasebesi Amortisman Artırımı |
| `OPVALSINF_BEGDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Amortismanı (Devir) |
| `OPVALSINF_BEGREVDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme Amortismanı (Devir) |
| `OPVALSINFX_BEGREVAL` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme (Devir, RD) |
| `OPVALSINFX_BEGDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Amortismanı (Devir, RD) |
| `OPVALSINFX_BEGREVDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme Amortismanı (Devir, RD) |
| `DIFFPRICE` | float |  | Fiyat farkı |
| `DIFFREPPRICE` | float |  | Fiyat farkı (RD) |
| `INFIDX` | float |  | Enflasyon Endeksi |
| `INVDISCINCL` | smallint |  | Yatırım İndirim Oranı |
| `INVDISCRATE` | float |  | Yatırım İndirim Oranı |
| `ANNUALDISTVAL` | smallint |  | Yıllara Yaygın Maliyet Kullanılacak |
| `INFLBASEDVALUE` | float |  | Enf. Düz. Esas Tutar |
| `REGDEFINITION` | varchar | 51 | Sabit Kıymet Kaydı Açıklaması |
| `DEPRTYPE4` | smallint |  | Enflasyon Muhasebesi Amortisman Türü |
| `DEPRRATE4` | float |  | Enflasyon Muhasebesi Amortisman Oranı |
| `DEPRDUR4` | smallint |  | Enflasyon Muhasebesi Amortisman Periyodu |
| `PARTDEP4` | smallint |  | Enflasyon Muhasebesi Parçalı Amortisman |
| `DATEOFDEPR4` | int |  | Enflasyon Muhasebesi Amortisman Tarihi |
| `OPVALSINF2_BEGREVAL` | float |  | Enflasyon Muhasebesi Amortisman Artırımı |
| `OPVALSINF2_BEGDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Amortismanı (Devir) |
| `OPVALSINF2_BEGREVDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme Amortismanı (Devir) |
| `OPVALSINFX2_BEGREVAL` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme (Devir, RD) |
| `OPVALSINFX2_BEGDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Amortismanı (Devir, RD) |
| `OPVALSINFX2_BEGREVDEPR` | float |  | Enflasyon Muhasebesi Sabit Kıymet Değerleme Amortismanı (Devir, RD) |
| `INFIDX2` | float |  | Enflasyon Endeksi2 |
| `ANNUALDISTVAL2` | smallint |  | Yıllara Yaygın Maliyet Kullanılacak |
| `INFLBASEDVALUE2` | float |  | Enf. Düz. Esas Tutar |
| `DATEACTIVE` | int |  | Aktif Tarihi |
| `ACCFICHEREF` | int |  | Muhasebe fişi referansı |
| `DEPRSTPREASN` | smallint |  | Amortisman durdurma nedeni |
| `DEPRSTPDATE` | datetime |  | Amortisman durdurma tarihi |
| `CAPACITYUNIT` | varchar | 51 | Kapasite birimi |
| `CURRTYPE` | smallint |  | Döviz türü |
| `CYPHCODE` | varchar | 11 | Yetki kodu |
| `APPROVE` | smallint |  | Onay durumu |
| `APPROVEDATE` | datetime |  | Onay tarihi |
| `PROJECTREF` | int |  | Proje referansı |
| `TFRSVALUE` | float |  | TFRS değeri |
| `SOURCEINDEX` | smallint |  | Ambar numarası |
| `CENTERREF` | int |  | Masraf merkezi referansı |
| `FAUSEFULLIFECODE` | varchar | 11 | Faydalı ömür kodu |
| `FAUSEFULLIFECODE2` … `FAUSEFULLIFECODE5` | varchar | 11 | Faydalı ömür kodu (4 alan) |
| `TOTREVAMOUNT` | float |  | Toplam yeniden değerleme tutarı |
| `MAINTBEGDATE` | datetime |  | Bakım başlangıç tarihi |
| `MAINTTYPE` | smallint |  | Bakım türü |
| `OTVAMOUNT` | float |  | ÖTV tutarı |
| `WSREF` | int |  | İş istasyonu referansı |
| `SPECODE` | varchar | 11 | Özel kod |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CRDREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `FICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |

**İndeksler:** `CRDREF` + `DATEIN`; `REGCODE`


## LG_XXX_FAYEAR

Sabit kıymetlerin yıllık amortisman ve değerleme bilgileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Sabit Kıymet Yıllık Kaydı referansı |
| `TABLETY` | smallint |  | Tablo türü (0: Yerel, 1: Dövizli) |
| `FREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `YEAR_` | smallint |  | Yıl |
| `DRATE` | float |  | Amortisman Oranı |
| `REVRATE` | float |  | Yeniden değerleme oranı |
| `DTYPE` | smallint |  | Amortisman türü (1: Normal, 2: Azalan Bakiyeler) |
| `QUANOUT` | float |  | İndirilen Miktar |
| `LOCFIGS_COSTOP` | float |  | Yerel para birimi başlangıç num. |
| `LOCFIGS_EXPUSUAL` | float |  | Değerlemeye Tabi Giderler (Yerel Para Birimi için) |
| `LOCFIGS_EXPOUTREV` | float |  | Değerleme Harici Giderler (Yerel Para Birimi için) |
| `LOCFIGS_CUMEXPOR` | float |  | Değerleme Harici Giderler (Yerel Para Birimi için) |
| `LOCFIGS_AMOUNTOUT` | float |  | İndirilen Değer (Yerel Para Birimi İçin) |
| `LOCFIGS_AMOUNTOUTR` | float |  | Değerleme Harici İndirilen Tutar (Yerel Para Birimi İçin) |
| `LOCFIGS_BOOKVALOP` | float |  | Değerleme Öncesi Sabit Kıymet Değeri (Yerel Para Birimi için) |
| `LOCFIGS_ACCDEPROP` | float |  | Değerleme Öncesi Birikmiş Amortisman (Yerel Para Birimi için) |
| `LOCFIGS_ACCDPOUT` | float |  | Birikmiş Amortismandan Düşülecek Tutar (Yerel Para Birimi için) |
| `LOCFIGS_BOOKVALRV` | float |  | Değerleme Sonrası Sabit Kıymet Değeri (Yerel Para Birimi için) |
| `LOCFIGS_ACCDEPRRV` | float |  | Değerleme Sonrası Birikmiş Amortisman (Yerel Para Birimi için) |
| `LOCFIGS_DEPRANN` | float |  | Yıllık Amortisman Tutarı (Yerel Para Birimi) |
| `LOCFIGS_ACCDEPREOY` | float |  | Yıl Sonu Birikmiş Amortisman (Yerel Para Birimi için) |
| `LOCFIGS_ACCDEPRCST` | float |  | Maliyetlendirme İçin Birikmiş Amortisman (Yerel Para Birimi için) |
| `CURFIGS_COSTOP` | float |  | Raporlama dövizi başlangıç num. |
| `CURFIGS_EXPUSUAL` | float |  | Değerlemeye Tabi Giderler (RD için) |
| `CURFIGS_EXPOUTREV` | float |  | Değerleme Harici Giderler (RD için) |
| `CURFIGS_CUMEXPOR` | float |  | Değerleme Harici Giderler (Raporlama Dövizi için) |
| `CURFIGS_AMOUNTOUT` | float |  | İndirilen Değer (RD İçin) |
| `CURFIGS_AMOUNTOUTR` | float |  | Değerleme Harici İndirilen Tutar (RD İçin) |
| `CURFIGS_BOOKVALOP` | float |  | Değerleme Öncesi Sabit Kıymet Değeri (RD için) |
| `CURFIGS_ACCDEPROP` | float |  | Değerleme Öncesi Birikmiş Amortisman (Raporlama Dövizi için) |
| `CURFIGS_ACCDPOUT` | float |  | Birikmiş Amortismandan Düşülecek Tutar (Raporlama Dövizi için) |
| `CURFIGS_BOOKVALRV` | float |  | Değerleme Sonrası Sabit Kıymet Değeri (RD için) |
| `CURFIGS_ACCDEPRRV` | float |  | Değerleme Sonrası Birikmiş Amortisman (Raporlama Dövizi için) |
| `CURFIGS_DEPRANN` | float |  | Yıllık Amortisman Tutarı (RD) |
| `CURFIGS_ACCDEPREOY` | float |  | Yıl Sonu Birikmiş Amortisman (RD için) |
| `CURFIGS_ACCDEPRCST` | float |  | Maliyetlendirme İçin Birikmiş Amortisman (Raporlama Dövizi için) |
| `VATPOSTED` | float |  | Muhasebeleşmiş KDV |
| `DACCFLAG` | smallint |  | Amortisman Muhasebe İşareti |
| `RACCFLAG` | smallint |  | Değerleme Muhasebeleştirme İşareti |
| `VACCFLAG` | smallint |  | KDV muhasebeleştirme işareti |
| `CALCMON` | smallint |  | Hesaplanan Dönem Sonu |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişleri Referansı |
| `LOCFIGS2_PERDREVAL` | float |  | Periyodik aktif değerleme |
| `LOCFIGS2_PERDACCDEPRRV` | float |  | Periyodik birikmiş amortisman değerlemesi |
| `LOCFIGS2_PERDDEPR` | float |  | Periyodik amortisman |
| `CURFIGS2_PERDREVAL` | float |  | Periyodik aktif değerleme (RD) |
| `CURFIGS2_PERDACCDEPRRV` | float |  | Periyodik birikmiş amortisman değerlemesi (RD) |
| `CURFIGS2_PERDDEPR` | float |  | Periyodik amortisman (RD) |
| `INFIDX` | float |  | Enflasyon Endeksi |
| `CLOSED` | smallint |  | Amortisman Tablosu Kapama |
| `BRANCH` | smallint |  | İşyeri numarası |
| `CURFIGS2_PERDDEPRKKEG` | float |  | Periyodik amortisman KKEG tutarı (raporlama dövizi) |
| `CURFIGS2_REVFUND` | float |  | Yeniden değerleme fonu (raporlama dövizi) |
| `REVACCFICHEREF` | int |  | Yeniden değerleme muhasebe fişi referansı |
| `CURFIGS_NETVALRV` | float |  | Değerleme sonrası net değer (raporlama dövizi) |
| `CURFIGS_NETFAVAL` | float |  | Net sabit kıymet değeri (raporlama dövizi) |
| `CURFIGS_TOTCOST` | float |  | Toplam maliyet (raporlama dövizi) |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |

**İndeksler:** `TABLETY` + `FREGREF` + `YEAR_`


## LG_XXX_FAYEARSTOP

Amortismanın durdurulduğu dönemler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `STARTDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `EXPLANATION` | varchar |  | Açıklama |
| `STOPFORACC` | smallint |  | Muhasebe için durdur * |
| `STOPFORTAX` | smallint |  | Vergi için durdur * |
| `LINENO_` | smallint |  | Satır numarası |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FAREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |


## LG_XXX_FATRANS

Sabit kıymet zimmet hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PERREF` | int |  | Çalışan referansı * |
| `EMPGRPREF` | int |  | Çalışan Grup referansı |
| `FAREF` | int |  | Sabit kıymet referansı |
| `TRCODE` | smallint |  | Hareket türü |
| `FICHENO` | varchar |  | Fiş Numarası |
| `DOCODE` | varchar |  | Belge Numarası |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `BRANCH` | smallint |  | İşyeri |
| `FACTORY` | smallint |  | Fabrika |
| `DEPARTMENT` | smallint |  | Bölüm |
| `WAREHOUSE` | smallint |  | Ambar |
| `FADEPARTMENT` | varchar |  | Sabit kıymetin bölümü * |
| `AMOUNT` | float |  | Miktar/tutar |
| `DATE_` | datetime |  | Tarih |
| `LASTTRANDATE` | datetime |  | Son hareket tarihi * |
| `HAVEDATE` | datetime |  | Teslim alma tarihi * |
| `PLNDUEDATE` | datetime |  | Planlanan vade tarihi * |
| `DUEDATE` | datetime |  | Vade |
| `FASTATUS` | smallint |  | Sabit kıymet durumu * |
| `EXP` | varchar |  | Açıklama |
| `ISEMPGRP` | smallint |  | Çalışan grubu mu * |
| `FATRANSREF` | int |  | Sabit kıymet hareketi referansı * |
| `OLDAMNT` | float |  | Eski miktar * |
| `GROUPNR` | int |  | Grup numarası |
| `LINENR` | smallint |  | Satır numarası |
| `PROJECTREF` | int |  | Proje Referansı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |
| `EMPGRPREF` | [`LG_XXX_EMPGROUP`](16-uretim-tanimlari.md#lg_xxx_empgroup) | * |
| `FAREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

**İndeksler:** `FAREF`; `PERREF`; `FICHENO`; `DATE_`; `FATRANSREF`


## LG_XXX_FAEXPENSE

Sabit kıymete bağlanan giderler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FAREGISTREF` | int |  | Sabit kıymet kaydı referansı |
| `FAEXPITEMREF` | int |  | Gider kalemi referansı * |
| `FAEXSTFCREF` | int |  | Giderin malzeme fişi referansı * |
| `FAEXSTLINEREF` | int |  | Giderin malzeme hareketi referansı * |
| `FAEXPTYP` | smallint |  | Gider türü * |
| `FAEXPBINDDATE` | datetime |  | Giderin bağlanma tarihi * |
| `FAEXPFAREGREF` | int |  | Giderin bağlandığı sabit kıymet referansı * |
| `DEVIR` | smallint |  | Devir |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`


## LG_XXX_FAREGNEWVALUE

Sabit kıymet yeni değer kayıtları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `DATE_` | datetime |  | Tarih |
| `NEWVALUE` | float |  | Yeni değer |
| `LINENO_` | smallint |  | Satır numarası |
| `ACCFLG` | smallint |  | Muhasebeleştirildi işareti * |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı |
| `REPORTRATE` | float |  | RD Kuru |
| `NEWREPORTNET` | float |  | Yeni değer (RD) |
| `DEPTABTYP` | smallint |  | Amortisman tablosu türü * |
| `LINEEXP` | varchar |  | Satır Açıklaması |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FAREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |


## LG_XXX_FAPRODNUMS

Sabit kıymetin aylık üretim miktarları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `YEAR_` | smallint |  | Yıl |
| `MONTH_` | smallint |  | Ay |
| `AMOUNT` | float |  | Miktar/tutar |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FAREGREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |

**İndeksler:** `FAREGREF` + `YEAR_` + `MONTH_`


## LG_XXX_GUARANTEELINE

Sabit kıymet garanti bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FAREF` | int |  | Sabit kıymet referansı |
| `GRNTDOCNO` | varchar |  | Garanti belgesi numarası |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `EXP` | varchar |  | Açıklama |
| `LINENO_` | smallint |  | Satır numarası |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FAREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |


## LG_XXX_MAINTANENCELINE

Sabit kıymet bakım kayıtları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MNTLOCTYPE` | smallint |  | Bakım yeri türü * |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `FAREF` | int |  | Sabit kıymet referansı |
| `DATE_` | datetime |  | Tarih |
| `AMOUNT` | float |  | Miktar/tutar |
| `TOTAL` | float |  | Toplam |
| `EXP` | varchar |  | Açıklama |
| `LINENO_` | smallint |  | Satır numarası |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `FAREF` | [`LG_XXX_FAREGIST`](#lg_xxx_faregist) | * |


## LG_XXX_MOBILEASSET

Mobil cihaz/hat kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TELNUMBER` | varchar |  | Telefon numarası |
| `DEFINITION_` | varchar |  | Açıklama |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `SPECODE` | varchar |  | Özel Kod |
| `SOURCETYPE` | smallint |  | Kaynak Tipi |


## LG_XXX_LEASINGREG

Leasing (finansal kiralama) kayıtları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `REGNR` | varchar |  | Kayıt numarası * |
| `DESCRIPTION` | varchar |  | Açıklama |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `DOCODE` | varchar |  | Belge Numarası |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı |
| `RIGHTSACCREF` | int |  | Haklar hesabı referansı * |
| `SDEBTCOSTACCREF` | int |  | Kısa vadeli borçlanma maliyeti hesabı referansı |
| `LDEBTCOSTACCREF` | int |  | Uzun vadeli borçlanma maliyeti hesabı referansı * |
| `SDEBTACCREF` | int |  | Kısa vadeli borç hesabı referansı |
| `LDEBTACCREF` | int |  | Uzun vadeli borç hesabı referansı * |
| `RIGHTSCNTRREF` | int |  | Haklar masraf merkezi referansı * |
| `SDEBTCOSTCNTRREF` | int |  | Kısa vadeli borçlanma maliyeti masraf merkezi referansı |
| `LDEBTCOSTCNTRREF` | int |  | Uzun vadeli borçlanma maliyeti masraf merkezi referansı * |
| `SDEBTCNTRREF` | int |  | Kısa vadeli borç masraf merkezi referansı |
| `LDEBTCNTRREF` | int |  | Uzun vadeli borç masraf merkezi referansı * |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |
| `RENTTYPE` | smallint |  | Kiralama türü * |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `INTACCREF` | int |  | Faiz hesabı referansı |
| `DEPACCREF` | int |  | Amortisman hesabı referansı * |
| `INTCNTRREF` | int |  | Faiz masraf merkezi referansı |
| `DEPCNTRREF` | int |  | Amortisman masraf merkezi referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `RIGHTSCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `SDEBTCOSTCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `LDEBTCOSTCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `SDEBTCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `LDEBTCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `INTCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `DEPCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `REGNR`


## LG_XXX_LEASINGREGLN

Leasing kaydına bağlı sabit kıymetler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `LEASINGREGREF` | int |  | Leasing kaydı referansı |
| `FIXASSETREF` | int |  | Sabit kıymet referansı |
| `AMOUNT` | float |  | Miktar/tutar |
| `UOMREF` | int |  | Birim referansı |
| `DESCRIPTION` | varchar |  | Açıklama |
| `LINENO_` | smallint |  | Satır numarası |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |

**İndeksler:** `LEASINGREGREF`; `FIXASSETREF`


## LG_XXX_LEASINGPAYMENTS

Leasing ödeme planları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHEREF` | int |  | Fiş referansı |
| `PAYMENTSTARTDATE` | datetime |  | Ödeme başlangıç tarihi |
| `INTRATE` | float |  | Faiz Oranı |
| `PAYMENTCOUNT` | smallint |  | Ödeme sayısı |
| `PAYMENTPERIOD` | smallint |  | Ödeme periyodu |
| `VATRATE` | float |  | KDV oranı |
| `CASHAMOUNT` | float |  | Nakit (İndirimli) |
| `INTERESTTYPE` | smallint |  | Faiz türü |
| `WFSTATUS` | int |  | İş akışı durumu |
| `LEASINGREF` | int |  | Leasing kaydı referansı |
| `PAYMENTENDDATE` | datetime |  | Ödeme bitiş tarihi |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `LEASINGREF` | [`LG_XXX_LEASINGREG`](#lg_xxx_leasingreg) | * |


## LG_XXX_LEASINGPAYMENTSLNS

Leasing ödeme planı satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHEREF` | int |  | Fiş referansı |
| `LINENR` | smallint |  | Satır numarası |
| `PAYMENTDATE` | datetime |  | Ödeme tarihi |
| `PAYMENTTOTAL` | float |  | Ödeme tutarı |
| `INTTOTAL` | float |  | Faiz tutarı |
| `MAINTOTAL` | float |  | Ana para tutarı * |
| `MAINREMAINED` | float |  | Kalan ana para * |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `BOSTATUS` | smallint |  | Ödeme satırı durumu * |
| `VATINPAYMENTTOTAL` | float |  | KDV dahil ödeme tutarı * |
| `PAYMENTTYPE` | smallint |  | Ödeme türü |
| `WFSTATUS` | int |  | İş akışı durumu |
| `BNACCREF` | int |  | Banka hesabı referansı |
| `LEASINGREF` | int |  | Leasing kaydı referansı |
| `TRANSTYPE` | smallint |  | Hareket türü |
| `PARENTREF` | int |  | Üst kayıt referansı |
| `BNFCHREF` | int |  | Banka Fişleri Referansı |
| `INTRATE` | float |  | Faiz Oranı |
| `NPVTODAYVAL` | float |  | Net bugünkü değer |
| `TENANCY` | float |  | Kira tutarı * |
| `RENTOBL` | float |  | Kira yükümlülüğü * |
| `DEPRECIATION` | float |  | Amortisman * |
| `PROFITLOSS` | float |  | Kâr/zarar * |
| `ACTACCREF` | int |  | Gerçekleşen muhasebe hesabı referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BNACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
| `LEASINGREF` | [`LG_XXX_LEASINGREG`](#lg_xxx_leasingreg) | * |
| `BNFCHREF` | [`LG_XXX_XX_BNFICHE`](10-banka.md#lg_xxx_xx_bnfiche) | * |
| `ACTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |


## L_FAREGEXPC

Sabit kıymet gider kodları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `RCODE` | varchar |  | Kod |
| `RDEF` | varchar |  | Açıklama |

**İndeksler:** `RCODE`


## L_FAREGTYPES

Sabit kıymet türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `RCODE` | varchar |  | Kod |
| `RDEF` | varchar |  | Açıklama |

**İndeksler:** `RCODE`
