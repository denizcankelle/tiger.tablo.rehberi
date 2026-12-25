# Cari Hesap Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_CLCARD`](#lg_xxx_clcard) | Cari hesap kartları (alıcı ve satıcılar) | 304 |
| [`LG_XXX_XX_CLFICHE`](#lg_xxx_xx_clfiche) | Cari hesap fişlerinin başlık bilgileri | 76 |
| [`LG_XXX_XX_CLFLINE`](#lg_xxx_xx_clfline) | Cari hesap hareketleri | 107 |
| [`LG_XXX_XX_CLTOTFIL`](#lg_xxx_xx_cltotfil) | Cari hesapların aylık borç/alacak toplamları | 9 |
| [`LG_XXX_XX_GNTOTCL`](#lg_xxx_xx_gntotcl) | Cari hesap genel toplamları | 7 |
| [`LG_XXX_XX_CLRNUMS`](#lg_xxx_xx_clrnums) | Cari hesap risk bilgileri ve toplamları | 72 |
| [`LG_XXX_CLINTEL`](#lg_xxx_clintel) | Cari hesap istihbarat bilgileri | 4 |
| [`LG_XXX_SHIPINFO`](#lg_xxx_shipinfo) | Cari hesabın sevkiyat adresleri | 65 |
| [`LG_XXX_TRGPAR`](#lg_xxx_trgpar) | Müşteri risk parametreleri | 12 |
| [`LG_XXX_XX_CLCOLLATRLRISK`](#lg_xxx_xx_clcollatrlrisk) | Cari hesabın teminat risk toplamları | 28 |
| [`LG_XXX_XX_CLBRANCHPAYPLANS`](#lg_xxx_xx_clbranchpayplans) | İşyeri bazında cari hesap ödeme planları | 18 |
| [`LG_XXX_XX_CLPARAMHEADER`](#lg_xxx_xx_clparamheader) | Cari hesap parametre başlıkları * | 22 |
| [`LG_XXX_XX_CLPARAMS`](#lg_xxx_xx_clparams) | Cari hesap parametreleri * | 9 |
| [`LG_XXX_XX_REMINDHIST`](#lg_xxx_xx_remindhist) | Cari hesaplara gönderilen ihtar geçmişi | 13 |
| [`LG_XXX_COMPANSEACC`](#lg_xxx_companseacc) | Mahsup hesabı eşleşmeleri * | 5 |

## LG_XXX_CLCARD

Cari hesap kartları (alıcı ve satıcılar)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACTIVE` | smallint |  | Durum (0: Kullanımda, 1: Kullanım dışı) |
| `CARDTYPE` | smallint |  | Kart tipi (1: Alıcı, 2: Satıcı, 3: Alıcı+Satıcı) |
| `CODE` | varchar | 17 | Cari Hesap Kodu |
| `DEFINITION_` | varchar | 51 | Cari Hesap Ünvanı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `ADDR1` | varchar | 51 | Adres İlk Satır |
| `ADDR2` | varchar | 51 | Adres İkinci Satır |
| `CITY` | varchar | 21 | Şehir Açıklaması |
| `COUNTRY` | varchar | 21 | Ülke Açıklaması |
| `POSTCODE` | varchar | 11 | Posta kodu |
| `TELNRS1` | varchar | 16 | Telefon Numarası 1 |
| `TELNRS2` | varchar | 16 | Telefon Numarası 2 |
| `FAXNR` | varchar | 16 | Faks Numarası |
| `TAXNR` | varchar | 16 | Vergi numarası |
| `TAXOFFICE` | varchar | 16 | Vergi dairesi |
| `INCHARGE` | varchar | 21 | İlgili |
| `DISCRATE` | float |  | İndirim yüzdesi |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı |
| `PAYMENTREF` | int |  | Ödeme Planı Referansı |
| `EMAILADDR` | varchar | 31 | E-Posta Adresi |
| `WEBADDR` | varchar | 41 | WEB adresi |
| `WARNMETHOD` | smallint |  | İhtar metodu |
| `WARNEMAILADDR` | varchar | 31 | E-Posta Adresi (İhtar) |
| `WARNFAXNR` | varchar | 16 | Faks Numarası |
| `CLANGUAGE` | smallint |  | Dil |
| `VATNR` | varchar | 33 | KDV numarası |
| `BLOCKED` | smallint |  | Bloke durumu. Kaynakta 0: evet, 1: hayır yazıyor; ters olabilir, doğrulayın |
| `BANKBRANCHS1` … `BANKBRANCHS7` | varchar | 17 | Banka Şubesi Numarası (7 alan) |
| `BANKACCOUNTS1` … `BANKACCOUNTS7` | varchar | 17 | Banka Hesabı Numarası (7 alan) |
| `DELIVERYMETHOD` | varchar | 13 | Teslimat Şekli |
| `DELIVERYFIRM` | varchar | 13 | Taşıyıcı |
| `CCURRENCY` | smallint |  | Döviz Türü |
| `TEXTINC` | smallint |  | Detay açıklama var (0: Hayır, 1: Evet) |
| `EDINO` | varchar | 25 | Veri Aktarım No |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `PAYMENTPROC` | smallint |  | Borç izleme (0: döviz (1; karma)) |
| `CRATEDIFFPROC` | smallint |  | Belirsiz |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `PPGROUPCODE` | varchar | 11 | Ödeme planı grup kodu |
| `PPGROUPREF` | int |  | Ödeme Planları Grup referansı |
| `TAXOFFCODE` | varchar | 17 | Vergi dairesi kodu |
| `TOWNCODE` | varchar | 13 | İlçe kodu |
| `TOWN` | varchar | 51 | İlçe açıklaması |
| `DISTRICTCODE` | varchar | 13 | Semt Kodu |
| `DISTRICT` | varchar | 51 | Semt Açıklaması |
| `CITYCODE` | varchar | 13 | Şehir Kodu |
| `COUNTRYCODE` | varchar | 13 | Ülke Kodu |
| `ORDSENDMETHOD` | smallint |  | Sipariş formu gönderim metodu |
| `ORDSENDEMAILADDR` | varchar | 31 | Sipariş formu gönderimi (e-mail adresi) |
| `ORDSENDFAXNR` | varchar | 16 | Sipariş formu gönderimi (faks numarası) |
| `DSPSENDMETHOD` | smallint |  | İrsaliye form gönderimi metodu |
| `DSPSENDEMAILADDR` | varchar | 31 | İrsaliye form gönderimi (e-mail adresi) |
| `DSPSENDFAXNR` | varchar | 16 | İrsaliye form gönderimi (faks numarası) |
| `INVSENDMETHOD` | smallint |  | Fatura Gönderim Metodu |
| `INVSENDEMAILADDR` | varchar | 31 | Fatura Gönderimi (E-Mail) |
| `INVSENDFAXNR` | varchar | 16 | Fatura Gönderimi (Faks) |
| `SUBSCRIBERSTAT` | smallint |  | Abone durumu |
| `SUBSCRIBEREXT` | varchar | 17 | Abone ek bilgi |
| `AUTOPAIDBANK` | varchar | 25 | Otomatik Ödeme Banka Kodu |
| `PAYMENTTYPE` | smallint |  | Ödeme türü |
| `LASTSENDREMLEV` | int |  | İhtar işlemleri seviyesi |
| `EXTACCESSFLAGS` | int |  | 1. E-iş ortamında erişilebilir 2. Satış noktalarında erişilebilir |
| `ORDSENDFORMAT` | smallint |  | Sipariş formu gönderim formatı |
| `DSPSENDFORMAT` | smallint |  | İrsaliye Formu Gönderim Formatı |
| `INVSENDFORMAT` | smallint |  | Fatura Gönderim Formatı |
| `REMSENDFORMAT` | smallint |  | İhtar formu gönderim formatı |
| `STORECREDITCARDNO` | varchar | 17 | Mağaza kredi kartı num. |
| `CLORDFREQ` | smallint |  | Sipariş sıklığı (gün) |
| `ORDDAY` | smallint |  | Sipariş Günleri |
| `LOGOID` | varchar | 25 | Logo ID |
| `LIDCONFIRMED` | smallint |  | Logo ID Onaylansın mı? (Evet / Hayır) |
| `EXPREGNO` | varchar | 25 | İhracat Birlik Plaka Numarası |
| `EXPDOCNO` | varchar | 25 | İhracat Belge Numarası |
| `EXPBUSTYPREF` | int |  | İhracat liman izni |
| `INVPRINTCNT` | smallint |  | Fatura Basım Sayısı |
| `PIECEORDINFLICT` | smallint |  | Parçalı sipariş teslimatı |
| `COLLECTINVOICING` | smallint |  | Toplu Faturalama |
| `EBUSDATASENDTYPE` | smallint |  | E-İş Veri Gönderim Bilgileri |
| `INISTATUSFLAGS` | int |  | Banka Fişi Ve Satış Faturaları İçin Öndeğer |
| `SLSORDERSTATUS` | smallint |  | Cari hesaptan LDX aracılığıyla gelen sipariş hareketlerinin içeriye hangi statüde alınacağını belirler. |
| `SLSORDERPRICE` | smallint |  | Cari hesaptan LDX aracılığıyla gelen sipariş hareketlerinin içeriye hangi statüde alınacağını belirler. |
| `LTRSENDMETHOD` | smallint |  | Mektup Yollama Metodu |
| `LTRSENDEMAILADDR` | varchar | 31 | E-Posta Adresi |
| `LTRSENDFAXNR` | varchar | 16 | Faks Numarası |
| `LTRSENDFORMAT` | smallint |  | Mektup Yollama Formatı |
| `IMAGEINC` | smallint |  | Resim |
| `CELLPHONE` | pstring |  | GSM Nr. |
| `SAMEITEMCODEUSE` | smallint |  | Aynı malzeme kodları kullanılacak |
| `STATECODE` | varchar | 13 | Eyalet Kodu |
| `STATENAME` | varchar | 41 | Eyalet İsmi |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı |
| `SPECODE2` | varchar |  | Özel kod 2 |
| `SPECODE3` | varchar |  | Özel kod 3 |
| `SPECODE4` | varchar |  | Özel kod 4 |
| `SPECODE5` | varchar |  | Özel kod 5 |
| `NAME` | varchar |  | Ad (şahıs şirketi) |
| `SURNAME` | varchar |  | Soyadı (şahıs şirketi) |
| `TCKNO` | varchar |  | T.C. kimlik numarası |
| `ISPERSCOMP` | smallint |  | Şahıs şirketi (0: hayır, 1: evet; evet ise vergi numarası yerine TCKNO kullanılır) |
| `ACCEPTEINV` | smallint |  | e-Fatura mükellefi (0: hayır, 1: evet) |
| `EMAILADDR2` | varchar |  | E-posta adresi 2 |
| `EMAILADDR3` | varchar |  | E-posta adresi 3 |
| `LONGITUDE` | varchar |  | Boylam |
| `LATITUTE` | varchar |  | Enlem (alan adı veritabanında da böyle yazılır) |
| `PARENTCLREF` | int |  | Ana cari hesap referansı |
| `TELCODES1` | varchar | 9 | Telefon alan kodu 1 |
| `TELCODES2` | varchar | 9 | Telefon alan kodu 2 |
| `FAXCODE` | varchar | 9 | Faks alan kodu |
| `PURCHBRWS` | smallint |  | Satınalmada kullanılır |
| `SALESBRWS` | smallint |  | Satış ve dağıtımda kullanılır |
| `IMPBRWS` | smallint |  | İthalatta kullanılır |
| `EXPBRWS` | smallint |  | İhracatta kullanılır |
| `FINBRWS` | smallint |  | Finansta kullanılır |
| `GRPFIRMNR` | smallint |  | Grup şirketi firma numarası |
| `OFFSENDMETHOD` | smallint |  | Teklif formu gönderim yöntemi |
| `OFFSENDEMAILADDR` | varchar | 251 | Teklif formu gönderimi e-posta adresi |
| `OFFSENDFAXNR` | varchar | 16 | Teklif formu gönderimi faks numarası |
| `OFFSENDFORMAT` | smallint |  | Teklif formu gönderim formatı |
| `BANKNAMES1` … `BANKNAMES7` | varchar | 51 | Banka adı (7 alan) |
| `BANKIBANS1` … `BANKIBANS7` | varchar | 51 | Banka hesabı IBAN numarası (7 alan) |
| `EXTSENDMETHOD` | smallint |  | Ekstre form gönderimi metodu |
| `EXTSENDEMAILADDR` | varchar | 251 | Ekstre form gönderimi (e-posta adresi) |
| `EXTSENDFAXNR` | varchar | 16 | Ekstre form gönderimi (faks numarası) |
| `EXTSENDFORMAT` | smallint |  | Ekstre formu gönderim formatı |
| `BANKBICS1` … `BANKBICS7` | varchar | 25 | Banka BIC kodu (7 alan) |
| `INCHARGE2` | varchar | 41 | İlgili kişi 2 |
| `INCHARGE3` | varchar | 41 | İlgili kişi 3 |
| `PROFILEID` | smallint |  | E-Fatura profili |
| `BANKBCURRENCY1` … `BANKBCURRENCY7` | varchar | 4 | Banka hesabı döviz türü (7 alan) |
| `SHIPBEGTIME1` | int |  | Sevkiyat başlangıç saati 1 |
| `SHIPBEGTIME2` | int |  | Sevkiyat başlangıç saati 2 |
| `SHIPBEGTIME3` | int |  | Sevkiyat başlangıç saati 3 |
| `SHIPENDTIME1` | int |  | Sevkiyat bitiş saati 1 |
| `SHIPENDTIME2` | int |  | Sevkiyat bitiş saati 2 |
| `SHIPENDTIME3` | int |  | Sevkiyat bitiş saati 3 |
| `DBSLIMIT1` … `DBSLIMIT7` | float |  | DBS limiti (7 alan) |
| `DBSTOTAL1` … `DBSTOTAL7` | float |  | DBS toplamı (7 alan) |
| `DBSBANKNO1` … `DBSBANKNO7` | smallint |  | DBS banka numarası (7 alan) |
| `DBSRISKCNTRL1` … `DBSRISKCNTRL7` | smallint |  | DBS risk kontrolü (7 alan) |
| `DBSBANKCURRENCY1` … `DBSBANKCURRENCY7` | smallint |  | DBS döviz türü (7 alan) |
| `BANKCORRPACC1` … `BANKCORRPACC7` | varchar | 51 | Banka muhabir hesabı (7 alan) |
| `BANKVOEN1` … `BANKVOEN7` | varchar | 51 | Banka VÖEN numarası (7 alan) |
| `DEFINITION2` | varchar | 201 | Cari hesap unvanı 2 |
| `TELEXTNUMS1` | varchar | 9 | Telefon dahili numarası 1 |
| `TELEXTNUMS2` | varchar | 9 | Telefon dahili numarası 2 |
| `FAXEXTNUM` | varchar | 9 | Faks dahili numarası |
| `FACEBOOKURL` | varchar | 121 | Facebook adresi |
| `TWITTERURL` | varchar | 121 | Twitter adresi |
| `APPLEID` | varchar | 121 | Apple kimliği |
| `SKYPEID` | varchar | 121 | Skype kimliği |
| `GLOBALID` | varchar | 51 | Global kimlik |
| `POSTLABELCODE` | varchar | 101 | E-Fatura posta kutusu etiketi |
| `SENDERLABELCODE` | varchar | 101 | E-Fatura gönderici birim etiketi |
| `DEFBNACCREF` | int |  | Varsayılan banka hesabı referansı |
| `PROJECTREF` | int |  | Proje referansı |
| `SENDMOD` | smallint |  | Gönderim şekli |
| `CURRATETYPE` | smallint |  | Kur türü |
| `INSTEADOFDESP` | smallint |  | İrsaliye yerine geçer |
| `FBSSENDMETHOD` | smallint |  | BS formu gönderimi metodu |
| `FBSSENDEMAILADDR` | varchar | 251 | BS formu gönderimi (e-posta adresi) |
| `FBSSENDFORMAT` | smallint |  | BS formu gönderim formatı |
| `FBSSENDFAXNR` | varchar | 16 | BS formu gönderimi (faks numarası) |
| `FBASENDMETHOD` | smallint |  | BA formu gönderimi metodu |
| `FBASENDEMAILADDR` | varchar | 251 | BA formu gönderimi (e-posta adresi) |
| `FBASENDFORMAT` | smallint |  | BA formu gönderim formatı |
| `FBASENDFAXNR` | varchar | 16 | BA formu gönderimi (faks numarası) |
| `SECTORMAINREF` | int |  | Ana sektör referansı |
| `SECTORSUBREF` | int |  | Alt sektör referansı |
| `EARCEMAILADDR1` | varchar | 251 | E-Arşiv e-posta adresi 1 |
| `EARCEMAILADDR2` | varchar | 251 | E-Arşiv e-posta adresi 2 |
| `EARCEMAILADDR3` | varchar | 251 | E-Arşiv e-posta adresi 3 |
| `FACTORYDIVNR` | smallint |  | Fabrika işyeri numarası |
| `FACTORYNR` | smallint |  | Fabrika numarası |
| `ACCEPTEDESP` | smallint |  | E-İrsaliye kullanıcısı |
| `PROFILEIDDESP` | smallint |  | E-İrsaliye profili |
| `POSTLABELCODEDESP` | varchar | 101 | E-İrsaliye posta kutusu etiketi |
| `SENDERLABELCODEDESP` | varchar | 101 | E-İrsaliye gönderici birim etiketi |
| `EXIMSENDEMAILADDR` | varchar | 251 | İthalat/ihracat form gönderimi (e-posta adresi) |
| `EXIMSENDMETHOD` | smallint |  | İthalat/ihracat form gönderimi metodu |
| `EXIMSENDFAXNR` | varchar | 16 | İthalat/ihracat form gönderimi (faks numarası) |
| `EXIMSENDFORMAT` | smallint |  | İthalat/ihracat formu gönderim formatı |
| `KVKKANONYDATE` | datetime |  | KVKK anonimleştirme tarihi |
| `KVKKBEGDATE` | datetime |  | KVKK izin başlangıç tarihi |
| `KVKKPERMSTATUS` | smallint |  | KVKK izin durumu |
| `KVKKENDDATE` | datetime |  | KVKK izin bitiş tarihi |
| `KVKKANONYSTATUS` | smallint |  | KVKK anonimleştirme durumu |
| `KVKKCANCELDATE` | datetime |  | KVKK izin iptal tarihi |
| `EXIMPAYTYPREF` | int |  | Dış ticaret ödeme şekli referansı |
| `EXIMCUSTOMREF` | int |  | Gümrük referansı |
| `EXIMFRGHTCLREF` | int |  | Nakliyeci cari hesap referansı |
| `DISPPRINTCNT` | smallint |  | İrsaliye basım sayısı |
| `ORDPRINTCNT` | smallint |  | Sipariş basım sayısı |
| `EXIMREGTYPREF` | int |  | Rejim türü referansı |
| `EXIMNTFYCLREF` | int |  | İhbar edilecek (notify) cari hesap referansı |
| `EXIMCNSLTCLREF` | int |  | Gümrük müşaviri cari hesap referansı |
| `INCHTELCODES2` | varchar | 9 | 2. ilgili kişi telefon alan kodu |
| `INCHTELCODES3` | varchar | 9 | 3. ilgili kişi telefon alan kodu |
| `INCHTELCODES1` | varchar | 9 | 1. ilgili kişi telefon alan kodu |
| `INCHTELNRS1` | varchar | 51 | 1. ilgili kişi telefon numarası |
| `INCHTELNRS2` | varchar | 51 | 2. ilgili kişi telefon numarası |
| `INCHTELNRS3` | varchar | 51 | 3. ilgili kişi telefon numarası |
| `INCHTELEXTNUMS3` | varchar | 9 | 3. ilgili kişi dahili telefon numarası |
| `INCHTELEXTNUMS1` | varchar | 9 | 1. ilgili kişi dahili telefon numarası |
| `INCHTELEXTNUMS2` | varchar | 9 | 2. ilgili kişi dahili telefon numarası |
| `INSTAGRAMURL` | varchar | 121 | Instagram adresi |
| `LINKEDINURL` | varchar | 121 | LinkedIn adresi |
| `WHATSAPPID` | varchar | 121 | WhatsApp kimliği |
| `COMMRECORDNO` | varchar | 33 | Ticaret sicil numarası |
| `MERSISNO` | varchar | 17 | MERSİS numarası |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`, `ORGLOGOID`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `PPGROUPREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

**İndeksler:** `CODE` (tekil); `DEFINITION_` + `LOGICALREF`; `ACTIVE` + `CODE`; `ACTIVE` + `DEFINITION_` + `LOGICALREF`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`; `EDINO` + `LOGICALREF`


## LG_XXX_XX_CLFICHE

Cari hesap fişlerinin başlık bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar | 9 | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `TRCODE` | smallint |  | Hareket türü (1: Nakit tahsilat, 2: Borç ödeme, 3: Borç dekontu, 4: Alacak dekontu, 5: Virman fişi, 6: Kur farkı fişi, 12: Özel fiş, 14: Açılış fişi, 41: Verilen vade farkı faturası, 42: Alınan vade farkı faturası) |
| `SPECCODE` | varchar | 11 | Özel Kod (yeni sürümde `SPECODE`) |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm (yeni sürümde `DEPARMENT`) |
| `GENEXP1` | varchar | 51 | Açıklama |
| `GENEXP2` | varchar | 51 | Açıklama |
| `GENEXP3` | varchar | 51 | Açıklama |
| `GENEXP4` | varchar | 51 | Açıklama |
| `DEBIT` | float |  | Borç (yeni sürümde `DEBITTOT`) |
| `CREDIT` | float |  | Alacak (yeni sürümde `CREDITTOT`) |
| `REPDEBIT` | float |  | Borç (RD) |
| `REPCREDIT` | float |  | Alacak (RD) |
| `ACCOUNTED` | smallint |  | Muhasebeleşti mi? |
| `INVOREF` | int |  | Cari Hesap Hareketi referansı |
| `CASHACCREF` | int |  | Kasa muhasebe hesabı referansı |
| `CASHCENREF` | int |  | Kasa masraf merkezi referansı |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `CANCELLED` | smallint |  | İptal edilmiş (0: Hayır 1: Evet) |
| `CANCELLEDACC` | smallint |  | Muhasebeleştirme iptal (0: Hayır 1: Evet) |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `TIME` | int |  | Zaman (yeni sürümde `FTIME`) |
| `CLCARDREF` | int |  | Müşteri Kartı referansı |
| `BANKACCREF` | int |  | Banka Hesabı referansı |
| `BNACCREF` | int |  | Muhasebe hesabı referansı |
| `BNCENTERREF` | int |  | Masraf merkezi referansı |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `POSCOMMACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `POSCOMMCENREF` | int |  | Masraf Merkezi Referansı |
| `POINTCOMMACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `POINTCOMMCENREF` | int |  | Masraf Merkezi Referansı |
| `PROJECTREF` | int |  | Proje Referansı |
| `GENEXP5` | varchar | 51 | Genel açıklama 5 |
| `GENEXP6` | varchar | 51 | Genel açıklama 6 |
| `STATUS` | smallint |  | Durum |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler |
| `GRPFIRMTRANS` | smallint |  | Grup şirketleri arası işlem |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `POSTERMINALNR` | int |  | POS terminal numarası |
| `POSTERMINALNUM` | varchar | 31 | POS terminal numarası |
| `APPROVE` | smallint |  | Onay durumu |
| `APPROVEDATE` | datetime |  | Onay tarihi |
| `SALESMANREF` | int |  | Satış elemanı referansı |
| `CSTRANSREF` | int |  | Çek/senet hareketi referansı |
| `DOCDATE` | datetime |  | Belge tarihi |
| `DEVIR` | smallint |  | Devir |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |
| `EINVOICE` | smallint |  | E-Fatura |
| `HOUR_` | smallint |  | Saat |
| `MINUTE_` | smallint |  | Dakika |
| `DEDUCTCODE` | varchar | 11 | Tevkifat kodu |
| `ELECTDOC` | smallint |  | Elektronik belge |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREATEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREADEDDATE`, `RECSTATUS`, `ORGLOGOID`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOREF` | [`LG_XXX_XX_CLFLINE`](#lg_xxx_xx_clfline) |  |
| `CASHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CASHCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
| `BNACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `POSCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `POINTCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `CSTRANSREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | * |

**İndeksler:** `TRCODE` + `FICHENO`; `DATE_` + `TRCODE` + `FICHENO`; `ACCFICHEREF`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_XX_CLFLINE

Cari hesap hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `CLACCREF` | int |  | Cari Hesap Muhasebe Hesabı referansı |
| `CLCENTERREF` | int |  | Cari Hesap Masraf Merkezi referansı |
| `CASHCENTERREF` | int |  | Kasa masraf merkezi referansı |
| `CASHACCOUNTREF` | int |  | Kasa muhasebe hesabı referansı |
| `VIRMANREF` | int |  | Virman satırı referansı |
| `SOURCEFREF` | int |  | Tanımlanmış modülde fiş referansı |
| `DATE_` | datetime |  | Tarih |
| `DEPARTMENT` | smallint |  | Bölüm |
| `BRANCH` | smallint |  | İşyeri |
| `MODULENR` | smallint |  | Modül numarası (4: Fatura, 5: Cari Hesap, 6: çek/senet, 7: banka 10: kasa) |
| `TRCODE` | smallint |  | Hareket türü (01: Nakit tahsilat, 02: Nakit ödeme, 03: Borç dekontu, 04: Alacak dekontu, 05: Virman İşlemi, 06: Kur farkı işlemi, 12: Özel işlem, 20: Gelen havaleler, 21: Gönderilen havaleler, 31: Mal alım fat., 32: Perakende satış iade fat. 33: Toptan satış iade fat., 34: Alınan hizmet fat., 35: Alınan proforma fat., 36: Alım iade fat., 37: Perakende satış fat., 38: Toptan satış fat., 39: Verilen hizmet faturası, 40: Verilen proforma fat., 41: Verilen vade farkı fat., 42: Alınan Vade farkı fat., 43: Alınan fiyat farkı fat., 44: Verilen fiyat farkı fat., 56: Müstahsil makbuzu, 61: Çek girişi, 62: Senet girişi, 63: Çek çıkış cari hesaba, 64: Senet çıkış cari hesaba) |
| `LINENR` | smallint |  | Hareket türü: virman |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `TRANNO` | varchar | 9 | Hareket numarası |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `LINEEXP` | varchar | 51 | Hareket açıklaması |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi |
| `SIGN` | smallint |  | Borç-alacak işareti (0: Borç,1: Alacak) |
| `AMOUNT` | float |  | Tutar |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `TRNET` | float |  | İşlem dövizi tutarı |
| `REPORTRATE` | float |  | RD Kuru |
| `REPORTNET` | float |  | RD Tutarı |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `TRGFLAG` | smallint |  | Trigger işareti (0: Trigger kullanılacak; 1: Trigger kullanılmayacak) |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) |
| `ONLYONEPAYLINE` | smallint |  | Tek satırlı ödeme planı |
| `DISCFLAG` | smallint |  | İndirim Satırı İşareti |
| `DISCRATE` | float |  | İndirim Oranı |
| `VATRATE` | float |  | KDV oranı |
| `CASHAMOUNT` | float |  | Nakit (İndirimli) |
| `DISCACCREF` | int |  | İndirim Genel Muhasebe Hesabı referansı |
| `DISCCENREF` | int |  | İndirim Masraf Merkezi referansı |
| `VATRACCREF` | int |  | KDV muhasebe hesabı referansı |
| `VATRCENREF` | int |  | KDV masraf merkezi referansı |
| `PAYMENTREF` | int |  | Ödeme Planı Referansı |
| `VATAMOUNT` | float |  | KDV tutarı |
| `INFIDX` | float |  | Enflasyon Endeksi |
| `POSCOMMACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `POSCOMMCENREF` | int |  | Masraf Merkezi Referansı |
| `POINTCOMMACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `POINTCOMMCENREF` | int |  | Masraf Merkezi Referansı |
| `CHEQINFO` | varchar | 121 | Çek Bilgisi |
| `CREDITCNO` | varchar | 25 | Açıklama 2 |
| `CLPRJREF` | int |  | Proje Referansı |
| `STATUS` | smallint |  | Durum |
| `EXIMFILEREF` | int |  | İthalat/ihracat dosyası referansı |
| `MONTH_` | smallint |  | Ay |
| `YEAR_` | smallint |  | Yıl |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler |
| `GRPFIRMTRANS` | smallint |  | Grup şirketleri arası işlem |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `APPROVENUM` | varchar | 17 | Onay numarası |
| `SALESMANREF` | int |  | Satış elemanı referansı |
| `BANKACCREF` | int |  | Banka hesabı referansı |
| `BNACCREF` | int |  | Banka muhasebe hesabı referansı |
| `BNCENTERREF` | int |  | Banka masraf merkezi referansı |
| `DOCDATE` | datetime |  | Belge tarihi |
| `INSTALREF` | int |  | Taksit referansı |
| `DEVIR` | smallint |  | Devir |
| `FTIME` | int |  | Fiş saati |
| `OFFERREF` | int |  | Teklif referansı |
| `EMFLINEREF` | int |  | Muhasebe fişi satırı referansı |
| `FROMEXCHDIFF` | smallint |  | Kur farkı işleminden oluşturuldu |
| `CANDEDUCT` | smallint |  | Tevkifat uygulanabilir |
| `DEDUCTIONPART1` | smallint |  | Tevkifat oranı (pay) |
| `DEDUCTIONPART2` | smallint |  | Tevkifat oranı (payda) |
| `UNDERDEDUCTLIMIT` | smallint |  | Tevkifat limitinin altında |
| `VATDEDUCTRATE` | float |  | KDV tevkifat oranı |
| `VATDEDUCTACCREF` | int |  | Tevkifat KDV muhasebe hesabı referansı |
| `VATDEDUCTCENREF` | int |  | Tevkifat KDV masraf merkezi referansı |
| `PAIDINCASH` | smallint |  | Ödenmiş |
| `BRUTAMOUNT` | float |  | Brüt tutar |
| `NETAMOUNT` | float |  | Net tutar |
| `BRUTAMOUNTTR` | float |  | Brüt tutar (işlem dövizi) |
| `NETAMOUNTTR` | float |  | İşlem dövizi cinsinden net tutar |
| `BRUTAMOUNTREP` | float |  | Brüt tutar (raporlama dövizi) |
| `NETAMOUNTREP` | float |  | Raporlama dövizi cinsinden net tutar |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |
| `AFFECTCOST` | smallint |  | Maliyeti etkiler |
| `EXIMFILECODECLF` | varchar | 25 | İthalat/ihracat dosya kodu |
| `SPECODE2` | varchar | 41 | Özel kod 2 |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREATEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `CAPIBLOCK_CREADEDDATE`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `ORGLOGOID`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SOURCEFREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | `TRCODE=3 AND MODULENR=61` |
| `SOURCEFREF` | [`LG_XXX_XX_CLFICHE`](#lg_xxx_xx_clfiche) | `(TRCODE=01, 02, 03, 04, 05,06,12,14) AND MODULENR=5` |
| `SOURCEFREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | `(TRCODE=31,32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44,56) AND MODULENR=4` |
| `CLACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CLCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CASHCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CASHACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |
| `SOURCEFREF` | [`LG_XXX_XX_BNFLINE`](10-banka.md#lg_xxx_xx_bnfline) | `(TRCODE = 20 , 21)  MODULENR = 7` |
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `DISCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `DISCCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `VATRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATRCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `VIRMANREF` | [`LG_XXX_XX_CLFLINE`](#lg_xxx_xx_clfline) |  |
| `SOURCEFREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) | `MODULENR=10` |
| `POSCOMMACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `POINTCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `POINTCOMMACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CLPRJREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `POSCOMMCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `BANKACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
| `BNACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `EMFLINEREF` | [`LG_XXX_XX_EMFLINE`](13-muhasebe.md#lg_xxx_xx_emfline) | * |
| `VATDEDUCTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATDEDUCTCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `TRCODE` + `TRANNO` + `LINENR`; `DATE_` + `TRCODE` + `TRANNO`; `CLIENTREF` + `DATE_` + `MODULENR` + `TRCODE`; `MODULENR` + `SOURCEFREF`; `ACCFICHEREF`; `SOURCEFREF` + `LINENR`


## LG_XXX_XX_CLTOTFIL

Cari hesapların aylık borç/alacak toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Müşteri Kartı referansı |
| `TOTTYP` | smallint |  | Cari Hesap Toplam Türü |
| `MONTH_` | smallint |  | Ay |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `YEAR_` | smallint |  | Yıl |
| `BRANCH` | smallint |  | İşyeri numarası |
| `DEPARTMENT` | smallint |  | Bölüm numarası |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

**İndeksler:** `CARDREF` + `TOTTYP` + `MONTH_`


## LG_XXX_XX_GNTOTCL

Cari hesap genel toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Müşteri Kartı referansı |
| `TOTTYP` | smallint |  | Cari Hesap Toplam Türü |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |

**İndeksler:** `CARDREF` + `TOTTYP` + `BRANCH` + `DEPARTMENT`


## LG_XXX_XX_CLRNUMS

Cari hesap risk bilgileri ve toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CLCARDREF` | int |  | Cari Hesap referansı |
| `RISKTYPE` | smallint |  | Risk Türü |
| `RISKOVER` | smallint |  | Risk Kontrolü |
| `PS` | float |  | Protestolu Senetler |
| `KC` | float |  | Karşılıksız Çekler |
| `RISKTOTAL` | float |  | Risk Toplamı |
| `DESPRISKTOTAL` | float |  | İrsaliye Risk Toplamı |
| `RISKLIMIT` | float |  | Risk Limiti |
| `RISKBALANCED` | float |  | Sevkedilen (Ayarlanan) Risk |
| `CEKRISKFACTOR` | float |  | Çek Risk Faktörü |
| `SENETRISKFACTOR` | float |  | Senet risk faktörü |
| `CEK0_DEBIT` | float |  | Çek (Borç) |
| `CEK0_CREDIT` | float |  | Çek (Alacak) |
| `CEK1_DEBIT` | float |  | Çek (Borç) |
| `CEK1_CREDIT` | float |  | Çek (Alacak) |
| `SENET0_DEBIT` | float |  | Senet - Borç |
| `SENET0_CREDIT` | float |  | Senet - Alacak |
| `SENET1_DEBIT` | float |  | Senet - Borç |
| `SENET1_CREDIT` | float |  | Senet - Alacak |
| `CEKCURR0_DEBIT` | float |  | Çek (Borç) |
| `CEKCURR0_CREDIT` | float |  | Çek (Alacak) |
| `CEKCURR1_DEBIT` | float |  | Çek (Borç) |
| `CEKCURR1_CREDIT` | float |  | Çek (Alacak) |
| `SENETCURR0_DEBIT` | float |  | Senet - Borç |
| `SENETCURR0_CREDIT` | float |  | Senet - Alacak |
| `SENETCURR1_DEBIT` | float |  | Senet - Borç |
| `SENETCURR1_CREDIT` | float |  | Senet - Alacak |
| `ORDRISKOVER` | smallint |  | Sipariş risk aşımı |
| `DESPRISKOVER` | smallint |  | İrsaliye risk aşımı |
| `USEREPRISK` | smallint |  | Risk takibinde kullanılacak |
| `REPRISKTOTAL` | float |  | RD risk toplamı |
| `REPDESPRISKTOTAL` | float |  | RD irsaliye risk toplamı |
| `REPRISKLIMIT` | float |  | RD risk limiti |
| `REPRISKBALANCED` | float |  | RD ayarlanmış risk |
| `REPPS` | float |  | RD protestolu senetler |
| `REPKC` | float |  | RD karşılıksız çekler |
| `ORDRISKTOTAL` | float |  | Sipariş risk toplamı |
| `ORDRISKTOTALSUGG` | float |  | Sipariş risk limiti (öneri) |
| `REPORDRISKTOTAL` | float |  | RD sipariş risk toplamı |
| `REPORDRISKTOTALSUGG` | float |  | RD sipariş risk toplamı (öneri) |
| `CSTCEKRISKFACTOR` | float |  | Müşteri çekleri risk faktörü |
| `CSTSENETRISKFACTOR` | float |  | Müşteri senetleri risk faktörü |
| `ACCRISKOVER` | smallint |  | Hesap riski limiti aşımında yapılacak işlem |
| `CSTCSRISKOVER` | smallint |  | Müşteri çek/senetleri risk limiti aşıldığında yapılacak işlem |
| `MYCSRISKOVER` | smallint |  | Kendi çek/senetlerimiz risk limiti aşıldığında yapılacak işlem |
| `ACCRISKTOTAL` | float |  | Hesap riski toplamı |
| `REPACCRISKTOTAL` | float |  | Açık hesap risk toplamı (raporlama dövizi) |
| `CSTCSRISKTOTAL` | float |  | Müşteri çek/senet risk toplamı |
| `REPCSTCSRISKTOTAL` | float |  | Müşteri çek/senet risk toplamı (raporlama dövizi) |
| `MYCSRISKTOTAL` | float |  | Kendi çek/senetlerimiz risk toplamı |
| `REPMYCSRISKTOTAL` | float |  | Kendi çek/senet risk toplamı (raporlama dövizi) |
| `ACCRISKLIMIT` | float |  | Hesap riski limiti |
| `REPACCRISKLIMIT` | float |  | Açık hesap risk limiti (raporlama dövizi) |
| `CSTCSRISKLIMIT` | float |  | Müşteri çek/senet risk limiti |
| `REPCSTCSRISKLIMIT` | float |  | Müşteri çek/senet risk limiti (raporlama dövizi) |
| `MYCSRISKLIMIT` | float |  | Kendi çek/senetlerimiz risk limiti |
| `REPMYCSRISKLIMIT` | float |  | Kendi çek/senet risk limiti (raporlama dövizi) |
| `DESPRISKLIMIT` | float |  | İrsaliye risk limiti |
| `REPDESPRISKLIMIT` | float |  | İrsaliye risk limiti (raporlama dövizi) |
| `ORDRISKLIMIT` | float |  | Sipariş risk limiti |
| `REPORDRISKLIMIT` | float |  | Sipariş risk limiti (raporlama dövizi) |
| `ORDRISKLIMITSUGG` | float |  | Öneri siparişler risk limiti |
| `REPORDRISKLIMITSUGG` | float |  | Öneri siparişler risk limiti (raporlama dövizi) |
| `ORDRISKOVERSUGG` | smallint |  | Öneri siparişler risk limiti aşıldığında yapılacak işlem |
| `CSTCSCIRORISKOVER` | smallint |  | Ciro edilen müşteri çek/senetleri risk limiti aşıldığında yapılacak işlem |
| `CSTCIROCEKRISKFAC` | float |  | Ciro edilen müşteri çekleri risk faktörü |
| `CSTCIROSENETRISKFAC` | float |  | Ciro edilen müşteri senetleri risk faktörü |
| `CSTCSCIRORISKLIMIT` | float |  | Ciro edilen müşteri çek/senet risk limiti |
| `REPCSTCSCIRORISKLIM` | float |  | Ciro edilen müşteri çek/senet risk limiti (raporlama dövizi) |
| `CSTCSCIRORISKTOTAL` | float |  | Ciro edilen müşteri çek/senet risk toplamı |
| `REPCSTCSCIRORISKTOT` | float |  | Ciro edilen müşteri çek/senet risk toplamı (raporlama dövizi) |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

**İndeksler:** `CLCARDREF`


## LG_XXX_CLINTEL

Cari hesap istihbarat bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `LINENUM` | smallint |  | Satır Numarası |
| `INTELLINE` | varchar | 51 | İstihbarat Bilgileri Satırı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

**İndeksler:** `CLIENTREF` + `LINENUM`


## LG_XXX_SHIPINFO

Cari hesabın sevkiyat adresleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `CODE` | varchar | 25 | Kod |
| `NAME` | varchar | 51 | Açıklama |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `ADDR1` | varchar | 51 | Adres İlk Satır |
| `ADDR2` | varchar | 51 | Adres İkinci Satır |
| `CITY` | varchar | 21 | Şehir Açıklaması |
| `COUNTRY` | varchar | 21 | Ülke Açıklaması |
| `POSTCODE` | varchar | 11 | Posta kodu |
| `TELNRS1` | varchar | 16 | Telefon Numarası 1 |
| `TELNRS2` | varchar | 16 | Telefon Numarası 2 |
| `FAXNR` | varchar | 16 | Faks Numarası |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `VATNR` | varchar | 33 | KDV numarası |
| `TAXNR` | varchar | 16 | Vergi numarası |
| `TAXOFFICE` | varchar | 16 | Vergi dairesi |
| `TOWNCODE` | varchar | 13 | İlçe kodu |
| `TOWN` | varchar | 51 | İlçe açıklaması |
| `DISTRICTCODE` | varchar | 13 | Semt Kodu |
| `DISTRICT` | varchar | 51 | Semt Açıklaması |
| `CITYCODE` | varchar | 13 | Şehir Kodu |
| `COUNTRYCODE` | varchar | 13 | Ülke Kodu |
| `ACTIVE` | smallint |  | Kullanım durumu |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `EMAILADDR` | varchar |  | E-Posta Adresi |
| `INCHANGE` | varchar |  | İlgili kişi |
| `TELCODES1` | varchar |  | Telefon alan kodu 1 |
| `TELCODES2` | varchar |  | Telefon alan kodu 2 |
| `FAXCODE` | varchar |  | Faks alan kodu |
| `LONGITUDE` | varchar |  | Boylam |
| `LATITUTE` | varchar |  | Enlem |
| `CITYID` | varchar |  | Şehir kimliği * |
| `TOWNID` | varchar |  | İlçe kimliği * |
| `SHIPBEGTIME1` | int |  | Sevkiyat başlangıç saati 1 |
| `SHIPBEGTIME2` | int |  | Sevkiyat başlangıç saati 2 |
| `SHIPBEGTIME3` | int |  | Sevkiyat başlangıç saati 3 |
| `SHIPENDTIME1` | int |  | Sevkiyat bitiş saati 1 |
| `SHIPENDTIME2` | int |  | Sevkiyat bitiş saati 2 |
| `SHIPENDTIME3` | int |  | Sevkiyat bitiş saati 3 |
| `POSTLABELCODE` | varchar |  | Posta kutusu etiketi (PK) |
| `SENDERLABELCODE` | varchar |  | Gönderici birim etiketi (GB) |
| `TITLE` | varchar |  | Unvan/başlık |
| `DEFAULTFLG` | smallint |  | Öndeğer |
| `POSTCODELEDESP` | varchar |  | e-İrsaliye posta kutusu etiketi |
| `SENDERCODELEDESP` | varchar |  | e-İrsaliye gönderici birim etiketi |
| `ISPERSCOMP` | smallint |  | Şahıs şirketi |
| `TCKNO` | varchar |  | T.C. kimlik numarası |
| `SNAME` | varchar |  | Şahıs adı |
| `SSURNAME` | varchar |  | Şahıs soyadı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |

**İndeksler:** `CLIENTREF` + `CODE`; `CLIENTREF` + `NAME`; `CLIENTREF` + `ACTIVE` + `CODE`; `CLIENTREF` + `ACTIVE` + `NAME`


## LG_XXX_TRGPAR

Müşteri risk parametreleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `RISKTYPE` | smallint |  | Risk Toplamı (Bakiye - İrsaliye) |
| `RISKOVER` | smallint |  | Müşteri Genel Risk Limiti Aşıldığında Uyar |
| `ORDRISKOVER` | smallint |  | Müşteri Siparişi Risk Limiti Aşıldığında Uyar |
| `DESPRISKOVER` | smallint |  | Müşteri İrsaliyesi Risk Limiti Aşıldığında Uyar |
| `USEREPRISK` | smallint |  | Risk İzleme (Yerel Para Birimi veya RD) |
| `PRETURNEFFECTORDER` | smallint |  | İade hareketi siparişi etkileyecek (satınalma) |
| `SRETURNEFFECTORDER` | smallint |  | İade hareketi siparişi etkileyecek (satış) |
| `FIRMREPCURR` | smallint |  | Firma raporlama dövizi |
| `ACCRISKOVER` | smallint |  | Hesap riski limiti aşımında yapılacak işlem |
| `MYCSRISKOVER` | smallint |  | Kendi çek/senetlerimiz risk limiti aşıldığında yapılacak işlem |
| `ORDRISKOVERSUGG` | smallint |  | Öneri siparişler risk limiti aşıldığında yapılacak işlem |


## LG_XXX_XX_CLCOLLATRLRISK

Cari hesabın teminat risk toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CLCARDREF` | int |  | Cari hesap referansı |
| `RISKTYPE` | smallint |  | Risk Toplamı (Bakiye - İrsaliye) |
| `RISKOVER` | smallint |  | Müşteri Genel Risk Limiti Aşıldığında Uyar |
| `ORDRISKOVER` | smallint |  | Müşteri Siparişi Risk Limiti Aşıldığında Uyar |
| `DESPRISKOVER` | smallint |  | Müşteri İrsaliyesi Risk Limiti Aşıldığında Uyar |
| `USEREPRISK` | smallint |  | Risk İzleme (Yerel Para Birimi veya RD) |
| `PCOLLATRLTOTAL` | float |  | Alınan teminat toplamı * |
| `REPPCOLLATRLTOTAL` | float |  | Alınan teminat toplamı (RD) * |
| `SCOLLATRLTOTAL` | float |  | Verilen teminat toplamı * |
| `REPSCOLLATRLTOTAL` | float |  | Verilen teminat toplamı (RD) * |
| `RISKTOTAL` | float |  | Risk Toplamı |
| `REPRISKTOTAL` | float |  | RD risk toplamı |
| `DESPRISKTOTAL` | float |  | İrsaliye Risk Toplamı |
| `REPDESPRISKTOTAL` | float |  | RD irsaliye risk toplamı |
| `RISKLIMIT` | float |  | Risk Limiti |
| `REPRISKLIMIT` | float |  | RD risk limiti |
| `RISKBALANCED` | float |  | Sevkedilen (Ayarlanan) Risk |
| `REPRISKBALANCED` | float |  | RD ayarlanmış risk |
| `ORDRISKTOTAL` | float |  | Sipariş risk toplamı |
| `REPORDRISKTOTAL` | float |  | RD sipariş risk toplamı |
| `ORDRISKTOTALSUGG` | float |  | Sipariş risk toplamı (öneri) |
| `REPORDRISKTOTALSUGG` | float |  | RD sipariş risk toplamı (öneri) |
| `RISKFACTOR` | float |  | Risk katsayısı |
| `SEPARATECSRISKTOTAL` | smallint |  | Çek/senet riskini ayrı izle * |
| `CSRISKOVER` | smallint |  | Çek/senet risk limiti aşımı * |
| `CSRISKTOTAL` | float |  | Çek/senet risk toplamı * |
| `REPCSRISKTOTAL` | float |  | Çek/senet risk toplamı (RD) |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) | * |

**İndeksler:** `CLCARDREF`


## LG_XXX_XX_CLBRANCHPAYPLANS

İşyeri bazında cari hesap ödeme planları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CLCARDREF` | int |  | Cari hesap referansı |
| `BRANCH` | smallint |  | İşyeri |
| `PAYPREF` | int |  | Ödeme planı referansı |
| `PROJREF` | int |  | Proje referansı |
| `FCTYPE1` … `FCTYPE13` | smallint |  | Fiş türü * (13 alan) |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLCARDREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) | * |


## LG_XXX_XX_CLPARAMHEADER

Cari hesap parametre başlıkları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CLLOGOID` | varchar |  | Cari hesabın Logo ID bilgisi * |
| `ISDEFAULT` | smallint |  | Öndeğer |
| `INACTIVE` | smallint |  | Kullanım dışı |
| `GROUPED` | smallint |  | Gruplanmış * |
| `GROUPTYPE` | smallint |  | Grup türü * |
| `BCINITIALIZED` | smallint |  | Barkod ayarı yapıldı * |
| `BCBARCODETYPE` | smallint |  | Barkod türü |
| `BCCODE128SUBSET` | smallint |  | Code 128 barkod alt kümesi |
| `BCROTATION` | smallint |  | Barkod döndürme açısı |
| `BCSHOWCODE` | smallint |  | Barkod kodunu göster |
| `BCBARWIDTH` | smallint |  | Barkod çubuk genişliği |
| `BCBACKCOLOR` | int |  | Barkod arka plan rengi |
| `BCBARCOLOR` | int |  | Barkod çubuk rengi |
| `BCFONTCOLOR` | int |  | Barkod yazı rengi |
| `CARDTYPE` | smallint |  | Kart Türü |
| `BCINITIALIZEDEA` | smallint |  | Barkod ayarı yapıldı (e-Arşiv) * |
| `BCINITIALIZEDDE` | smallint |  | Barkod ayarı yapıldı (e-İrsaliye) * |
| `BCINITIALIZEDQR` | smallint |  | Karekod ayarı yapıldı * |
| `BCINITIALIZEDQRMM` | smallint |  | Karekod ayarı yapıldı (e-Müstahsil makbuzu) * |
| `BCINITIALIZEDQREI` | smallint |  | Karekod ayarı yapıldı (e-Fatura) * |
| `BCINITIALIZEDQREA` | smallint |  | Karekod ayarı yapıldı (e-Arşiv) * |

**İndeksler:** `CLLOGOID` + `GROUPED`; `ISDEFAULT`


## LG_XXX_XX_CLPARAMS

Cari hesap parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CLREF` | int |  | Cari hesap referansı |
| `HEADERREF` | int |  | Başlık referansı |
| `PARAMTYPE` | smallint |  | Parametre türü * |
| `PARAMNR` | smallint |  | Parametre numarası * |
| `PARAMVAL1` | int |  | Parametre değeri 1 * |
| `PARAMSTR1` | varchar |  | Parametre metni 1 * |
| `PARAMSTR2` | varchar |  | Parametre metni 2 * |
| `USERNR` | smallint |  | Kullanıcı numarası |

**İndeksler:** `CLREF` + `HEADERREF`


## LG_XXX_XX_REMINDHIST

Cari hesaplara gönderilen ihtar geçmişi

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `SENTDATE` | datetime |  | İhtar gönderim tarihi |
| `REMLEVEL` | smallint |  | İhtar gönderim seviyesi |
| `DEBIT` | float |  | Cari Hesap Borç |
| `CREDIT` | float |  | Cari Hesap Alacak |
| `PAYTRANSDATE` | datetime |  | Ödeme hareket günü |
| `PAYTRANSTOTAL` | float |  | Ödeme hareket toplamı |
| `FICHEREF` | int |  | Malzeme Fişleri Referansı |
| `PAYTRANSREF` | int |  | Ödeme / Tahsilat hareket referansı |
| `PAYPLANREF` | int |  | Ödeme Planları referansı |
| `PAYTRCURR` | smallint |  | Ödeme döviz türü |
| `CANCELLED` | smallint |  | İptal Edilmiş |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](#lg_xxx_clcard) |  |
| `FICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) |  |
| `PAYTRANSREF` | [`LG_XXX_XX_PAYTRANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_xx_paytrans) |  |
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |

**İndeksler:** `CLIENTREF`


## LG_XXX_COMPANSEACC

Mahsup hesabı eşleşmeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Hesap Kartı referansı |
| `ACCOUNTREF` | int |  | Karşı Hesap referansı |
| `TRNTYPE` | smallint |  | Hareket türü |
| `MIRRORACC` | smallint |  | Karşı hesap (0: Hayır; 1: Evet) |

**İndeksler:** `CARDREF`; `ACCOUNTREF`
