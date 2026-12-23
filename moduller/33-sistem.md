# Sistem ve Yönetim Modülü

[← Ana sayfa](../README.md) · 68 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`L_CAPIFIRM`](#l_capifirm) | Firmalar | 232 |
| [`L_CAPIPERIOD`](#l_capiperiod) | Mali dönemler | 12 |
| [`L_CAPIDIV`](#l_capidiv) | İşyerleri | 122 |
| [`L_CAPIDEPT`](#l_capidept) | Bölümler | 9 |
| [`L_CAPIFACTORY`](#l_capifactory) | Fabrikalar | 9 |
| [`L_CAPIFACTDIV`](#l_capifactdiv) | Fabrika bölümleri * | 11 |
| [`L_CAPIWHOUSE`](#l_capiwhouse) | Ambarlar | 34 |
| [`L_CAPIUNIT`](#l_capiunit) | Birimler (organizasyon) * | 9 |
| [`L_CAPIUSER`](#l_capiuser) | Kullanıcılar | 175 |
| [`L_CAPIGROUP`](#l_capigroup) | Kullanıcı grupları * | 4 |
| [`L_CAPIROLE`](#l_capirole) | Kullanıcı rolleri | 4 |
| [`L_CAPIROLEOBJ`](#l_capiroleobj) | Rollere bağlı nesneler * | 6 |
| [`L_CAPIROLETASK`](#l_capiroletask) | Rollere bağlı görevler * | 3 |
| [`L_CAPIRIGHT`](#l_capiright) | Kullanıcı/grup yetkileri | 6 |
| [`L_CAPIDRIGHT`](#l_capidright) | Veri erişim yetkileri * | 6 |
| [`L_CAPITERMINAL`](#l_capiterminal) | Terminaller * | 22 |
| [`L_CAPIDEF`](#l_capidef) | Sistem tanım kayıtları (iç kullanım) | 5 |
| [`L_CAPIDMCONN`](#l_capidmconn) | Doküman yönetimi bağlantıları * | 12 |
| [`L_CAPIWEBCONN`](#l_capiwebconn) | Web bağlantıları * | 4 |
| [`L_CAPIESHOP`](#l_capieshop) | e-Mağaza tanımları * | 83 |
| [`L_CAPIEXTINFO`](#l_capiextinfo) | Firma dış sistem kullanıcı bilgileri * | 10 |
| [`L_CAPIDO`](#l_capido) | Sistem dokümanları * | 6 |
| [`L_CAPIDOC`](#l_capidoc) | Sistem dokümanları (ek) * | 6 |
| [`L_CAPIPROG`](#l_capiprog) | Kurulu programlar * | 16 |
| [`L_CAPISIGN`](#l_capisign) | Sistem imza ve sürüm bilgileri * | 39 |
| [`L_CAPISITE`](#l_capisite) | Veri merkezi (site) ve lisans bilgileri * | 7 |
| [`L_CAPIUPDATE`](#l_capiupdate) | Güncelleme zamanı * | 7 |
| [`L_CAPIVERS`](#l_capivers) | Veritabanı sürümleri * | 6 |
| [`L_FIRMPARAMS`](#l_firmparams) | Firma parametreleri | 6 |
| [`LG_XXX_APPPARAM`](#lg_xxx_appparam) | Kullanıcı arayüz parametreleri | 18 |
| [`LG_XXX_GENMODP`](#lg_xxx_genmodp) | Genel modül parametreleri * | 7 |
| [`LG_XXX_XX_TRANSAC`](#lg_xxx_xx_transac) | Dönem onay bilgileri | 26 |
| [`LG_XXX_XX_PLUGINS`](#lg_xxx_xx_plugins) | Eklentiler * | 8 |
| [`L_FRMOD`](#l_frmod) | Uyarlanmış form kayıtları * | 6 |
| [`L_CDBTMP`](#l_cdbtmp) | Geçici sistem kayıtları (iç kullanım) | 6 |
| [`L_BRWSSTAT`](#l_brwsstat) | Liste ekranı durumları * | 8 |
| [`L_USERWINPREF`](#l_userwinpref) | Kullanıcı pencere tercihleri * | 4 |
| [`L_USERBLOBTABLE`](#l_userblobtable) | Kullanıcıya ait ikili veriler * | 4 |
| [`L_USERSDEF`](#l_usersdef) | Kullanıcı öndeğerleri * | 8 |
| [`L_USERCOM`](#l_usercom) | Kullanıcılar arası iletişim istekleri * | 9 |
| [`L_TEXTFAV`](#l_textfav) | Kullanıcının sık kullandığı metinler * | 3 |
| [`L_MESSAGES`](#l_messages) | Kullanıcı mesajları * | 19 |
| [`L_MESSAGEATT`](#l_messageatt) | Mesaj ekleri * | 6 |
| [`L_SMS`](#l_sms) | SMS görevleri * | 33 |
| [`L_SMSUSER`](#l_smsuser) | SMS kullanıcıları * | 6 |
| [`L_MDEVICES`](#l_mdevices) | Mobil cihazlar * | 7 |
| [`LG_XXX_MBLINFOUSER`](#lg_xxx_mblinfouser) | Mobil bilgilendirme kullanıcıları * | 10 |
| [`LG_XXX_MBLINFOGROUP`](#lg_xxx_mblinfogroup) | Mobil bilgilendirme grupları * | 7 |
| [`LG_XXX_MBLINFUSRGRPLN`](#lg_xxx_mblinfusrgrpln) | Mobil bilgilendirme kullanıcı/grup bağlantıları * | 5 |
| [`L_STATUSINFO`](#l_statusinfo) | Durum bilgileri * | 6 |
| [`L_WEBPAGE`](#l_webpage) | Web sayfası ayarları * | 27 |
| [`L_EBUSINESS`](#l_ebusiness) | e-İş (e-business) kayıtları * | 12 |
| [`L_MAPCONFIG`](#l_mapconfig) | Harita ayarları * | 5 |
| [`L_LBSLOADGRPRIGHTS`](#l_lbsloadgrprights) | LBS yükleme yetkileri (grup) * | 4 |
| [`L_LBSLOADUSRRIGHTS`](#l_lbsloadusrrights) | LBS yükleme yetkileri (kullanıcı) * | 104 |
| [`L_LNGEXCLS`](#l_lngexcls) | Dil karşılığı kayıtları * | 9 |
| [`L_ORGDOC`](#l_orgdoc) | Organizasyon dokümanları * | 6 |
| [`L_TSCONT`](#l_tscont) | Yazdırma/terminal ayarları * | 9 |
| [`L_TSPROPS`](#l_tsprops) | Zamanlanmış görev rapor ayarları * | 8 |
| [`LG_XXX_TSKSHELN`](#lg_xxx_tsksheln) | Zamanlanmış görev satırları * | 12 |
| [`L_GOUSERS`](#l_gousers) | Programa bağlı aktif kullanıcılar | 9 |
| [`L_NET`](#l_net) | Ağ kilit bilgileri | 3 |
| [`LG_NET_XXX`](#lg_net_xxx) | Firma bazında ağ kilit bilgileri | 3 |
| [`LG_NTLCK`](#lg_ntlck) | Kayıt kilitleri * | 5 |
| [`L_LOG`](#l_log) | Sistem logları * | 8 |
| [`L_ADLOGS`](#l_adlogs) | Active Directory logları * | 6 |
| [`LG_USAGESTAT`](#lg_usagestat) | Kullanım istatistikleri | 5 |
| [`L_LDOCNUM_2241TMP`](#l_ldocnum_2241tmp) | Belge numaralama geçici tablosu * | 1 |

## L_CAPIFIRM

Firmalar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `TITLE` | varchar |  | Unvan/başlık |
| `STREET` | varchar |  | Cadde * |
| `ROAD` | varchar |  | Sokak * |
| `DOORNR` | varchar |  | Kapı numarası * |
| `DISTRICT` | varchar |  | Semt Açıklaması |
| `CITY` | varchar |  | Şehir |
| `COUNTRY` | varchar |  | Ülke |
| `ZIPCODE` | varchar |  | Posta kodu * |
| `PHONE1` | varchar |  | Telefon 1 * |
| `PHONE2` | varchar |  | Telefon 2 * |
| `FAX` | varchar |  | Faks * |
| `TAXOFF` | varchar |  | Vergi dairesi * |
| `TAXNR` | varchar |  | Vergi numarası |
| `SECURNR` | varchar |  | Sosyal güvenlik numarası * |
| `DIRECT` | varchar |  |  |
| `CPANAME` | varchar |  | Mali müşavir adı * |
| `CPASTREET` | varchar |  | Mali müşavir cadde * |
| `CPAROAD` | varchar |  | Mali müşavir sokak * |
| `CPADOORNR` | varchar |  | Mali müşavir kapı numarası * |
| `CPADISTRICT` | varchar |  | Mali müşavir semt * |
| `CPACITY` | varchar |  | Mali müşavir şehir * |
| `CPAPHONE` | varchar |  | Mali müşavir telefon * |
| `CPATAXOFF` | varchar |  | Mali müşavir vergi dairesi * |
| `CPATAXNR` | varchar |  | Mali müşavir vergi numarası * |
| `CPACHAMBNR` | varchar |  | Mali müşavir oda sicil numarası * |
| `BEGMON` | smallint |  | Başlangıç ayı * |
| `BEGDAY` | smallint |  | Başlangıç günü * |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `PERNR` | smallint |  | Dönem numarası * |
| `COUNTOFLEG` | smallint |  |  |
| `CTABLE` | varchar |  |  |
| `WORKDAYFLGS1` … `WORKDAYFLGS7` | smallint |  | Çalışma günü işareti * (7 alan) |
| `LOCALCTYP` | smallint |  | Yerel para birimi * |
| `FIRMREPCURR` | smallint |  | Firma raporlama dövizi * |
| `SEPEXCHTABLE` | smallint |  |  |
| `VATROUNDMTD` | smallint |  | KDV yuvarlama yöntemi * |
| `FIRMEUVATNUMBER` | varchar |  | AB KDV numarası * |
| `MAJVERSNR` | smallint |  | Ana sürüm numarası * |
| `MINVERSNR` | smallint |  | Alt sürüm numarası * |
| `RELVERSNR` | smallint |  | Yayın sürüm numarası * |
| `ORGCHART` | int |  |  |
| `LOCALCALDR` | smallint |  |  |
| `FIRMLANG` | smallint |  | Firma dili * |
| `TAXOFFCODE` | varchar |  | Vergi dairesi kodu |
| `CNTRYCODE` | varchar |  | Ülke Kodu |
| `LONGPERIODS` | smallint |  |  |
| `LOGOID` | varchar |  | Logo ID |
| `EMAILADDR` | varchar |  | E-Posta Adresi |
| `WEBADDR` | varchar |  | WEB adresi |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `TRADEREGISNO` | varchar |  | Ticaret sicil numarası * |
| `EMPLOYERNAME` | varchar |  | İşveren adı * |
| `EMPLOYERSURNAME` | varchar |  | İşveren soyadı * |
| `EMPLOYERIDTCNO` | varchar |  | İşveren T.C. kimlik no * |
| `EMPLOYEREMAIL` | varchar |  | İşveren e-postası * |
| `FIRMYTLSTATUS` | smallint |  |  |
| `YTLSOURCEFIRM` | smallint |  |  |
| `ZUSATZNO` | varchar |  |  |
| `TAXOFFSTATECD` | varchar |  |  |
| `TAXOFFSTATENM` | varchar |  |  |
| `STATECODE` | varchar |  | Eyalet Kodu |
| `STATENAME` | varchar |  | Eyalet İsmi |
| `CPAOCCUPATION` | varchar |  | Mali müşavir mesleği * |
| `CPAEXTENSION` | varchar |  | Mali müşavir dahili numara * |
| `CPAEMAIL` | varchar |  | Mali müşavir e-posta * |
| `CPASURNAME` | varchar |  | Mali müşavir soyadı * |
| `CPAIDTCNO` | varchar |  | Mali müşavir T.C. kimlik no * |
| `ACCOFFICECODE` | varchar |  | Muhasebe birimi kodu * |
| `ADVANCEDPRODUCT` | smallint |  |  |
| `BAGKURNR` | varchar |  | Bağ-Kur numarası * |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `DBNAME` | varchar |  | Veritabanı adı * |
| `PASSWORD` | varchar |  | Parola * |
| `ACTAREA` | smallint |  | Faaliyet alanı * |
| `SECTOR` | smallint |  | Sektör * |
| `SRCCRITERIA` | varchar |  |  |
| `CONSCODEREF` | int |  | Konsolosluk kodu referansı * |
| `TCELLAPPID` | varchar |  |  |
| `TCELLAPPPW` | varchar |  |  |
| `DNCNSTLEN` | smallint |  |  |
| `USESERVERDATE` | smallint |  | Sunucu tarihini kullan * |
| `USECHANGELOG` | smallint |  |  |
| `MOBUSERNAME` | varchar |  |  |
| `MOBPASSWORD` | varchar |  |  |
| `MOBFIRMALIAS` | varchar |  |  |
| `ACCEPTEINV` | smallint |  | e-Fatura mükellefi * |
| `EINVOICEID` | varchar |  | e-Fatura seri kodu * |
| `PROFILEID` | varchar |  | e-Belge senaryosu (profil) * |
| `USECOMMONPARAM` | smallint |  |  |
| `PASSIVE` | smallint |  | Kullanım dışı * |
| `USERCODE` | varchar |  | Kullanıcı kodu * |
| `PAROLE` | varchar |  | Parola * |
| `PASSWORDTAXDECL` | varchar |  | Beyanname şifresi * |
| `FIRMEMAILADDR` | varchar |  | Firma e-posta adresi * |
| `FIRMTYPE` | smallint |  | Firma türü * |
| `NACECODE` | varchar |  | NACE kodu * |
| `CPACOUNTRY` | varchar |  | Mali müşavir ülke * |
| `CPAZIPCODE` | varchar |  | Mali müşavir posta kodu * |
| `CPAFAXNR` | varchar |  | Mali müşavir faks * |
| `CPACNTRYCODE` | varchar |  | Mali müşavir ülke kodu * |
| `USEEBOOK` | smallint |  | e-Defter kullanıyor * |
| `CONTRACTDESC` | varchar |  | Sözleşme açıklaması * |
| `CONTRACTTYPE` | varchar |  | Sözleşme türü * |
| `CONTRACTDATE` | datetime |  | Sözleşme tarihi * |
| `CONTRACTNUMBER` | varchar |  | Sözleşme numarası * |
| `HASHVERS` | varchar |  |  |
| `TIMESTAMPUSER` | varchar |  | Zaman damgası kullanıcısı * |
| `TIMESTAMPPASS` | varchar |  | Zaman damgası parolası * |
| `TIMESTAMPSERVER` | varchar |  | Zaman damgası sunucusu * |
| `USEPROXY` | smallint |  | Proxy kullan * |
| `PTIMESTAMPUSER` | varchar |  | Proxy kullanıcısı * |
| `PTIMESTAMPPASS` | varchar |  | Proxy parolası * |
| `PTIMESTAMPHOST` | varchar |  | Proxy sunucusu * |
| `PTIMESTAMPPORT` | int |  | Proxy portu * |
| `TIMESTAMPPORT` | int |  | Zaman damgası portu * |
| `TIMESTAMPAPPPTH` | varchar |  |  |
| `JGSERVERURL` | varchar |  |  |
| `JGUSERNAME` | varchar |  |  |
| `JGPASSWORD` | varchar |  |  |
| `JGCOMPANYNR` | int |  |  |
| `JGPERIODNR` | int |  |  |
| `JGHRFIRMCODE` | varchar |  |  |
| `DEDUCTLIMIT` | float |  | Tevkifat limiti * |
| `POSTLABELCODE` | varchar |  | Posta kutusu etiketi (PK) * |
| `SENDERLABELCODE` | varchar |  | Gönderici birim etiketi (GB) * |
| `EINVCONTTYPE` | smallint |  |  |
| `EBOOKCONTTYPE` | smallint |  |  |
| `MERSISNO` | varchar |  | MERSİS numarası * |
| `OFFICALTITLE` | varchar |  | Resmi unvan * |
| `USEEARCHIVE` | smallint |  | e-Arşiv kullanıyor * |
| `INTSALESADDR` | varchar |  | İnternet satış adresi * |
| `FAXUSERNAME` | varchar |  | Faks kullanıcı adı * |
| `FAXUSERKEY` | varchar |  | Faks kullanıcı anahtarı * |
| `FAXEMAILADDR` | varchar |  |  |
| `EBOOKSTARTDATE` | datetime |  | e-Defter başlangıç tarihi * |
| `EBOOKCURRTYPE` | smallint |  | e-Defter döviz türü * |
| `EARCENTSEND` | smallint |  | e-Arşivi entegratörle gönder * |
| `EARCENTUSER` | varchar |  | e-Arşiv entegratör kullanıcısı * |
| `EARCENTPASS` | varchar |  | e-Arşiv entegratör parolası * |
| `EARCENTDEFADDR` | varchar |  | e-Arşiv entegratör adresi * |
| `CPATITLE` | smallint |  | Mali müşavir unvanı * |
| `ISEBOOKKEPTBYFIRM` | smallint |  |  |
| `ISYMMCONTRACTMADE` | smallint |  |  |
| `YMMNAME` | varchar |  | YMM adı * |
| `YMMSURNAME` | varchar |  | YMM soyadı * |
| `YMMCONTDESC` | varchar |  | YMM sözleşme açıklaması * |
| `YMMCONTTYPE` | varchar |  | YMM sözleşme türü * |
| `YMMCONTDATE` | datetime |  | YMM sözleşme tarihi * |
| `YMMCONTNUMBER` | varchar |  | YMM sözleşme numarası * |
| `LASTCONTROLNO` | int |  | Son kontrol numarası * |
| `LASTJOURNALNO` | int |  | Son yevmiye numarası * |
| `LASTGLOBLINENO` | int |  | Son müteselsil satır numarası * |
| `BACKUPEBOOKS` | smallint |  | e-Defterleri yedekle * |
| `EINVCUSTOM` | smallint |  |  |
| `YMMPHONE` | varchar |  | YMM telefon * |
| `YMMFAXNR` | varchar |  | YMM faks * |
| `YMMEMAIL` | varchar |  | YMM e-posta * |
| `EINVOICETYPSGK` | smallint |  | e-Fatura türü (SGK) * |
| `TAXPAYERCODE` | varchar |  | Mükellef kodu * |
| `TAXPAYERNAME` | varchar |  | Mükellef adı * |
| `YMMCHAMBNR` | varchar |  | YMM oda sicil numarası * |
| `YMMTCNO` | varchar |  | YMM T.C. kimlik no * |
| `YMMTAXNR` | varchar |  | YMM vergi numarası * |
| `USEEDESPATCH` | smallint |  | e-İrsaliye kullanıyor * |
| `POSTLABELCODEDESP` | varchar |  | e-İrsaliye posta kutusu etiketi * |
| `SENDERLABELCODEDESP` | varchar |  | e-İrsaliye gönderici birim etiketi * |
| `SHAALGORITHM` | smallint |  |  |
| `USEEPRODUCERREC` | smallint |  | e-Müstahsil makbuzu kullanıyor * |
| `USEETRADESMANINV` | smallint |  | e-Esnaf/serbest meslek belgesi kullanıyor * |
| `CPAUSERNAME` | varchar |  | Mali müşavir kullanıcı adı * |
| `CPAKDSPASSWORD` | varchar |  |  |
| `GETCPAFROMDIV` | smallint |  |  |
| `LIQUIDATIONTYP` | smallint |  | Tasfiye türü * |
| `LIQUIDATINGDATE` | datetime |  | Tasfiye tarihi * |
| `LIQUIDATEDFIRM` | smallint |  |  |
| `USEPAPERINV` | smallint |  | Kağıt fatura kullanıyor * |
| `CPATCKN` | smallint |  | Mali müşavir T.C. kimlik no * |
| `SHPAGNCOD` | varchar |  | Taşıyıcı Kodu |
| `USERCODE2` | varchar |  | Kullanıcı kodu 2 * |
| `PAROLE2` | varchar |  | Parola 2 * |
| `PASSWORDTAXDECL2` | varchar |  | Beyanname şifresi 2 * |
| `EMUTENTSEND` | smallint |  | e-Mutabakatı entegratörle gönder * |
| `EMUTENTUSER` | varchar |  | e-Mutabakat entegratör kullanıcısı * |
| `EMUTENTPASS` | varchar |  | e-Mutabakat entegratör parolası * |
| `EMUTENTDEFADDR` | varchar |  | e-Mutabakat entegratör adresi * |
| `GETWHREXCHCUR` | smallint |  |  |
| `EXCHCURRTYPE` | smallint |  |  |
| `ISCCCLIENT` | smallint |  |  |
| `WEBNAVISVCURL` | varchar |  |  |
| `ETURMOBTOKEN` | varchar |  |  |
| `MMGIBBOOKINTEG` | smallint |  |  |
| `MMGIBBOOKTYPE` | smallint |  |  |
| `MMGIBCLIENTID` | varchar |  |  |
| `PAYERUSERNAME` | varchar |  |  |
| `MMGIBWORKTYPE` | smallint |  |  |
| `PAYERWHNR` | smallint |  |  |
| `PAYERPASSWORD` | varchar |  |  |
| `UETDSUSERNAME` | varchar |  | U-ETDS kullanıcı adı * |
| `UETDSUSER` | smallint |  |  |
| `UETDSDEFADDR` | varchar |  | U-ETDS adresi * |
| `UETDSPASS` | varchar |  | U-ETDS parolası * |
| `FLOWADDR` | varchar |  |  |
| `ESVCENTAPIKEY` | varchar |  |  |
| `EMAILSERVERPORT` | int |  | E-posta sunucu portu * |
| `EMAILPASS` | varchar |  | E-posta parolası * |
| `EMAILUSERNAME` | varchar |  | E-posta kullanıcı adı * |
| `USEFIRMEMAIL` | smallint |  |  |
| `SSLTYPE` | smallint |  | SSL türü * |
| `USETLS` | smallint |  | TLS kullan * |
| `CARGOPASSWORD` | varchar |  | Kargo parolası * |
| `CARGOUSERNAME` | varchar |  | Kargo kullanıcı adı * |
| `USEOFFICIALFIRMTITLE` | smallint |  | Resmi firma unvanını kullan * |
| `EMAILADDRSMTP` | varchar |  |  |
| `EMAILSERVERADDR` | varchar |  | E-posta sunucu adresi * |
| `ORDCOMMITMENT` | smallint |  |  |
| `B2BUSERNAME2` | varchar |  | B2B kullanıcı adı * |
| `B2BPASSWORD1` | varchar |  | B2B parolası * |
| `B2BPASSWORD2` | varchar |  | B2B parolası * |
| `B2BADDRESS1` | varchar |  | B2B adresi * |
| `B2BADDRESS2` | varchar |  | B2B adresi * |
| `B2BUSERNAME1` | varchar |  | B2B kullanıcı adı * |

Sistem alanları: `SITEID`

**İndeksler:** `NR`; `NAME`


## L_CAPIPERIOD

Mali dönemler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `FIRMNR` | smallint |  | Firma Numarası |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) |
| `KEY1` | smallint |  | Anahtar 1 * |
| `KEY2` | smallint |  | Anahtar 2 * |
| `KEY3` | smallint |  | Anahtar 3 * |
| `KEY4` | smallint |  | Anahtar 4 * |
| `PERLOCALCTYPE` | smallint |  | Dönem yerel para birimi * |
| `PERREPCURR` | smallint |  | Dönem raporlama dövizi * |

**İndeksler:** `FIRMNR` + `NR`


## L_CAPIDIV

İşyerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `STREET` | varchar |  | Cadde * |
| `ROAD` | varchar |  | Sokak * |
| `DOORNR` | varchar |  | Kapı numarası * |
| `DISTRICT` | varchar |  | Semt Açıklaması |
| `CITY` | varchar |  | Şehir |
| `COUNTRY` | varchar |  | Ülke |
| `ZIPCODE` | varchar |  | Posta kodu * |
| `PHONE` | varchar |  | Telefon * |
| `FAX` | varchar |  | Faks * |
| `TAXOFF` | varchar |  | Vergi dairesi * |
| `TAXNR` | varchar |  | Vergi numarası |
| `SECURNR` | varchar |  | Sosyal güvenlik numarası * |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `TAXOFFCODE` | varchar |  | Vergi dairesi kodu |
| `CNTRYCODE` | varchar |  | Ülke Kodu |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `ISKURNR` | varchar |  | İŞKUR numarası * |
| `FOUNDDATE` | datetime |  | Kuruluş tarihi * |
| `ISKURDEPT` | varchar |  |  |
| `INDSECTOR` | varchar |  |  |
| `LOGOID` | varchar |  | Logo ID |
| `SGKUSERNAME` | varchar |  | SGK kullanıcı adı * |
| `SGKUSERCODE` | varchar |  | SGK kullanıcı kodu * |
| `SGKSYSPASS` | varchar |  | SGK sistem şifresi * |
| `DIVPASSWORD` | varchar |  | İşyeri şifresi * |
| `ISKURTCKNO` | varchar |  |  |
| `ISKURPASS` | varchar |  |  |
| `CSGBWORKCODE` | varchar |  |  |
| `CSGBFILENO` | varchar |  |  |
| `PASSIVE` | smallint |  | Kullanım dışı * |
| `USEEINV` | smallint |  | e-Fatura kullanıyor * |
| `POSTLABELCODE` | varchar |  | Posta kutusu etiketi (PK) * |
| `SENDERLABELCODE` | varchar |  | Gönderici birim etiketi (GB) * |
| `WEBADD` | varchar |  | Web adresi * |
| `EMAILADDR` | varchar |  | E-Posta Adresi |
| `FIRMTYPE` | smallint |  | Firma türü * |
| `NACECODE` | varchar |  | NACE kodu * |
| `USEEBOOK` | smallint |  | e-Defter kullanıyor * |
| `TRADEREGISNO` | varchar |  | Ticaret sicil numarası * |
| `MERSISNO` | varchar |  | MERSİS numarası * |
| `TITLE` | varchar |  | Unvan/başlık |
| `EBOOKFILENO` | smallint |  | e-Defter dosya numarası * |
| `USEEARCHIVE` | smallint |  | e-Arşiv kullanıyor * |
| `INTSALESADDR` | varchar |  | İnternet satış adresi * |
| `EBOOKSTARTDATE` | datetime |  | e-Defter başlangıç tarihi * |
| `EBOOKDIVNAME` | varchar |  | e-Defter şube adı * |
| `EBOOKFIRMNAME` | varchar |  | e-Defter firma adı * |
| `EBOOKFIRMTITLE` | varchar |  | e-Defter firma unvanı * |
| `EBOOKCURRTYPE` | smallint |  | e-Defter döviz türü * |
| `EARCENTSEND` | smallint |  | e-Arşivi entegratörle gönder * |
| `EARCENTUSER` | varchar |  | e-Arşiv entegratör kullanıcısı * |
| `EARCENTPASS` | varchar |  | e-Arşiv entegratör parolası * |
| `EARCENTDEFADDR` | varchar |  | e-Arşiv entegratör adresi * |
| `LASTCONTROLNO` | int |  | Son kontrol numarası * |
| `LASTJOURNALNO` | int |  | Son yevmiye numarası * |
| `LASTGLOBLINENO` | int |  | Son müteselsil satır numarası * |
| `BACKUPEBOOKS` | smallint |  | e-Defterleri yedekle * |
| `EINVCUSTOM` | smallint |  |  |
| `EINVOICETYPSGK` | smallint |  | e-Fatura türü (SGK) * |
| `TAXPAYERCODE` | varchar |  | Mükellef kodu * |
| `TAXPAYERNAME` | varchar |  | Mükellef adı * |
| `CPATITLE` | smallint |  | Mali müşavir unvanı * |
| `CPAIDTCNO` | varchar |  | Mali müşavir T.C. kimlik no * |
| `CPANAME` | varchar |  | Mali müşavir adı * |
| `CPASURNAME` | varchar |  | Mali müşavir soyadı * |
| `CPASTREET` | varchar |  | Mali müşavir cadde * |
| `CPAROAD` | varchar |  | Mali müşavir sokak * |
| `CPADOORNR` | varchar |  | Mali müşavir kapı numarası * |
| `CPADISTRICT` | varchar |  | Mali müşavir semt * |
| `CPACITY` | varchar |  | Mali müşavir şehir * |
| `CPAPHONE` | varchar |  | Mali müşavir telefon * |
| `CPATAXOFF` | varchar |  | Mali müşavir vergi dairesi * |
| `CPATAXNR` | varchar |  | Mali müşavir vergi numarası * |
| `CPACHAMBNR` | varchar |  | Mali müşavir oda sicil numarası * |
| `CPAEMAIL` | varchar |  | Mali müşavir e-posta * |
| `CPAUSERCODE` | varchar |  | Mali müşavir kullanıcı kodu * |
| `CPAPAROLE` | varchar |  | Mali müşavir parolası * |
| `CPAPASSWORDTAXDECL` | varchar |  | Mali müşavir beyanname şifresi * |
| `CPACNTRYCODE` | varchar |  | Mali müşavir ülke kodu * |
| `CPACOUNTRY` | varchar |  | Mali müşavir ülke * |
| `CPAZIPCODE` | varchar |  | Mali müşavir posta kodu * |
| `CPAFAXNR` | varchar |  | Mali müşavir faks * |
| `CPACONTRACTDESC` | varchar |  | Mali müşavir sözleşme açıklaması * |
| `CPACONTRACTTYPE` | varchar |  | Mali müşavir sözleşme türü * |
| `CPACONTRACTDATE` | datetime |  | Mali müşavir sözleşme tarihi * |
| `CPACONTRACTNUMBER` | varchar |  | Mali müşavir sözleşme numarası * |
| `CPAISEBOOKKEPTBYFIRM` | smallint |  |  |
| `CPAISYMMCONTRACTMADE` | smallint |  |  |
| `CPAYMMNAME` | varchar |  | YMM adı * |
| `CPAYMMCONTDESC` | varchar |  | YMM sözleşme açıklaması * |
| `CPAYMMCONTTYPE` | varchar |  | YMM sözleşme türü * |
| `CPAYMMPHONE` | varchar |  | YMM telefon * |
| `CPAYMMEMAIL` | varchar |  | YMM e-posta * |
| `CPAYMMSURNAME` | varchar |  | YMM soyadı * |
| `CPAYMMCONTDATE` | datetime |  | YMM sözleşme tarihi * |
| `CPAYMMCONTNUMBER` | varchar |  | YMM sözleşme numarası * |
| `CPAYMMFAXNR` | varchar |  | YMM faks * |
| `USEEDESPATCH` | smallint |  | e-İrsaliye kullanıyor * |
| `POSTLABELCODEDESP` | varchar |  | e-İrsaliye posta kutusu etiketi * |
| `SENDERLABELCODEDESP` | varchar |  | e-İrsaliye gönderici birim etiketi * |
| `USEEPRODUCERREC` | smallint |  | e-Müstahsil makbuzu kullanıyor * |
| `USEETRADESMANINV` | smallint |  | e-Esnaf/serbest meslek belgesi kullanıyor * |
| `EARCHIVETYPE` | smallint |  | e-Arşiv türü * |
| `USEPAPERINV` | smallint |  | Kağıt fatura kullanıyor * |
| `TRADEREGCODE` | smallint |  |  |
| `LOCATIONTYPE` | smallint |  |  |
| `LOCBRANCHCODE` | varchar |  |  |
| `LOCBRANCHADDRESSNR` | varchar |  |  |
| `PROPERTYSTATUS` | smallint |  |  |
| `ISCCCLIENT` | smallint |  |  |
| `EBOOKFIRMOFFTITLE` | varchar |  |  |
| `USEOFFICIALFIRMTITLE` | smallint |  | Resmi firma unvanını kullan * |
| `EMPLOYERIDTCNO` | varchar |  | İşveren T.C. kimlik no * |
| `EMPLOYEREMAIL` | varchar |  | İşveren e-postası * |
| `EMPLOYERNAME` | varchar |  | İşveren adı * |
| `EMPLOYERSURNAME` | varchar |  | İşveren soyadı * |

Sistem alanları: `SITEID`

**İndeksler:** `FIRMNR` + `NR`; `FIRMNR` + `NAME`


## L_CAPIDEPT

Bölümler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `PASSIVE` | smallint |  | Kullanım dışı * |
| `NETFLAG` | varchar |  | Ağ işareti * |

**İndeksler:** `FIRMNR` + `NR`; `FIRMNR` + `NAME`


## L_CAPIFACTORY

Fabrikalar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `DIVISNR` | smallint |  | İşyeri numarası * |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |

Sistem alanları: `SITEID`

**İndeksler:** `FIRMNR` + `NR`; `FIRMNR` + `NAME`


## L_CAPIFACTDIV

Fabrika bölümleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `RECNR` | smallint |  | Kayıt numarası * |
| `NR` | smallint |  | Numara * |
| `FACTNR` | smallint |  | Fabrika numarası * |
| `NAME` | varchar |  | Ad/açıklama |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `WORKDAYS` | int |  | Çalışma günleri * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `RECORDNR` | int |  | Kayıt numarası * |

**İndeksler:** `FIRMNR` + `RECORDNR`


## L_CAPIWHOUSE

Ambarlar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `DIVISNR` | smallint |  | İşyeri numarası * |
| `FACTNR` | smallint |  | Fabrika numarası * |
| `COSTGRP` | smallint |  | Maliyet grubu * |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `VIRTUALINVEN` | smallint |  | Sanal ambar * |
| `LONGITUDE` | varchar |  | Boylam * |
| `LATITUTE` | varchar |  | Enlem * |
| `ADDR1` | varchar |  | Adres İlk Satır |
| `ADDR2` | varchar |  | Adres İkinci Satır |
| `TOWNCODE` | varchar |  | İlçe kodu |
| `TOWN` | varchar |  | İlçe açıklaması |
| `DISTRICTCODE` | varchar |  | Semt Kodu |
| `DISTRICT` | varchar |  | Semt Açıklaması |
| `CITYCODE` | varchar |  | Şehir kodu |
| `CITY` | varchar |  | Şehir |
| `COUNTRYCODE` | varchar |  | Ülke Kodu |
| `COUNTRY` | varchar |  | Ülke |
| `TELCODES1` | varchar |  | Telefon alan kodu 1 * |
| `TELCODES2` | varchar |  | Telefon alan kodu 2 * |
| `TELNRS1` | varchar |  | Telefon Numarası 1 |
| `TELNRS2` | varchar |  | Telefon Numarası 2 |
| `TELEXTNUMS1` | varchar |  | Dahili telefon 1 * |
| `TELEXTNUMS2` | varchar |  | Dahili telefon 2 * |
| `EMAILADDR` | varchar |  | E-Posta Adresi |
| `SHPAGNCOD` | varchar |  | Taşıyıcı Kodu |
| `AREACODE` | smallint |  | Alan kodu * |
| `POSTCODE` | varchar |  | Posta kodu |

Sistem alanları: `SITEID`

**İndeksler:** `COSTGRP` + `VIRTUALINVEN` + `FIRMNR` + `NR`; `FIRMNR` + `NAME`; `VIRTUALINVEN` + `NR`


## L_CAPIUNIT

Birimler (organizasyon) *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `MODDATE` | datetime |  | Değiştirilme tarihi * |
| `MODTIME` | int |  | Değiştirilme saati * |
| `PASSIVE` | smallint |  | Kullanım dışı * |
| `NETFLAG` | varchar |  | Ağ işareti * |

**İndeksler:** `FIRMNR` + `NR`; `FIRMNR` + `NAME`


## L_CAPIUSER

Kullanıcılar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `KEY_` | varchar |  | Anahtar * |
| `GROUPS1` … `GROUPS100` | smallint |  | Üye olunan kullanıcı grubu * (100 alan) |
| `FIRMNR` | smallint |  | Firma Numarası |
| `LANG` | smallint |  | Dil * |
| `OPTIONS` | smallint |  | Seçenekler * |
| `BLOCKED` | smallint |  | Bloke durumu |
| `LOGFLAG` | smallint |  |  |
| `INTFRES` | varchar |  |  |
| `EMAILA` | varchar |  | E-posta adresi * |
| `DEFROLE` | smallint |  |  |
| `ROLES1` … `ROLES5` | smallint |  | Rol * (5 alan) |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `UNIFLOG` | smallint |  |  |
| `DMCONN` | smallint |  |  |
| `WEBCONN` | smallint |  |  |
| `EXTROLES1` … `EXTROLES5` | smallint |  | Ek rol * (5 alan) |
| `SELLER` | smallint |  |  |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `DIVNR` | smallint |  | İşyeri numarası * |
| `DEPTNR` | smallint |  | Bölüm numarası * |
| `WHNR` | smallint |  | Ambar numarası * |
| `KEYCDATE` | datetime |  | Parola değişiklik tarihi * |
| `DISABLED` | smallint |  | Devre dışı * |
| `PRCLIMITGRP` | smallint |  | Fiyat limit grubu * |
| `BUDGETADMIN` | smallint |  |  |
| `PREVKEY1` | varchar |  | Önceki anahtar 1 * |
| `PREVKEY2` | varchar |  | Önceki anahtar 2 * |
| `FOCUSADMIN` | smallint |  |  |
| `BLOCKEDTHEME` | smallint |  |  |
| `FACTNR` | smallint |  | Fabrika numarası * |
| `ACTIVEDIRECTORYUSER` | smallint |  | Active Directory kullanıcısı * |
| `ADUSERCANNOTMODIFY` | smallint |  |  |
| `SINGLESIGNON` | smallint |  | Tek oturum açma * |
| `WORKSPACE` | smallint |  | Çalışma alanı * |
| `LOCALCALDR` | smallint |  |  |
| `FORCERELOGIN` | smallint |  | Yeniden girişi zorla * |
| `FAILEDLOGINS` | smallint |  | Hatalı giriş sayısı * |
| `PHONENO` | varchar |  | Telefon numarası * |
| `LOGINBLCKCNT` | smallint |  |  |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `USERSURNAME` | varchar |  | Kullanıcı soyadı * |
| `MOBILSECURITYCODE` | varchar |  |  |
| `FORCERELOGINMSG` | varchar |  |  |
| `DONTSHOWLOGOBIPAGE` | smallint |  |  |
| `ONLYOBJECT` | smallint |  |  |
| `OBJECTFULLRIGHT` | smallint |  |  |
| `FAXUSERNAME` | varchar |  | Faks kullanıcı adı * |
| `FAXUSERKEY` | varchar |  | Faks kullanıcı anahtarı * |
| `FAXUSEREMAIL` | varchar |  |  |
| `KEY_MD5` | varchar |  | Anahtar özeti (MD5) * |
| `ACCESSTYPE` | smallint |  |  |
| `USERTYPE` | smallint |  | Kullanıcı türü * |
| `KVKKUSER` | smallint |  | KVKK kullanıcısı * |
| `USRPROJECTCODE` | varchar |  | Kullanıcı proje kodu * |
| `SELLERADMIN` | smallint |  |  |
| `IDMTRANSFERRED` | smallint |  |  |
| `USEIDMUSER` | smallint |  | IDM kullanıcısı kullan * |
| `IDMLOGINNAME` | varchar |  | IDM kullanıcı adı * |
| `PAYROLLUSERNAME` | varchar |  |  |
| `PAYROLLUSERKEY` | varchar |  |  |
| `IDMUSERID` | varchar |  | IDM kullanıcı kimliği * |
| `FLOWUSERNAME` | varchar |  | Flow kullanıcı adı * |
| `LIMITADMIN` | smallint |  |  |
| `B2BUSERNAME` | varchar |  | B2B kullanıcı adı * |

**İndeksler:** `NR`; `NAME`


## L_CAPIGROUP

Kullanıcı grupları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `SUPERFLG` | smallint |  | Yönetici grubu * |

**İndeksler:** `NR`; `NAME`


## L_CAPIROLE

Kullanıcı rolleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `NAME` | varchar |  | Ad/açıklama |
| `CUSTTABLE` | varchar |  |  |

**İndeksler:** `NR`; `NAME`


## L_CAPIROLEOBJ

Rollere bağlı nesneler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ROLENR` | smallint |  | Rol numarası * |
| `OBJTYP` | smallint |  | Nesne türü * |
| `APPID` | smallint |  | Uygulama kimliği * |
| `MDLID` | smallint |  | Modül kimliği * |
| `OBJID` | int |  | Nesne kimliği * |

**İndeksler:** `ROLENR` + `OBJID`


## L_CAPIROLETASK

Rollere bağlı görevler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ROLENR` | smallint |  | Rol numarası * |
| `TASKID` | int |  | Görev kimliği * |

**İndeksler:** `ROLENR` + `TASKID`


## L_CAPIRIGHT

Kullanıcı/grup yetkileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TYP` | smallint |  | Tür |
| `OWNER` | smallint |  | Sahibi * |
| `ID` | smallint |  | Kimlik * |
| `ITEM` | smallint |  | Öğe * |
| `RIGHTS` | image |  | Yetkiler * |

**İndeksler:** `TYP` + `OWNER` + `ID` + `ITEM`


## L_CAPIDRIGHT

Veri erişim yetkileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TYP` | smallint |  | Tür |
| `OWNER` | smallint |  | Sahibi * |
| `ID` | smallint |  | Kimlik * |
| `ITEM` | smallint |  | Öğe * |
| `ACSKEY` | varchar |  |  |

**İndeksler:** `TYP` + `OWNER` + `ID` + `ITEM`


## L_CAPITERMINAL

Terminaller *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `CODE` | varchar |  | Kod |
| `TATTRIB` | int |  |  |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `PRNNR1` | smallint |  | Yazıcı numarası 1 * |
| `PRNNR2` | smallint |  | Yazıcı numarası 2 * |
| `PRNFILES1` … `PRNFILES5` | varchar |  | Yazıcı dosyası * (5 alan) |
| `NAME` | varchar |  | Ad/açıklama |
| `USEREXT` | int |  | Kullanıcı ek bilgisi * |
| `TASKCODE` | smallint |  | Görev kodu * |
| `GATEWAYADDR` | varchar |  |  |
| `KEY_` | varchar |  | Anahtar * |
| `PROGID` | smallint |  | Program kimliği * |
| `SERIAL` | int |  | Seri numarası * |
| `LICENCESTR` | varchar |  | Lisans bilgisi * |
| `TERMINFO` | varchar |  |  |
| `TERMTYPE` | smallint |  |  |

**İndeksler:** `NR`; `CODE`


## L_CAPIDEF

Sistem tanım kayıtları (iç kullanım)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Fiziksel adres |
| `TYP` | smallint |  | İç kullanım |
| `OWNER` | smallint |  | İç kullanım |
| `ID` | smallint |  | İç kullanım |
| `LDATA` | image |  | İç kullanım |

**İndeksler:** `TYP` + `OWNER` + `ID`; `LREF`


## L_CAPIDMCONN

Doküman yönetimi bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `CONNTYPE` | smallint |  | Bağlantı türü * |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `PASSWORD` | varchar |  | Parola * |
| `ROOTDIR` | varchar |  | Kök klasör * |
| `WORKSPACE` | varchar |  | Çalışma alanı * |
| `SAVEROOTDIR` | varchar |  |  |
| `BASEURL` | varchar |  | Temel adres (URL) * |
| `PORT` | varchar |  | Port * |
| `WEBLINK` | varchar |  | Web bağlantısı * |
| `TYPEOFUSE` | smallint |  |  |

**İndeksler:** `NR`


## L_CAPIWEBCONN

Web bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `PASSWORD` | varchar |  | Parola * |

**İndeksler:** `NR`


## L_CAPIESHOP

e-Mağaza tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `FRMNAME` | varchar |  | Firma adı * |
| `ESHOPCODE` | varchar |  | e-Mağaza kodu * |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `PASSWORD` | varchar |  | Parola * |
| `FOUNDDATE` | smallint |  | Kuruluş tarihi * |
| `ADR1` | varchar |  | Adres satırı 1 * |
| `ADR2` | varchar |  | Adres satırı 2 * |
| `ZIPCODE` | varchar |  | Posta kodu * |
| `CITY` | varchar |  | Şehir |
| `COUNTRY` | varchar |  | Ülke |
| `COUNTRYCODE` | varchar |  | Ülke Kodu |
| `PHONE` | varchar |  | Telefon * |
| `FAX` | varchar |  | Faks * |
| `WEBADR` | varchar |  | Web adresi * |
| `EMAILADR` | varchar |  | E-posta adresi * |
| `AUTHNAME` | varchar |  | Yetkili adı * |
| `AUTHSNAME` | varchar |  | Yetkili soyadı * |
| `AUTHPHONE` | varchar |  | Yetkili telefonu * |
| `AUTHMPHONE` | varchar |  | Yetkili cep telefonu * |
| `MISSION` | varchar |  | Görevi * |
| `AUTHEMAIL` | varchar |  | Yetkili e-postası * |
| `MARK` | varchar |  | Marka * |
| `WORKERCNT` | int |  | Çalışan sayısı * |
| `CAPACITY` | float |  | Kapasite |
| `EXPTOT` | float |  | Masraf toplamı * |
| `MEXPMARK` | varchar |  |  |
| `QUALITYDOC` | varchar |  |  |
| `SENDSAMPLE` | smallint |  |  |
| `SENDCOLLECT` | smallint |  |  |
| `SECTORS1` … `SECTORS50` | smallint |  | Sektör * (50 alan) |
| `TEXTINCTR` | smallint |  |  |
| `TEXTINCENG` | smallint |  | Ayrıntılı Açıklama İçerir (İng) |

**İndeksler:** `NR`


## L_CAPIEXTINFO

Firma dış sistem kullanıcı bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `TYP` | smallint |  | Tür |
| `LINENR` | smallint |  | Satır numarası |
| `DEFAULT_` | smallint |  | Öndeğer * |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `PASSWORD` | varchar |  | Parola * |
| `SUBSCRIBER` | varchar |  |  |
| `SENDERDEF` | varchar |  |  |
| `COUNTRYTYPE` | smallint |  | Varış Ülke Tipi |


## L_CAPIDO

Sistem dokümanları *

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


## L_CAPIDOC

Sistem dokümanları (ek) *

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


## L_CAPIPROG

Kurulu programlar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NAME` | varchar |  | Ad/açıklama |
| `PROGID` | smallint |  | Program kimliği * |
| `SERIAL` | int |  | Seri numarası * |
| `VERSION` | smallint |  | Sürüm * |
| `KEYCHG` | smallint |  |  |
| `KEYPERD` | smallint |  |  |
| `KEYWARN` | smallint |  |  |
| `MINKEYLEN` | smallint |  | Asgari parola uzunluğu * |
| `MINALPHALEN` | smallint |  | Asgari harf sayısı * |
| `MINNUMLEN` | smallint |  | Asgari rakam sayısı * |
| `LASTKEYUSE` | smallint |  | Son anahtar kullanımı * |
| `TYP` | smallint |  | Tür |
| `MAXFAILEDLOGINS` | smallint |  | Azami hatalı giriş sayısı * |
| `FORCEUPLOWERCASE` | smallint |  |  |
| `SUPERVISORCHK` | smallint |  |  |

**İndeksler:** `PROGID` + `TYP`


## L_CAPISIGN

Sistem imza ve sürüm bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SIGN` | varchar |  | Borç/Alacak İşareti |
| `VERS` | int |  | Sürüm * |
| `KEY1` | smallint |  | Anahtar 1 * |
| `KEY2` | smallint |  | Anahtar 2 * |
| `KEY3` | smallint |  | Anahtar 3 * |
| `KEY4` | smallint |  | Anahtar 4 * |
| `WEBACC` | varchar |  |  |
| `WEBSERVER` | varchar |  | Web sunucusu * |
| `MTYPE` | smallint |  |  |
| `OTHERPRGPATH` | varchar |  |  |
| `ESLIBRARY` | smallint |  |  |
| `NOTUSEHINT` | smallint |  |  |
| `USESITEBTERM` | smallint |  |  |
| `LCONNUSER` | varchar |  | Logo Connect kullanıcısı * |
| `LCONNUSERPASS` | varchar |  | Logo Connect parolası * |
| `WEBLINK` | varchar |  | Web bağlantısı * |
| `EMAILSERVERADDR` | varchar |  | E-posta sunucu adresi * |
| `EMAILADDR` | varchar |  | E-Posta Adresi |
| `EMAILUSERNAME` | varchar |  | E-posta kullanıcı adı * |
| `EMAILPASS` | varchar |  | E-posta parolası * |
| `EMAILSERVERPORT` | int |  | E-posta sunucu portu * |
| `USETLS` | smallint |  | TLS kullan * |
| `SSLTYPE` | smallint |  | SSL türü * |
| `LDBBACKUPUSER` | varchar |  | Bulut yedekleme kullanıcısı * |
| `LDBBACKUPUSERPASS` | varchar |  | Bulut yedekleme parolası * |
| `LDBBACKUPDOMAIN` | varchar |  | Bulut yedekleme alan adı * |
| `LDBBACKUPDOMAINIP` | varchar |  |  |
| `LDBBACKUPDATASETID` | varchar |  |  |
| `LDBBACKUPDATASETNAME` | varchar |  |  |
| `LDBBACKUPEXECAVREG` | smallint |  |  |
| `LDBBACKUPWEBSRVURL` | varchar |  | Bulut yedekleme web servis adresi * |
| `LDBBACKUPREPORTLINK` | varchar |  |  |
| `TIGERHR` | smallint |  |  |
| `MAXDOPNR` | smallint |  |  |
| `LICCHECKDATE` | datetime |  | Lisans kontrol tarihi * |
| `TIGERHRABSENCE` | smallint |  |  |
| `EBOOKVERS` | int |  | e-Defter sürümü * |
| `EBEYANNAMEVERS` | int |  | e-Beyanname sürümü * |


## L_CAPISITE

Veri merkezi (site) ve lisans bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NAME` | varchar |  | Ad/açıklama |
| `CURFLG` | smallint |  |  |
| `PROGID` | smallint |  | Program kimliği * |
| `SERIAL` | int |  | Seri numarası * |
| `LICENCESTR` | varchar |  | Lisans bilgisi * |

Sistem alanları: `SITEID`

**İndeksler:** `SITEID`; `NAME`


## L_CAPIUPDATE

Güncelleme zamanı *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATE_` | datetime |  | Tarih |
| `HR` | smallint |  | Saat * |
| `MIN_` | smallint |  | Dakika * |
| `SEC` | smallint |  | Saniye * |
| `MSEC` | smallint |  | Milisaniye * |
| `UPDATES` | varchar |  |  |

**İndeksler:** `UPDATES`


## L_CAPIVERS

Veritabanı sürümleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NR` | smallint |  | Numara * |
| `FIRMNR` | smallint |  | Firma Numarası |
| `MAJDBVERS` | smallint |  | Veritabanı ana sürümü * |
| `MINDBVERS` | smallint |  | Veritabanı alt sürümü * |
| `RELDBVERS` | smallint |  | Veritabanı yayın sürümü * |

**İndeksler:** `FIRMNR` + `NR`


## L_FIRMPARAMS

Firma parametreleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `MODULENR` | smallint |  | Modül numarası |
| `GROUPNR` | smallint |  | Grup numarası |
| `CODE` | varchar |  | Kod |
| `VALUE` | varchar |  | Değer * |

**İndeksler:** `FIRMNR` + `CODE`


## LG_XXX_APPPARAM

Kullanıcı arayüz parametreleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `TOPTENTYPE` | smallint |  |  |
| `TOPTENINTERVAL` | float |  |  |
| `ITEMTREEVIEW` | smallint |  | Malzeme ağaç görünümü * |
| `CLTREEVIEW` | smallint |  | Cari hesap ağaç görünümü * |
| `BDGTTREEVIEW` | smallint |  | Bütçe ağaç görünümü * |
| `PAYDATETYPE` | smallint |  |  |
| `ITMCHARVIEW` | smallint |  |  |
| `VARCHARVIEW` | smallint |  |  |
| `ITMLIVEAPPLY` | smallint |  |  |
| `VARLIVEAPPLY` | smallint |  |  |
| `SRVTREEVIEW` | smallint |  | Hizmet ağaç görünümü * |
| `BTTMSPRDTGRPH` | smallint |  |  |
| `BTTMPPRDTGRPH` | smallint |  |  |
| `BTTMCLGRPH` | smallint |  |  |
| `BTTMCUSTGRPH` | smallint |  |  |
| `GNRLSALESGRPH` | smallint |  |  |

**İndeksler:** `USERNR`


## LG_XXX_GENMODP

Genel modül parametreleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MODULENR` | smallint |  | Modül numarası |
| `LEVEL_` | smallint |  | Seviye |
| `PARENTREF` | int |  | Üst kayıt referansı |
| `OWNERREF` | int |  | Bağlı olduğu kayıt referansı |
| `INDEX_` | int |  | Sıra * |
| `IVALUE` | int |  | Tamsayı değer * |

**İndeksler:** `MODULENR` + `LEVEL_` + `PARENTREF` + `OWNERREF` + `INDEX_`


## LG_XXX_XX_TRANSAC

Dönem onay bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `APPRDATES1` … `APPRDATES20` | int |  | Onay Tarihi (20 alan) |
| `LASTJNDATE` | datetime |  | Son Yevmiye Tarihi |
| `LASTJNUMBER` | int |  | Son Yevmiye No |
| `PERIODNR` | smallint |  | Periyot numarası |
| `PERIODBEGDATE` | datetime |  | Periyot başlama tarihi |
| `PERIODENDDATE` | datetime |  | Periyot kapanış tarihi |


## LG_XXX_XX_PLUGINS

Eklentiler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `INUSE` | smallint |  | Kullanımda |
| `PLGID` | smallint |  | Eklenti kimliği * |
| `PLGNAME` | varchar |  | Eklenti adı * |
| `DESCRIPTION` | varchar |  | Açıklama |
| `VERSION` | varchar |  | Sürüm * |
| `AUTHOR` | varchar |  | Yazar * |
| `LIBNAME` | varchar |  | Kütüphane adı * |

**İndeksler:** `PLGID`


## L_FRMOD

Uyarlanmış form kayıtları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Kayıt referansı |
| `MODULE_` | int |  | Modül * |
| `INFOTYPE` | smallint |  | Bilgi türü * |
| `OBJID` | int |  | Nesne kimliği * |
| `INSTID` | int |  | Örnek kimliği * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `LREF`; `MODULE_` + `INFOTYPE` + `OBJID` + `INSTID`


## L_CDBTMP

Geçici sistem kayıtları (iç kullanım)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Fiziksel adres |
| `MODULE_` | int |  | İç kullanım |
| `INFOTYPE` | smallint |  | İç kullanım |
| `OBJID` | int |  | İç kullanım |
| `INSTID` | int |  | İç kullanım |
| `LDATA` | image |  | İç kullanım |

**İndeksler:** `MODULE_` + `INFOTYPE` + `OBJID` + `INSTID`; `LREF`


## L_BRWSSTAT

Liste ekranı durumları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OWNER` | smallint |  | Sahibi * |
| `BRWNR` | smallint |  |  |
| `DOCTYPE` | smallint |  | Belge türü |
| `ACTIVATED` | smallint |  | Etkin * |
| `CURREF` | int |  |  |
| `IDXNR` | smallint |  |  |
| `STATTYPE` | smallint |  |  |

**İndeksler:** `OWNER` + `BRWNR`


## L_USERWINPREF

Kullanıcı pencere tercihleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `FORMID` | smallint |  | Form kimliği * |
| `TYP` | smallint |  | Tür |

**İndeksler:** `USERNR` + `FORMID` + `TYP`


## L_USERBLOBTABLE

Kullanıcıya ait ikili veriler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `TYP` | smallint |  | Tür |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `USERNR`


## L_USERSDEF

Kullanıcı öndeğerleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `DIVNR` | smallint |  | İşyeri numarası * |
| `DEPTNR` | smallint |  | Bölüm numarası * |
| `FACTNR` | smallint |  | Fabrika numarası * |
| `WHNR` | smallint |  | Ambar numarası * |
| `LINENR` | smallint |  | Satır numarası |


## L_USERCOM

Kullanıcılar arası iletişim istekleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SENDERUSERNR` | smallint |  | Gönderen kullanıcı numarası * |
| `RECEIVERUSERNR` | smallint |  | Alıcı kullanıcı numarası * |
| `COMTYPE` | smallint |  | İletişim türü * |
| `STATUS` | smallint |  | Durum |
| `REQUESTDATE` | varchar |  | İstek tarihi * |
| `STARTDATE` | varchar |  | Başlangıç tarihi |
| `CONFIRMDATE` | varchar |  | Onay tarihi * |
| `INFO` | varchar |  | Bilgi * |


## L_TEXTFAV

Kullanıcının sık kullandığı metinler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `INFO` | varchar |  | Bilgi * |
| `USERNR` | int |  | Kullanıcı numarası |


## L_MESSAGES

Kullanıcı mesajları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRIORITY` | smallint |  | Öncelik |
| `READFLAG` | smallint |  | Okundu işareti * |
| `SENDEDCOPY` | smallint |  |  |
| `DATE_` | datetime |  | Tarih |
| `FROMUSERNR` | smallint |  | Gönderen kullanıcı numarası * |
| `FROMUSER` | varchar |  | Gönderen kullanıcı * |
| `TOUSERNR` | smallint |  | Alıcı kullanıcı numarası * |
| `TOUSER` | varchar |  | Alıcı kullanıcı * |
| `SUBJECT` | varchar |  | Konu * |
| `TIME_` | int |  | Zaman |
| `LDATA` | image |  | İkili veri içeriği * |
| `RELATEDNO` | varchar |  |  |
| `FIRMNR` | smallint |  | Firma Numarası |
| `RELATEDTYP` | smallint |  |  |
| `CARDTYPE` | smallint |  | Kart Türü |
| `RELATEDREF` | int |  |  |
| `OPERATIONMSG` | varchar |  | İşlem mesajı * |
| `OPERATIONTYP` | smallint |  | İşlem türü * |

**İndeksler:** `FROMUSERNR`; `TOUSERNR`; `DATE_` + `TIME_` + `PRIORITY`


## L_MESSAGEATT

Mesaj ekleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MESSAGEREF` | int |  | Mesaj referansı * |
| `ATTIDX` | smallint |  | Ek sırası * |
| `FILENAME` | varchar |  | Dosya adı * |
| `FILESIZE` | float |  | Dosya boyutu * |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `MESSAGEREF`


## L_SMS

SMS görevleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `BEGTIME` | int |  | Başlangıç saati |
| `STATUS` | smallint |  | Durum |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `DEFINITION_` | varchar |  | Açıklama |
| `REPEATTYPE` | smallint |  | Tekrar türü * |
| `REPDATE` | datetime |  | Tekrar tarihi * |
| `REPTIME` | int |  | Tekrar saati * |
| `REPMONTH` | smallint |  | Tekrar ayı * |
| `REPDAY36` | smallint |  | Tekrar günü 36 * |
| `CARDTYPE` | smallint |  | Kart Türü |
| `MISSEDSMSCOUNT` | smallint |  |  |
| `SMSSERVICE` | smallint |  | SMS servisi * |
| `SENDEDSMSCOUNT` | smallint |  |  |
| `SMSFIRMS` | varchar |  |  |
| `SUPPLIERCODE` | varchar |  | Tedarikçi kodu * |
| `SMSUSERS` | varchar |  | SMS kullanıcıları * |
| `SMSLOCK` | smallint |  |  |
| `ISSMS` | smallint |  | SMS gönder * |
| `LASTSMSDAY` | datetime |  |  |
| `GRPCODE` | varchar |  | Grup Kodu |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `BEGDATE` + `BEGTIME`


## L_SMSUSER

SMS kullanıcıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `NAME` | varchar |  | Ad/açıklama |
| `SURNAME` | varchar |  | Soyadı * |
| `TELONE` | varchar |  |  |
| `ACTIVESTATUS` | smallint |  |  |
| `SUPPLIERCONFIRMED` | smallint |  |  |


## L_MDEVICES

Mobil cihazlar *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `IDMUSERID` | varchar |  | IDM kullanıcı kimliği * |
| `DEVICEID` | varchar |  | Cihaz kimliği * |
| `MODEL` | varchar |  | Model * |
| `VERSION` | varchar |  | Sürüm * |
| `OSTYPE` | varchar |  | İşletim sistemi türü * |
| `TOKEN` | varchar |  | Erişim belirteci (token) * |

**İndeksler:** `IDMUSERID`


## LG_XXX_MBLINFOUSER

Mobil bilgilendirme kullanıcıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USERTYPE` | smallint |  | Kullanıcı türü * |
| `CARDREF` | int |  | Kart Referansı |
| `NAME` | varchar |  | Ad/açıklama |
| `SURNAME` | varchar |  | Soyadı * |
| `PHONENUMBER` | varchar |  | Telefon numarası * |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `MBLTYPE` | int |  | Mobil tür * |
| `TCKNO` | varchar |  | T.C. kimlik numarası * |


## LG_XXX_MBLINFOGROUP

Mobil bilgilendirme grupları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `GROUPID` | varchar |  | Grup kimliği * |
| `MBLTYPE` | int |  | Mobil tür * |

**İndeksler:** `CODE` + `MBLTYPE`


## LG_XXX_MBLINFUSRGRPLN

Mobil bilgilendirme kullanıcı/grup bağlantıları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MBLINFUSERREF` | int |  | Mobil bilgilendirme kullanıcısı referansı * |
| `MBLINFGROUPREF` | int |  | Mobil bilgilendirme grubu referansı * |
| `LINENR` | smallint |  | Satır numarası |
| `MBLTYPE` | smallint |  | Mobil tür * |


## L_STATUSINFO

Durum bilgileri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `INFOTYP` | smallint |  | Bilgi türü * |
| `NR` | smallint |  | Numara * |
| `DESCRIPTION` | varchar |  | Açıklama |
| `FROMWHERE` | smallint |  | Kaynağı |
| `LDATA` | image |  | İkili veri içeriği * |

**İndeksler:** `INFOTYP` + `NR` + `FROMWHERE`


## L_WEBPAGE

Web sayfası ayarları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | smallint |  | Firma Numarası |
| `STATUS` | smallint |  | Durum |
| `FINTABUSAGE` | smallint |  |  |
| `COMMUSAGE` | smallint |  |  |
| `REFUSAGE` | smallint |  |  |
| `ITEMUSAGE` | smallint |  |  |
| `ANNUSAGE` | smallint |  |  |
| `CAMPUSAGE` | smallint |  |  |
| `IMAGEINC` | smallint |  | Resim var |
| `WFSTATUS` | int |  | İş akışı durumu |
| `SUBDOMAINNAME` | varchar |  | Alt alan adı * |
| `FIRMINFO` | varchar |  | Firma bilgisi * |
| `TAXNR` | varchar |  | Vergi numarası |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`


## L_EBUSINESS

e-İş (e-business) kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FIRMNR` | int |  | Firma Numarası |
| `PROGID` | int |  | Program kimliği * |
| `PROGSERIALNR` | int |  | Program seri numarası * |
| `PROFILESENDED` | smallint |  |  |
| `PROFILEACTIVE` | smallint |  |  |
| `COMPANYDEPLOYED` | smallint |  |  |
| `COMPANYACTIVE` | smallint |  |  |
| `TRYCOUNT` | smallint |  | Deneme sayısı * |
| `REMINDDATE` | datetime |  | Hatırlatma tarihi * |
| `BLASTDATE` | datetime |  |  |
| `BWEEKCOUNT` | smallint |  |  |


## L_MAPCONFIG

Harita ayarları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `INFOTECHID` | varchar |  |  |
| `CREATIONDATE` | datetime |  | Oluşturulma tarihi * |
| `WARNINGS` | smallint |  | Uyarılar * |
| `ACTIVATED` | smallint |  | Etkin * |


## L_LBSLOADGRPRIGHTS

LBS yükleme yetkileri (grup) *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `GRPNR` | int |  | Grup numarası * |
| `DLLNM` | varchar |  | DLL adı * |
| `STATUS` | smallint |  | Durum |


## L_LBSLOADUSRRIGHTS

LBS yükleme yetkileri (kullanıcı) *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USRNR` | int |  | Kullanıcı numarası * |
| `DLLNM` | varchar |  | DLL adı * |
| `STATUS` | smallint |  | Durum |
| `GRPNR1` … `GRPNR100` | smallint |  | Grup numarası * (100 alan) |


## L_LNGEXCLS

Dil karşılığı kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOCID` | int |  | Doküman kimliği * |
| `DOCREF` | int |  | Belge referansı |
| `FIELDID` | int |  | Alan kimliği * |
| `LANGID` | smallint |  | Dil kimliği * |
| `FIELDCONT` | varchar |  | Alan içeriği * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `DOCID` + `DOCREF` + `FIELDID` + `LANGID`


## L_ORGDOC

Organizasyon dokümanları *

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


## L_TSCONT

Yazdırma/terminal ayarları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PARAMNAME` | varchar |  | Parametre açıklaması |
| `REPORTTYPE` | smallint |  | Rapor türü * |
| `NEWPRINTER` | varchar |  |  |
| `ASCII_SKG` | smallint |  |  |
| `ASCII_KA` | smallint |  |  |
| `ASCII_SS` | smallint |  |  |
| `ASCII_AK` | varchar |  |  |
| `LDATA` | image |  | İkili veri içeriği * |


## L_TSPROPS

Zamanlanmış görev rapor ayarları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TSID` | varchar |  |  |
| `USECUSTOMDIR` | smallint |  |  |
| `USEREPORTNAME` | smallint |  |  |
| `CUSTOMDIR` | varchar |  |  |
| `REPORTNAME` | varchar |  | Rapor adı * |
| `FIRMNR` | smallint |  | Firma Numarası |
| `USERNR` | smallint |  | Kullanıcı numarası |


## LG_XXX_TSKSHELN

Zamanlanmış görev satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TSLEVEL` | smallint |  | Görev seviyesi * |
| `TSPROCESSNAME` | varchar |  | Süreç adı * |
| `TSPROCESSID` | int |  | Süreç kimliği * |
| `TSPARAMS` | varchar |  | Görev parametreleri * |
| `TSWAITTIME` | smallint |  | Bekleme süresi * |
| `TSBEGINALERT` | smallint |  | Başlangıçta uyar * |
| `TSENDALERT` | smallint |  | Bitişte uyar * |
| `LINENR` | smallint |  | Satır numarası |
| `TASKREF` | int |  | Görev referansı * |
| `OLDTASK` | varchar |  |  |
| `APPROXTIME` | varchar |  | Yaklaşık süre * |

**İndeksler:** `TASKREF` + `LINENR` + `LOGICALREF`


## L_GOUSERS

Programa bağlı aktif kullanıcılar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `USRNR` | smallint |  | Kullanıcı No |
| `TERMNR` | smallint |  | Terminal No |
| `LLOGINDATE` | datetime |  | Programa giriş tarihi |
| `LLOGINTIME` | int |  | Programa giriş saati |
| `LLOGOUTDATE` | datetime |  | Programdan çıkış tarihi |
| `LLOGOUTTIME` | int |  | Programdan çıkış saati |
| `ABNTERMS` | int |  | İç kullanım |
| `TDEFERRORS` | int |  | İç kullanım |

**İndeksler:** `USRNR` + `TERMNR` + `LOGICALREF`; `TERMNR` + `USRNR` + `LOGICALREF`


## L_NET

Ağ kilit bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `LOCKSTR` | varchar |  | Lock açıklaması |
| `COUNTER` | int |  | Sayaç |

**İndeksler:** `LOCKSTR`


## LG_NET_XXX

Firma bazında ağ kilit bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `LOCKSTR` | varchar |  | İç kullanım |
| `COUNTER` | int |  | İç kullanım |

**İndeksler:** `LOCKSTR`


## LG_NTLCK

Kayıt kilitleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `LOCKSTR` | varchar |  | Kilit bilgisi * |
| `COUNTER` | int |  | Kontrol Sayısı |
| `SESSIONCODE` | varchar |  | Oturum kodu * |
| `PROGRAMNAME` | varchar |  | Program adı * |

**İndeksler:** `LOCKSTR`; `LOCKSTR`; `LOCKSTR`; `LOCKSTR`; `LOCKSTR`; `LOCKSTR`; `LOCKSTR`


## L_LOG

Sistem logları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `LOGTYPE` | smallint |  | Log türü |
| `LINENR` | int |  | Satır numarası |
| `LINETYPE` | smallint |  | Satır Tipi |
| `LINEEXP` | varchar |  | Satır Açıklaması |
| `MSGNUM1` | int |  | Mesaj Numarası 1 |
| `MSGNUM2` | int |  | Mesaj Numarası 2 |
| `SESSIONCODE` | varchar |  | Oturum kodu * |

**İndeksler:** `LOGTYPE` + `SESSIONCODE` + `LINENR`


## L_ADLOGS

Active Directory logları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ADUSER` | varchar |  | Active Directory kullanıcısı * |
| `ADDATE` | varchar |  | Tarih * |
| `ADTIME` | varchar |  | Saat * |
| `ADMSG` | varchar |  | Mesaj * |
| `ADINFO` | varchar |  | Bilgi * |


## LG_USAGESTAT

Kullanım istatistikleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OBJHASHID` | int |  | Nesne özet kimliği * |
| `USAGECOUNT` | int |  | Kullanım sayısı * |
| `OBJTYPE` | smallint |  | Nesne türü * |
| `OBJNAME` | varchar |  | Nesne adı * |

**İndeksler:** `OBJHASHID`


## L_LDOCNUM_2241TMP

Belge numaralama geçici tablosu *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIRMNR` | int |  | Firma Numarası |
