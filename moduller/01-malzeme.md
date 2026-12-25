# Malzeme Yönetimi Modülü

[← Ana sayfa](../README.md) · 42 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_ITEMS`](#lg_xxx_items) | Malzeme (stok) kartları | 232 |
| [`LG_XXX_XX_STFICHE`](#lg_xxx_xx_stfiche) | Malzeme fişleri ve irsaliyelerin başlık bilgileri | 151 |
| [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) | Malzeme hareketleri; fatura, irsaliye ve malzeme fişi satırları | 297 |
| [`LG_XXX_XX_STINVTOT`](#lg_xxx_xx_stinvtot) | Malzemelerin günlük ambar toplamları | 42 |
| [`LG_XXX_XX_STINVENS`](#lg_xxx_xx_stinvens) | Malzemelerin aylık alış/satış toplamları | 17 |
| [`LG_XXX_XX_GNTOTST`](#lg_xxx_xx_gntotst) | Malzemelerin ambar bazında genel toplamları | 42 |
| [`LG_XXX_XX_SERILOTN`](#lg_xxx_xx_serilotn) | Seri ve lot numarası tanımları | 23 |
| [`LG_XXX_XX_SLTRANS`](#lg_xxx_xx_sltrans) | Seri/lot ve stok yeri hareketleri | 73 |
| [`LG_XXX_INVDEF`](#lg_xxx_invdef) | Malzemenin ambar bazındaki parametreleri (asgari, azami, güvenlik stoku) | 15 |
| [`LG_XXX_LOCATION`](#lg_xxx_location) | Ambar içindeki stok yeri tanımları | 22 |
| [`LG_XXX_LOCATIONSFOR`](#lg_xxx_locationsfor) | Kayıtlara bağlı stok yeri/ambar tanımları * | 8 |
| [`LG_XXX_ITEMSUBS`](#lg_xxx_itemsubs) | Alternatif (ikame) malzemeler | 17 |
| [`LG_XXX_ITMCLSAS`](#lg_xxx_itmclsas) | Malzeme ve malzeme sınıfı bağlantıları | 7 |
| [`LG_XXX_STCOMPLN`](#lg_xxx_stcompln) | Karma koli satırları | 25 |
| [`LG_XXX_CHARCODE`](#lg_xxx_charcode) | Malzeme özellik kodları | 23 |
| [`LG_XXX_CHARVAL`](#lg_xxx_charval) | Malzeme özelliklerinin alabileceği değerler | 5 |
| [`LG_XXX_CHARASGN`](#lg_xxx_charasgn) | Malzemeye atanan özellikler | 7 |
| [`LG_XXX_SELCHVAL`](#lg_xxx_selchval) | Malzemeye atanan özellik değerleri | 3 |
| [`LG_XXX_CHARSET`](#lg_xxx_charset) | Özellik setleri | 20 |
| [`LG_XXX_CHARSETASGN`](#lg_xxx_charsetasgn) | Özellik setindeki özellikler | 7 |
| [`LG_XXX_ITEMCATEGORY`](#lg_xxx_itemcategory) | Malzeme kategorileri | 23 |
| [`LG_XXX_ITEMCATEGORYLINE`](#lg_xxx_itemcategoryline) | Kategoriye bağlı malzemeler | 4 |
| [`LG_XXX_ITEMOBTAINLIMIT`](#lg_xxx_itemobtainlimit) | Malzeme temin limitleri * | 5 |
| [`LG_XXX_ITMLVLTMP`](#lg_xxx_itmlvltmp) | Stok seviyesi şablonları | 25 |
| [`LG_XXX_ITMLVLTMPLN`](#lg_xxx_itmlvltmpln) | Stok seviyesi şablonu satırları | 19 |
| [`LG_XXX_MARK`](#lg_xxx_mark) | Marka tanımları | 18 |
| [`LG_XXX_MARKET`](#lg_xxx_market) | Malzemenin market bilgileri (terazi, reyon, KDV departmanı) | 10 |
| [`LG_XXX_WHLIST`](#lg_xxx_whlist) | Ambar listeleri | 42 |
| [`LG_XXX_AUTOCTEMPLATE`](#lg_xxx_autoctemplate) | Otomatik kod oluşturma şablonları * | 14 |
| [`LG_XXX_XX_QPRODUCT`](#lg_xxx_xx_qproduct) | Hızlı üretim fişleri | 53 |
| [`LG_XXX_XX_QPRODLINE`](#lg_xxx_xx_qprodline) | Hızlı üretim fişi satırları | 27 |
| [`LG_XXX_XX_PACKAGEFICHE`](#lg_xxx_xx_packagefiche) | Paketleme/koli fişleri | 32 |
| [`LG_XXX_XX_PACKAGEFCLN`](#lg_xxx_xx_packagefcln) | Paketleme fişi satırları | 23 |
| [`LG_XXX_XX_PACKAGEASGN`](#lg_xxx_xx_packageasgn) | Paketlerin fiş ve hareketlerle eşleşmeleri | 13 |
| [`LG_XXX_XX_INVENVAL`](#lg_xxx_xx_invenval) | Envanter değerleme fişleri | 21 |
| [`LG_XXX_XX_INVENVALLN`](#lg_xxx_xx_invenvalln) | Envanter değerleme satırları | 29 |
| [`LG_XXX_XX_STLNIOPEGGING`](#lg_xxx_xx_stlniopegging) | Giriş ve çıkış hareketlerinin eşleşmeleri | 11 |
| [`LG_XXX_XX_STFEXCH`](#lg_xxx_xx_stfexch) | Malzeme fişi toplamlarının ek döviz karşılıkları * | 29 |
| [`LG_XXX_XX_STLINEEXCH`](#lg_xxx_xx_stlineexch) | Malzeme hareketi tutarlarının ek döviz karşılıkları * | 22 |
| [`LG_XXX_XX_STFCEXTINF`](#lg_xxx_xx_stfcextinf) | Malzeme fişi ek bilgileri (Intrastat) * | 5 |
| [`LG_XXX_PTSNOTICE`](#lg_xxx_ptsnotice) | Paket transfer sistemi (PTS) bildirimleri * | 20 |
| [`LG_XXX_PERFTEST`](#lg_xxx_perftest) | Performans testi kayıtları * | 231 |

## LG_XXX_ITEMS

Malzeme (stok) kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACTIVE` | smallint |  | Malzeme Kartı Durumu (0: Aktif, 1: Pasif) |
| `CARDTYPE` | smallint |  | Malzeme Kartı Türü (1: (TM) Ticari Mal; 2: (KK) Karma Koli; 3: (DM) Depozitolu Mal; 4: (SK) Sabit Kıymet; 10: (HM) Hammadde; 11: (YM) Yarı Mamul; 12: (MM) Mamul; 13: (TK) Tüketim Malı; 20: (MS) Malzeme Sınıfı (Genel); 21: (MT) Malzeme Sınıfı (Tablolu)) |
| `CODE` | varchar | 25 | Malzeme Kartı Kodu |
| `NAME` | varchar | 51 | Malzeme Kartı Açıklaması |
| `STGRPCODE` | varchar | 17 | Malzeme Grup Kodu |
| `PRODUCERCODE` | varchar | 25 | Üretici Kodu |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `CLASSTYPE` | smallint |  | Sınıf türü (0: Malzeme, 20: Malzeme sınıfı) |
| `PURCHBRWS` | smallint |  | Satın alma kullanım (0: Hayır, 1: Evet) |
| `SALESBRWS` | smallint |  | Satış kullanım (0: Hayır, 1: Evet) |
| `MTRLBRWS` | smallint |  | Malzeme yönetimi kullanım (0: Hayır, 1: Evet) |
| `VAT` | float |  | KDV |
| `PAYMENTREF` | int |  | Ödeme Planı Referansı PAYPLANS |
| `TRACKTYPE` | smallint |  | İzleme Yöntemi (0: İzleme Yapılmayacak, 1- Lot Numarasına Göre, 2- Seri Numarasına Göre) |
| `LOCTRACKING` | smallint |  | Stok Yeri Takibi (1: Evet, 0: Hayır) |
| `TOOL` | smallint |  | Araç (1: Evet, 0: Hayır) |
| `AUTOINCSL` | smallint |  | Otomatik Lot/Seri Numarası Artırımı (1: Evet, 0: Hayır) |
| `DIVLOTSIZE` | smallint |  | Bölünebilir Lot Büyüklüğü (1: Evet, 0: Hayır) |
| `SHELFLIFE` | float |  | Raf Ömrü |
| `SHELFDATE` | smallint |  | Son Kullanma Tarihi (0: Gün, 1- Hafta, 2- Ay, 3- Yıl) |
| `DOMINANTREFS1` | int |  | Genel Bilgiler (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS2` | int |  | Ambar Parametreleri (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS3` | int |  | Fabrika Parametreleri (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS4` | int |  | İş İstasyonu Parametreleri (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS5` | int |  | Birimler (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS6` | int |  | Fiyatlar (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS7` | int |  | Tablolu Malzeme Sınıfı Referansı |
| `DOMINANTREFS8` | int |  | Müşteri/Tedarikçi Bağlantıları (Üst Malzeme Sınıfı Referansı) |
| `DOMINANTREFS9` | int |  | Genel Muhasebe Hesabı Kodları (Üst Malzeme Sınıfı Referansı) |
| `DOMINANTREFS10` | int |  | Kalite Kontrol Kriteri Setleri (Üst Malzeme Sınıfı Referansı) |
| `DOMINANTREFS11` | int |  | Reçete Bağlantıları (Üst Malzeme Sınıfı Referansı) |
| `DOMINANTREFS12` | int |  | Rezerve (kullanılmıyor) |
| `IMAGEINC` | smallint |  | Resim İçeriyor (1: Evet, 0: Hayır) |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir (1: Evet, 0: Hayır) |
| `DEPRTYPE` | smallint |  | Amortisman Türü |
| `DEPRRATE` | float |  | Amortisman Oranı |
| `DEPRDUR` | smallint |  | Amortisman Süresi |
| `SALVAGEVAL` | float |  | Hurda Değeri |
| `REVALFLAG` | smallint |  | Değerlenebilir (UFRS) (0: Hayır, 1: Evet) |
| `REVDEPRFLAG` | smallint |  | Değerleme amortismanı (UFRS) (0: Hayır, 1: Evet) |
| `PARTDEP` | smallint |  | Kıst amortisman (UFRS) (0: Hayır, 1: Evet) |
| `DEPRTYPE2` | smallint |  | Ulusal Amortisman Türü |
| `DEPRRATE2` | float |  | Ulusal Amortisman Oranı |
| `DEPRDUR2` | smallint |  | Ulusal Amortisman Süresi |
| `REVALFLAG2` | smallint |  | Değerlenebilir (VUK) (0: Hayır, 1: Evet) |
| `REVDEPRFLAG2` | smallint |  | Değerleme amortismanı (VUK) (0: Hayır, 1: Evet) |
| `PARTDEP2` | smallint |  | Kıst amortisman (VUK) (0: Hayır, 1: Evet) |
| `APPROVED` | smallint |  | Onay bilgisi (0: Onaysız, 1: Onaylı) |
| `UNITSETREF` | int |  | Birim Seti Kayıt Referansı |
| `QCCSETREF` | int |  | Kalite Kontrol Kriter Seti Referansı |
| `DISTAMOUNT` | float |  | Tablolu Malzeme Sınıfı Dağıtım Miktarı |
| `UNIVID` | varchar | 25 | Kayıt kodu (yabancı dil) |
| `DISTLOTUNITS` | smallint |  | Lot birimleri dağıtılabilir (0: Hayır, 1: Evet) |
| `COMBLOTUNITS` | smallint |  | Lot birimleri birleştirilebilir (0: Hayır, 1: Evet) |
| `WFSTATUS` | int |  | İş akışı durumu |
| `DISTPOINT` | float |  | Dağıtım Noktası |
| `CAMPPOINT` | float |  | Kampanya Puanı |
| `CANUSEINTRNS` | smallint |  | Hareketlerde Kullanılabilir (1: Evet 0: Hayır) |
| `ISONR` | varchar | 11 | Malzeme ISO Numarası |
| `GROUPNR` | varchar | 9 | Intrastat Numarası |
| `PRODCOUNTRY` | varchar | 13 | Üretildiği Ülke |
| `ADDTAXREF` | int |  | Ek Vergi Referansı |
| `QPRODAMNT` | float |  | Hızlı Üretim Miktarı |
| `QPRODUOM` | int |  | Hızlı Üretim Birimi |
| `QPRODSRCINDEX` | smallint |  | Hızlı Üretim Ambarı |
| `EXTACCESSFLAGS` | int |  | 1. E-iş ortamında erişilebilir 2. Satış noktalarında erişilebilir |
| `PACKET` | smallint |  | Paket malzeme (0: Hayır, 1: Evet) |
| `SALVAGEVAL2` | float |  | Uluslararası Hurda Değeri |
| `SELLVAT` | float |  | Satışlar KDV Oranı |
| `RETURNVAT` | float |  | İade KDV Oranı |
| `LOGOID` | varchar | 25 | Logo ID |
| `LIDCONFIRMED` | smallint |  | Logo ID onay durumu (0: Onaysız, 1: Onaylı) |
| `GTIPCODE` | varchar | 25 | GTIP Kodu |
| `EXPCTGNO` | varchar | 25 | İhracat Kategori Numarası |
| `B2CCODE` | varchar | 25 | E-Mağaza Kodu |
| `MARKREF` | int |  | Marka referansı |
| `IMAGE2INC` | smallint |  | İkinci resim var mı (0: Hayır, 1: Evet) |
| `AVRWHDURATION` | float |  | Stokta Kalma Süresi |
| `EXTCARDFLAGS` | int |  | Firma İlişkisi |
| `MINORDAMOUNT` | float |  | Asgari Sipariş |
| `FREIGHTPLACE` | varchar | 51 | Sevkiyat Çıkış Yeri |
| `FREIGHTTYPCODE1` | varchar | 13 | Sevkiyat Türü1 |
| `FREIGHTTYPCODE2` | varchar | 13 | Sevkiyat Türü2 |
| `FREIGHTTYPCODE3` | varchar | 13 | Sevkiyat Türü3 |
| `FREIGHTTYPCODE4` | varchar | 13 | Sevkiyat Türü4 |
| `FREIGHTTYPCODE5` | varchar | 13 | Sevkiyat Türü5 |
| `FREIGHTTYPCODE6` | varchar | 13 | Sevkiyat Türü6 |
| `FREIGHTTYPCODE7` | varchar | 13 | Sevkiyat Türü7 |
| `FREIGHTTYPCODE8` | varchar | 13 | Sevkiyat Türü8 |
| `FREIGHTTYPCODE9` | varchar | 13 | Sevkiyat Türü9 |
| `FREIGHTTYPCODE10` | varchar | 13 | Sevkiyat Türü10 |
| `STATECODE` | varchar | 13 | Eyalet Kodu |
| `STATENAME` | varchar | 41 | Eyalet İsmi |
| `EXPCATEGORY` | varchar | 25 | İhraç Kategorisi |
| `LOSTFACTOR` | float |  | Fire Faktörü |
| `TEXTINCENG` | smallint |  | İngilizce açıklama var mı (0: Hayır, 1: Evet) |
| `EANBARCODE` | varchar | 25 | Ürün Barkodu (EAN) |
| `DEPRCLASSTYPE` | varchar | 31 | Hizmet Kartları |
| `WFLOWCRDREF` | int |  | İş Akışı Kartı |
| `SELLPRVAT` | float |  | Satış perakende KDV oranı (%) |
| `RETURNPRVAT` | float |  | İade perakende KDV oranı (%) |
| `LOWLEVELCODES1` … `LOWLEVELCODES10` | int |  | Düşük seviye kodu (10 alan) |
| `ORGLOGOID` | varchar |  | Orijinal Logo ID |
| `QPRODDEPART` | smallint |  | Üretim departmanı |
| `CANCONFIGURE` | smallint |  | Konfigürasyona izin ver (0: Hayır, 1: Evet) |
| `CHARSETREF` | int |  | Karakteristik seti referansı |
| `CANDEDUCT` | smallint |  | İndirim uygulanabilir (0: Hayır, 1: Evet) |
| `CONSCODEREF` | int |  | Tüketim kodu referansı |
| `SPECODE2` | varchar |  | Özel kod 2 |
| `SPECODE3` | varchar |  | Özel kod 3 |
| `SPECODE4` | varchar |  | Özel kod 4 |
| `SPECODE5` | varchar |  | Özel kod 5 |
| `EXPENSE` | smallint |  | Masraf kartı (0: Hayır, 1: Evet) |
| `ORIGIN` | varchar |  | Menşei |
| `NAME2` | varchar |  | Malzeme açıklaması 2 |
| `COMPKDVUSE` | smallint |  | Kompozit KDV kullan (0: Hayır, 1: Evet) |
| `USEDINPERIODS` | smallint |  | Kullanılan dönemler |
| `EXIMTAX1` … `EXIMTAX5` | float |  | İthalat/ihracat vergisi (5 alan) |
| `PRODUCTLEVEL` | smallint |  | Ürün seviyesi |
| `APPSPEVATMATRAH` | smallint |  | Özel matrah uygula (0: Hayır, 1: Evet) |
| `NAME3` | varchar |  | Malzeme açıklaması 3 |
| `FACOSTKEYS` | smallint |  | Maliyet anahtarları |
| `KKLINESDISABLE` | smallint |  | KK satırları devre dışı (0: Hayır, 1: Evet) |
| `APPROVE` | smallint |  | Onay (0: Onaysız, 1: Onaylı) |
| `APPROVEDATE` | datetime |  | Onay tarihi |
| `GLOBALID` | varchar |  | Global ID |
| `SALEDEDUCTPART1` | smallint |  | Satış tevkifat oranı 1 |
| `SALEDEDUCTPART2` | smallint |  | Satış tevkifat oranı 2 |
| `PURCDEDUCTPART1` | smallint |  | Satın alma tevkifat oranı 1 |
| `PURCDEDUCTPART2` | smallint |  | Satın alma tevkifat oranı 2 |
| `CATEGORYID` | varchar |  | Kategori ID |
| `CATEGORYNAME` | varchar |  | Kategori adı |
| `KEYWORD1` … `KEYWORD5` | varchar |  | Anahtar kelime (5 alan) |
| `GUID` | varchar |  | Tekil kimlik numarası (GUID) |
| `DEMANDMEETSORTFLD1` … `DEMANDMEETSORTFLD5` | varchar |  | Talep karşılama sıralama alanı (5 alan) |
| `DEDUCTCODE` | varchar |  | Tevkifat kodu |
| `PROJECTREF` | int |  | Proje referansı - PROJECT |
| `NAME4` | varchar |  | Malzeme açıklaması 4 |
| `QPRODSUBAMNT` | float |  | Alt üretim miktarı |
| `QPRODSUBUOM` | int |  | Alt üretim birimi |
| `QPRODSUBSRCINDEX` | smallint |  | Alt üretim kaynak indeksi |
| `QPRODSUBDEPART` | smallint |  | Alt üretim departmanı |
| `PORDAMNTTOLERANCE` | float |  | Satın alma sipariş miktar toleransı |
| `SORDAMNTTOLERANCE` | float |  | Satış sipariş miktar toleransı |
| `MULTIADDTAX` | smallint |  | Çoklu ek vergi (0: Hayır, 1: Evet) |
| `CPACODE` | varchar |  | CPA kodu (Ürün Sınıflandırması) |
| `PUBLICCOUNTRYREF` | int |  | Ülke referansı |
| `FAUSEFULLIFECODE` | varchar |  | Faydalı ömür kodu (UFRS) |
| `FAUSEFULLIFECODE2` | varchar |  | Faydalı ömür kodu (VUK) |
| `MOLD` | smallint |  | Kalıp malzeme (0: Hayır, 1: Evet) |
| `MOLDLIFETRACKTYPE` | smallint |  | Kalıp ömür takip tipi |
| `MOLDUSAGELIFE` | float |  | Kalıp kullanım ömrü |
| `MOLDFACTOR` | smallint |  | Kalıp faktörü |
| `MOLDMAINTNUMBER` | int |  | Kalıp bakım numarası |
| `MOLDMAINTLIFETYPE` | smallint |  | Kalıp bakım ömür tipi |
| `MOLDMAINTLIFE` | float |  | Kalıp bakım ömrü |
| `MOLDLIFEASRATIO` | smallint |  | Kalıp ömrü oran olarak (0: Hayır, 1: Evet) |
| `MOLDMAINTTYPE` | smallint |  | Kalıp bakım tipi |
| `MOLDMAINTBEGDATE` | datetime |  | Kalıp bakım başlangıç tarihi |
| `MOLDMAINTPERIOD` | float |  | Kalıp bakım periyodu |
| `MOLDMAINTPERUNIT` | smallint |  | Kalıp bakım periyot birimi |
| `OBTAINTYPE` | smallint |  | Temin tipi (0: Satın alma, 1: Üretim) |
| `GAINTYPE` | smallint |  | Kazanç tipi |
| `FORECASTCODE` | varchar |  | Tahmin kodu |
| `SALESLIMITQUANTITY` | float |  | Satış limit miktarı |
| `NODISCOUNT` | smallint |  | İndirim uygulanmaz (0: İndirim uygulanır, 1: İndirim uygulanmaz) |
| `LEVELCONTROL` | smallint |  | Seviye kontrolü (0: Hayır, 1: Evet) |
| `NOTIFYCRDREF` | int |  | Bildirim kartı referansı |
| `UETDSTRANSPORTTYPE` | smallint |  | U-ETDS taşıma türü |
| `UETDSLOADTYPE` | varchar |  | U-ETDS yük türü kodu |
| `UETDSLOADTYPEDEF` | varchar |  | U-ETDS yük türü tanımı |
| `UETDSTRANSPORTMODE` | smallint |  | U-ETDS taşıma modu |
| `UETDSUNCODE` | varchar |  | U-ETDS UN tehlikeli madde kodu |
| `UETDSUNDEF` | varchar |  | U-ETDS UN tehlikeli madde tanımı |
| `UETDSLOADUNIT` | varchar |  | U-ETDS yük birimi |
| `TSENR` | varchar |  | TSE numarası |
| `PAYERNAME` | varchar |  | Ödeyici adı |
| `PAYERSUBTITLE` | varchar |  | Ödeyici alt başlık |
| `PAYERBARCODE` | varchar |  | Ödeyici barkod |
| `PAYERPURCHPRICE` | float |  | Ödeyici alış fiyatı |
| `PAYERSALESPRICE` | float |  | Ödeyici satış fiyatı |
| `PAYERID` | varchar |  | Ödeyici ID |
| `PAYERACTIVE` | smallint |  | Ödeyici aktif (0: Pasif, 1: Aktif) |
| `PURCHDEDUCTCODE` | varchar |  | Satın alma tevkifat kodu |
| `EXIMREGTYPREF` | int |  | İthalat/ihracat rejim tip referansı |
| `PROFITMARGINRATE` | float |  | Kar marjı oranı |
| `ORDCMPRICETYPECODE` | varchar |  | Sipariş kampanya fiyat tipi kodu |
| `PURCHDISPRATETOT` | float |  | Satın alma toplam indirim oranı |
| `SALESDISPRATETOT` | float |  | Satış toplam indirim oranı |
| `ADDTAXPURCHBRWS` | smallint |  | Ek vergi satın alma kullanımı (0: Hayır, 1: Evet) |
| `ADDTAXSALESBRWS` | smallint |  | Ek vergi satış kullanımı (0: Hayır, 1: Evet) |
| `DRAFTOFFERBRWS` | smallint |  | Taslak teklif kullanımı (0: Hayır, 1: Evet) |
| `PRODCLREF` | int |  | Ürün sınıfı referansı |
| `TIBBICIHAZ` | smallint |  | Tıbbi cihaz (0: Hayır, 1: Evet) |
| `GTIN_UNO` | varchar |  | GTIN/UNO numarası (Global Ticari Tanımlama) |
| `BUFFER` | smallint |  | Tampon süre/miktar * † |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `DOMINANTREFS1` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS2` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS3` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS4` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS5` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS6` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS8` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS9` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS10` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DOMINANTREFS11` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `QCCSETREF` | [`LG_XXX_QCSET`](20-kalite-kontrol.md#lg_xxx_qcset) |  |
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](25-vergi-ve-beyanname.md#lg_xxx_addtax) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) |  |
| `MARKREF` | [`LG_XXX_MARK`](#lg_xxx_mark) | * |
| `CHARSETREF` | [`LG_XXX_CHARSET`](#lg_xxx_charset) | * |
| `CONSCODEREF` | [`L_CONSCODES`](23-dis-ticaret.md#l_conscodes) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

**İndeksler:** `CODE`; `NAME` + `LOGICALREF`; `PRODUCERCODE` + `LOGICALREF`; `STGRPCODE` + `LOGICALREF`; `CLASSTYPE` + `ACTIVE` + `CODE` + `LOGICALREF`; `CLASSTYPE` + `NAME` + `ACTIVE` + `LOGICALREF`; `CLASSTYPE` + `ACTIVE` + `LOGICALREF` + `CODE` + `PURCHBRWS`; `CLASSTYPE` + `ACTIVE` + `LOGICALREF` + `SALESBRWS` + `CODE`; `CLASSTYPE` + `ACTIVE` + `LOGICALREF` + `MTRLBRWS` + `CODE`; `UNITSETREF` + `LOGICALREF`; `CLASSTYPE` + `NAME` + `ACTIVE` + `LOGICALREF` + `PURCHBRWS`; `CLASSTYPE` + `NAME` + `ACTIVE` + `LOGICALREF` + `SALESBRWS`; `CLASSTYPE` + `NAME` + `ACTIVE` + `LOGICALREF` + `SALESBRWS` + `MTRLBRWS`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_XX_STFICHE

Malzeme fişleri ve irsaliyelerin başlık bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `GRPCODE` | smallint |  | Grup Kodu (1: Satınalma; 2: Satış; 3: Malzeme Yönetimi) |
| `TRCODE` | smallint |  | Fiş türü (1: Mal alım irsaliyesi, 2: Per. sat. iade irs., 3: Topt.sat. iade irs., 4: Kons. çıkış iade irs., 5: Konsinye giriş irs., 6: Alım iade irs., 7: Perakende satış irs., 8: Toptan satış irs., 9: Konsinye çıkış irs., 10: Konsinye giriş iade irs., 11: Fire fişi, 12: Sarf fişi, 13: üretimden giriş fişi, 14: Devir fişi, 25: Ambar fişi, 26: Müstahsil irs., 50: Sayım Fazlası Fişi, 51: Sayım Eksiği Fişi) |
| `IOCODE` | smallint |  | Girdi/Çıktı kodu (TRCODE=1,2,3,4,5,13,14,15,16,17,18,19,26,30,31,32,33,34,50; IOCODE=1; TRCODE=25; IOCODE=2; TRCODE=6,7,8,9,10,11,12,20,21,22,23,24,35,36,37,38,39,51; IOCODE=3; 1: Girdi; 2: Ambar; 3: Çıktı) |
| `FICHENO` | varchar | 17 | Fiş Numarası |
| `DATE_` | datetime |  | Fiş Tarihi |
| `FTIME` | int |  | Fiş Zamanı |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `INVNO` | varchar | 17 | Fatura Numarası |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `INVOICEREF` | int |  | Fatura Referansı |
| `CLIENTREF` | int |  | Cari Hesap Referansı |
| `RECVREF` | int |  | Müşteri Cari Hesap Referansı |
| `ACCOUNTREF` | int |  | Muhasebe hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi Referansı |
| `PRODORDERREF` | int |  | Üretim Emri Referansı |
| `PORDERFICHENO` | varchar | 17 | Üretim Emri Fiş Numarası |
| `SOURCETYPE` | smallint |  | Kaynak türü (0: Ambar, 1: İş İstasyonu) |
| `SOURCEINDEX` | smallint |  | Çıkış (Kaynak) Ambar Numarası |
| `SOURCEWSREF` | int |  | Kaynak İş İstasyonu Referansı |
| `SOURCEPOLNREF` | int |  | Kaynak İş Emri Referansı |
| `SOURCECOSTGRP` | smallint |  | Kaynak Ambar Maliyet Grubu |
| `DESTTYPE` | smallint |  | Hedef türü (0: Ambar, 1: İş İstasyonu) |
| `DESTINDEX` | smallint |  | Giriş (Hedef) Ambar Numarası |
| `DESTWSREF` | int |  | Hedef İş İstasyonu Referansı |
| `DESTPOLNREF` | int |  | Hedef İş Emri Referansı |
| `DESTCOSTGRP` | smallint |  | Hedef Ambar Maliyet Grubu |
| `FACTORYNR` | smallint |  | Fabrika |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `COMPBRANCH` | smallint |  | Giriş İşyeri (Ambar Transfer Fişleri) |
| `COMPDEPARTMENT` | smallint |  | Giriş Bölüm (Ambar Transfer Fişleri) |
| `COMPFACTORY` | smallint |  | Giriş Fabrika (Ambar Transfer Fişleri) |
| `PRODSTAT` | smallint |  | Durumu (0: Güncel, 1: Planlanan) |
| `DEVIR` | smallint |  | Açılış |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `BILLED` | smallint |  | Faturalanmış |
| `ACCOUNTED` | smallint |  | Muhasebeleşmiş |
| `UPDCURR` | smallint |  | İç kullanım |
| `INUSE` | smallint |  | Kullanımda |
| `INVKIND` | smallint |  | Fatura Türü |
| `ADDDISCOUNTS` | float |  | Ek İndirimler |
| `TOTALDISCOUNTS` | float |  | Toplam İndirimler |
| `TOTALDISCOUNTED` | float |  | İndirimler Satır Toplamı |
| `ADDEXPENSES` | float |  | Ek Masraflar |
| `TOTALEXPENSES` | float |  | Toplam Masraflar |
| `TOTALDEPOZITO` | float |  | Toplam Depozito |
| `TOTALPROMOTIONS` | float |  | Toplam Promosyonlar |
| `TOTALVAT` | float |  | Toplam KDV |
| `GROSSTOTAL` | float |  | Toplam |
| `NETTOTAL` | float |  | Net Toplam |
| `GENEXP1` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP2` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP3` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP4` | varchar | 51 | Fiş Genel Açıklaması |
| `REPORTRATE` | float |  | RD Kuru |
| `REPORTNET` | float |  | RD Tutarı |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `FICHECNT` | smallint |  | Faturalanacak İrsaliye |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `CANCELLEDACC` | smallint |  | Muhasebeleştirme iptal (0: Hayır 1: Evet) |
| `SHPTYPCOD` | varchar | 13 | Teslimat Şekli |
| `SHPAGNCOD` | varchar | 13 | Taşıyıcı Kodu |
| `TRACKNR` | varchar | 17 | Paket/Koli No |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `SHIPINFOREF` | int |  | Teslimat Bilgisi referansı |
| `DISTORDERREF` | int |  | Dağıtım Emri Referansı |
| `SENDCNT` | smallint |  | Gönderilenlerin Sayısı |
| `DLVCLIENT` | smallint |  | Teslimat Adresi Müşteri Tipi |
| `DOCTRACKINGNR` | varchar | 21 | Belge İzleme Numarası |
| `ADDTAXCALC` | smallint |  | Hesaplanan Ek Vergi |
| `TOTALADDTAX` | float |  | Ek Vergi Toplamı |
| `UGIRTRACKINGNO` | varchar | 17 | Üretimden Giriş Fişi Bağlantılı İzleme Numarası |
| `QPRODFCREF` | int |  | Malzeme Fişleri Referansı |
| `VAACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `VACENTERREF` | int |  | Masraf Merkezi Referansı |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi |
| `FROMEXIM` | smallint |  | İthalat - İhracat İlişkisi |
| `FRGTYPCOD` | varchar | 13 | Nakliye Türü Kodu (İthalat / İhracat) |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İD Kuru |
| `TRNET` | float |  | İD Net Tutar |
| `EXIMWHFCREF` | int |  | İthalat / İhracat Ambar Fişi Referansı |
| `EXIMFCTYPE` | smallint |  | İthalat / İhracat Fiş Türü |
| `MAINSTFCREF` | int |  | Ana malzeme fişi referansı |
| `FROMORDWITHPAY` | smallint |  | Ödemeli / Ödemesiz Sipariş? |
| `PROJECTREF` | int |  | Proje Referansı |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı |
| `STATUS` | smallint |  | Durumu |
| `UPDTRCURR` | smallint |  | Güncellenen İşlem Dövizi |
| `EDESPATCH` | smallint |  | e-İrsaliye (0: hayır, 1: evet) |
| `EDESPSTATUS` | smallint |  | e-İrsaliye durumu |
| `PROFILEID` | smallint |  | e-Belge senaryosu |
| `DOCTIME` | int |  | Belge saati |
| `GENEXP5` | varchar | 51 | Genel açıklama 5 |
| `GENEXP6` | varchar | 51 | Genel açıklama 6 |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler |
| `DEDUCTIONPART1` | smallint |  | Tevkifat oranı (pay) |
| `DEDUCTIONPART2` | smallint |  | Tevkifat oranı (payda) |
| `GRPFIRMTRANS` | smallint |  | Grup şirketleri arası işlem |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `APPROVE` | smallint |  | Onay durumu |
| `APPROVEDATE` | datetime |  | Onay tarihi |
| `SHIPDATE` | datetime |  | Sevk tarihi |
| `SHIPTIME` | int |  | Sevk saati |
| `RELTRANSFCREF` | int |  | İlişkili fiş referansı |
| `GLOBALID` | varchar | 51 | Global kimlik |
| `TOTALSERVICES` | float |  | Hizmetler toplamı |
| `CAMPAIGNCODE` | varchar | 25 | Kampanya kodu |
| `OFFERREF` | int |  | Teklif referansı |
| `EINVOICETYP` | smallint |  | E-Fatura tipi |
| `EINVOICE` | smallint |  | E-Fatura |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |
| `DOCDATE` | datetime |  | Belge tarihi |
| `DELIVERYCODE` | varchar | 11 | Teslimat kodu |
| `CANCELEXP` | varchar | 251 | İptal açıklaması |
| `CANCELDATE` | datetime |  | İptal tarihi |
| `VATEXCEPTCODE` | varchar | 11 | KDV istisna kodu |
| `VATEXCEPTREASON` | varchar | 201 | KDV istisna sebebi |
| `ATAXEXCEPTCODE` | varchar | 11 | Ek vergi istisna kodu |
| `ATAXEXCEPTREASON` | varchar | 201 | Ek vergi istisna nedeni |
| `MNTORDERFREF` | int |  | Bakım iş emri referansı |
| `OKCFICHE` | smallint |  | ÖKC fişi |
| `ESENDDATE` | datetime |  | E-Belge gönderim tarihi |
| `EPRINTCNT` | smallint |  | E-Belge yazdırılma sayısı |
| `CLNOTREFLAACCREF` | int |  | Cari hesaba yansıtılmayan fiş için muhasebe hesabı referansı |
| `CLNOTREFLACNTRREF` | int |  | Cari hesaba yansıtılmayan fiş için karşı muhasebe hesabı referansı |
| `ESENDTIME` | int |  | E-Belge gönderim saati |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREATEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREADEDDATE`, `RECSTATUS`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `RECVREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRODORDERREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) |  |
| `SOURCEWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `SOURCEPOLNREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `DESTWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `DESTPOLNREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) |  |
| `DISTORDERREF` | [`LG_XXX_XX_DISTORD`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distord) |  |
| `VAACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VACENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) |  |
| `EXIMWHFCREF` | [`LG_XXX_XX_EXIMWHFC`](23-dis-ticaret.md#lg_xxx_xx_eximwhfc) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `MNTORDERFREF` | [`LG_XXX_MNTORDERFICHE`](21-bakim.md#lg_xxx_mntorderfiche) | * |
| `CLNOTREFLAACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

**İndeksler:** `GRPCODE` + `TRCODE` + `FICHENO`; `GRPCODE` + `DATE_` + `IOCODE` + `TRCODE`; `INVOICEREF` + `FICHECNT`; `TRCODE` + `FICHENO`; `DATE_` + `IOCODE` + `TRCODE`; `ACCFICHEREF`; `SALESMANREF` + `DATE_`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_STLINE

Malzeme hareketleri; fatura, irsaliye ve malzeme fişi satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `LINETYPE` | smallint |  | Satır türü (0: Malzeme; 1: Promosyon; 2: İndirim; 3: Masraf; 4: Hizmet; 5: Depozit; 6: Karma koli; 7: Karma koli satırı; 8: Sabit kıymet; 9: Ek Malzeme; 10: Malzeme sınıfı; 11: Fason) |
| `PREVLINEREF` | int |  | Üst Malzeme Sınıfı Satır Referansı |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası |
| `DETLINE` | smallint |  | Malzeme Sınıfı Satır Ayrıntısı (1: Evet, 0: Hayır) |
| `TRCODE` | smallint |  | Bağlı fişin türü (kodlar STFICHE tablosundaki TRCODE ile aynıdır) |
| `DATE_` | datetime |  | Fiş Tarihi |
| `FTIME` | int |  | Fiş Zamanı |
| `GLOBTRANS` | smallint |  | (İndirim, Masraf, Promosyon satırları için) Fiş geneline uygulanan (1: Genel, 0 - Detay) (1: Evet, 0 - Hayır) |
| `CALCTYPE` | smallint |  | (İndirim, Masraf, Promosyon satırları için) Hesaplama türü (0: Yüzde, 1 - Miktar, 2 - Formül) |
| `PRODORDERREF` | int |  | Üretim Emri Referansı |
| `SOURCETYPE` | smallint |  | Kaynak Tipi (0: Ambar, 1- İş İstasyonu) |
| `SOURCEINDEX` | smallint |  | Kaynak Ambar Numarası |
| `SOURCECOSTGRP` | smallint |  | Kaynak Ambar Maliyet Grubu |
| `SOURCEWSREF` | int |  | Kaynak İş İstasyonu Referansı |
| `SOURCEPOLNREF` | int |  | Kaynak İş Emri Referansı |
| `DESTTYPE` | smallint |  | Hedef Türü (0: Ambar, 1- İş istasyonu) |
| `DESTINDEX` | smallint |  | Hedef Ambar Numarası |
| `DESTCOSTGRP` | smallint |  | Hedef Ambar Maliyet Grubu |
| `DESTWSREF` | int |  | Hedef İş İstasyonu Referansı |
| `DESTPOLNREF` | int |  | Hedef İş Emri Referansı |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `IOCODE` | smallint |  | Girdi/Çıktı kodu (1: Girdi; 2: Ambardan giriş; 3: Ambardan çıkış; 4: Çıktı) |
| `STFICHEREF` | int |  | Malzeme fişi referansı |
| `STFICHELNNO` | smallint |  | Malzeme Fişi Satır Numarası |
| `INVOICEREF` | int |  | Fatura referansı |
| `INVOICELNNO` | smallint |  | Fatura Satır Numarası |
| `CLIENTREF` | int |  | Cari Hesap Referansı |
| `ORDTRANSREF` | int |  | Sipariş fiş satırı log. referansı |
| `ORDFICHEREF` | int |  | Sipariş fişi referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `VATACCREF` | int |  | KDV hesabı referansı |
| `VATCENTERREF` | int |  | KDV masraf merkezi referansı |
| `PRACCREF` | int |  | Promosyon hesabı referansı |
| `PRCENTERREF` | int |  | Promosyon masraf merkezi referansı |
| `PRVATACCREF` | int |  | Promosyon KDV'si muhasebe hesabı referansı |
| `PRVATCENREF` | int |  | Promosyon KDV'si masraf merkezi referansı |
| `PROMREF` | int |  | Promosyon kartı referansı |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `SPECODE` | varchar | 17 | Özel Kod |
| `DELVRYCODE` | varchar | 5 | Teslimat Kodu |
| `AMOUNT` | float |  | Miktar |
| `PRICE` | float |  | Birim fiyat |
| `TOTAL` | float |  | Toplam |
| `PRCURR` | smallint |  | Fiyatlandırma dövizi türü |
| `PRPRICE` | float |  | Fiyat (Fiyatlandırma dövizi) |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `REPORTRATE` | float |  | RD Kuru |
| `DISTCOST` | float |  | Satıra Dağıtılan Maliyet |
| `DISTDISC` | float |  | Satıra Dağıtılan İndirim |
| `DISTEXP` | float |  | Satıra Dağıtılan Masraf |
| `DISTPROM` | float |  | Satıra Dağıtılan Promosyon |
| `DISCPER` | float |  | İndirim yüzdesi |
| `LINEEXP` | varchar | 31 | Satır Açıklaması |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Çevrim Katsayısı |
| `UINFO2` | float |  | Çevrim Katsayısı |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `PLNAMOUNT` | float |  | Planlanan miktar |
| `VATINC` | smallint |  | KDV Dahil/Hariç (0: Hariç, 1: Dahil) |
| `VAT` | float |  | KDV |
| `VATAMNT` | float |  | Net KDV Tutarı |
| `VATMATRAH` | float |  | KDV matrahı |
| `BILLEDITEM` | int |  | Faturalanacak Malzeme |
| `BILLED` | smallint |  | Faturalanmış |
| `CPSTFLAG` | smallint |  | Karma Koli Satırı |
| `RETCOSTTYPE` | smallint |  | İade işlemi maliyet türü (0: Çıkış, 1: O anki, 2: Tutar) |
| `SOURCELINK` | int |  | Kaynak Hareketleri Bağlantısı (İade) |
| `RETCOST` | float |  | İade fişi için iade maliyeti |
| `RETCOSTCURR` | float |  | İade fişi için dövizli iade maliyeti |
| `OUTCOST` | float |  | Çıkış fişi maliyeti |
| `OUTCOSTCURR` | float |  | Çıkış fişi dövizli maliyet |
| `RETAMOUNT` | float |  | İade miktarı |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `FAATTRIB` | smallint |  | Sabit Kıymet Kaydı Bağlantı Türü |
| `CANCELLED` | smallint |  | İptal Edilmiş (1: Evet, 0: Hayır) |
| `LINENET` | float |  | Net Satır Toplamı |
| `DISTADDEXP` | float |  | Satıra Dağıtılan Ek Masraf |
| `FADACCREF` | int |  | Sabit Kıymet Birikmiş Amortisman Hesabı |
| `FADCENTERREF` | int |  | Sabit Kıymet Birikmiş Amortisman Masraf Merkezi referansı |
| `FARACCREF` | int |  | Sabit Kıymet Değerleme Hesabı |
| `FARCENTERREF` | int |  | Sabit Kıymet Amortisman Değerleme Masraf Merkezi referansı |
| `DIFFPRICE` | float |  | Fiyat farkı toplamı |
| `DIFFPRCOST` | float |  | Fiyat Farkı Maliyeti |
| `DECPRDIFF` | smallint |  | Fiyat farkı (0: azalan, 1: artan) |
| `LPRODSTAT` | smallint |  | Durumu 0: Güncel, 1: Planlanan |
| `PRDEXPTOTAL` | float |  | Üretimden girişlere eklenmiş toplam masraf fişi |
| `DIFFREPPRICE` | float |  | Toplam fiyat farkı (RD) |
| `DIFFPRCRCOST` | float |  | Fiyat farkıyla oluşan RD maliyeti |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `FAPLACCREF` | int |  | Sabit Kıymet Kar/Zarar Hesabı |
| `FAPLCENTERREF` | int |  | Sabit Kıymet Kar/Zarar Masraf Merkezi referansı |
| `OUTPUTIDCODE` | varchar | 25 | Çıkış izleme kodu |
| `DREF` | int |  | Dağıtım Şablonu referansı |
| `COSTRATE` | float |  | Üretimden giriş fişi satır maliyeti yüzdesi |
| `XPRICEUPD` | smallint |  | İç kullanım |
| `XPRICE` | float |  | İç kullanım |
| `XREPRATE` | float |  | İç kullanım |
| `DISTCOEF` | float |  | Fiyat farkı dağıtım faktörü |
| `TRANSQCOK` | smallint |  | Kalite kontrol işlemi uygunluğu (1: uygun 0: uygun değil) |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `POLINEREF` | int |  | Üretim Emri Satır referansı |
| `PLNSTTRANSREF` | int |  | Planlanan malzeme hareketi referansı |
| `NETDISCFLAG` | smallint |  | Net İndirim Satırı ve Tutar İşareti (evet / hayır) |
| `NETDISCPERC` | float |  | Net İndirim Oranı (%) |
| `NETDISCAMNT` | float |  | Net İndirim Tutarı |
| `VATCALCDIFF` | float |  | Alım faturasında KDV farkı |
| `CONDITIONREF` | int |  | Satınalma / Satış koşulları referansı |
| `DISTORDERREF` | int |  | Dağıtım Emri Referansı |
| `DISTORDLINEREF` | int |  | Dağıtım Emri Satırı referansı |
| `CAMPAIGNREFS1` … `CAMPAIGNREFS5` | int |  | Kampanya Kartı Referansı (5 alan) |
| `POINTCAMPREF` | int |  | Kampanya puanı referansı |
| `CAMPPOINT` | float |  | Kampanya Puanı |
| `PROMCLASITEMREF` | int |  | Promosyon sınıfı referansı (kampanyadan) |
| `CMPGLINEREF` | int |  | Kampanya Satırı Referansı |
| `PLNSTTRANSPERNR` | int |  | Planlanan malzeme hareketi periyot num. |
| `PORDCLSPLNAMNT` | float |  | Planlanan kapanış miktarı |
| `VENDCOMM` | float |  | Komisyon Oranı |
| `PREVIOUSOUTCOST` | float |  | Önceki çıkış maliyeti |
| `COSTOFSALEACCREF` | int |  | Satış maliyeti muhasebe hesabı referansı |
| `PURCHACCREF` | int |  | Satınalma muhasebe hesabı referansı |
| `COSTOFSALECNTREF` | int |  | Satış maliyeti masraf merkezi referansı |
| `PURCHCENTREF` | int |  | Satınalma masraf merkezi referansı |
| `PREVOUTCOSTCURR` | float |  | Önceki çıkış maliyeti (döviz) |
| `ABVATAMOUNT` | float |  | AB KDV Tutarı |
| `ABVATSTATUS` | smallint |  | KDV hesaplama durumu |
| `PRRATE` | float |  | Fiyatlandırma dövizi kuru |
| `ADDTAXRATE` | float |  | Ek Vergi Oranı |
| `ADDTAXCONVFACT` | float |  | Ek Vergi Çevrim Katsayısı |
| `ADDTAXAMOUNT` | float |  | Ek Vergi Tutarı |
| `ADDTAXPRCOST` | float |  | Ek Vergi Maliyeti |
| `ADDTAXRETCOST` | float |  | Ek Vergi İade Maliyeti |
| `ADDTAXRETCOSTCURR` | float |  | Ek Vergi İade Maliyeti (Raporlama Dövizi) |
| `GROSSUINFO1` | float |  | Brüt Birim Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Birim Çevrim Katsayısı 2 |
| `ADDTAXPRCOSTCURR` | float |  | Ek Vergi Maliyeti (Raporlama Dövizi) |
| `ADDTAXACCREF` | int |  | Ek Vergi Genel Muhasebe Hesabı Referansı |
| `ADDTAXCENTERREF` | int |  | Ek Vergi Masraf Merkezi Referansı |
| `ADDTAXAMNTISUPD` | smallint |  | Güncel Ek Vergi Tutarı |
| `INFIDX` | float |  | Enflasyon Endeksi |
| `ADDTAXCOSACCREF` | int |  | İndirilecek ÖTV Muhasebe Hesabı referansı |
| `ADDTAXCOSCNTREF` | int |  | İndirilecek ÖTV Masraf Merkezi referansı |
| `PREVIOUSATAXPRCOST` | float |  | Önceki ek vergi maliyeti |
| `PREVATAXPRCOSTCURR` | float |  | Önceki ek vergi maliyeti (RD) |
| `PRDORDTOTCOEF` | float |  | Üretimden girişler toplamı (miktar * maliyet katsayısı) |
| `DEMPEGGEDAMNT` | float |  | Talep karşılamada kullanılan miktar |
| `STDUNITCOST` | float |  | Standart malzeme maliyeti |
| `STDRPUNITCOST` | float |  | Standart malzeme maliyeti (RD) |
| `COSTDIFFACCREF` | int |  | Maliyet farkı muhasebe hesabı referansı |
| `COSTDIFFCENREF` | int |  | Maliyet farkı masraf merkezi referansı |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `ADDTAXDISCAMOUNT` | float |  | Ek Vergi İndirim Tutarı |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi |
| `EXIMFICHENO` | varchar | 31 | İthalat/İhracat Dosya Nr. |
| `EXIMFCTYPE` | smallint |  | İthalat / İhracat Fiş Türü |
| `TRANSEXPLINE` | smallint |  | Navlun |
| `INSEXPLINE` | smallint |  | Sigorta Masrafı |
| `EXIMWHFCREF` | int |  | İthalat / İhracat Ambar Fişi Referansı |
| `EXIMWHLNREF` | int |  | İthalat / İhracat Ambar Hareketi Referansı |
| `EXIMFILEREF` | int |  | INVEXIMINFO referansı |
| `EXIMPROCNR` | smallint |  | İthalat / İhracat Hareket Emri |
| `EISRVDSTTYP` | smallint |  | Hizmet dağıtım türü (0: Ambarlara göre; 1: Genel) |
| `MAINSTLNREF` | int |  | Malzeme Hareketleri referansı |
| `MADEOFSHRED` | smallint |  | Parçalama Yoluyla Oluşmuş (0: Hayır; 1: Evet) |
| `FROMORDWITHPAY` | smallint |  | Ödemeli / Ödemesiz Sipariş? |
| `PROJECTREF` | int |  | Proje Referansı |
| `STATUS` | smallint |  | Durumu |
| `DORESERVE` | smallint |  | Rezerve edilecek / edilmeyecek |
| `POINTCAMPREFS1` | int |  | Puan kampanyası kartı referansı 1 |
| `POINTCAMPREFS2` | int |  | Puan kampanyası kartı referansı 2 |
| `POINTCAMPREFS3` | int |  | Puan kampanyası kartı referansı 3 |
| `POINTCAMPREFS4` | int |  | Puan kampanyası kartı referansı 4 |
| `CAMPPOINTS1` | float |  | Kampanya puanı 1 |
| `CAMPPOINTS2` | float |  | Kampanya puanı 2 |
| `CAMPPOINTS3` | float |  | Kampanya puanı 3 |
| `CAMPPOINTS4` | float |  | Kampanya puanı 4 |
| `CMPGLINEREFS1` | int |  | Kampanya satırı referansı 1 |
| `CMPGLINEREFS2` | int |  | Kampanya satırı referansı 2 |
| `CMPGLINEREFS3` | int |  | Kampanya satırı referansı 3 |
| `CMPGLINEREFS4` | int |  | Kampanya satırı referansı 4 |
| `PRCLISTREF` | int |  | Alış/satış fiyat kartı referansı |
| `PORDSYMOUTLN` | smallint |  | Üretim emri yarı mamul çıktı satırı |
| `MONTH_` | smallint |  | Ay |
| `YEAR_` | smallint |  | Yıl |
| `EXADDTAXRATE` | float |  | İstisna ek vergi oranı |
| `EXADDTAXCONVF` | float |  | İstisna ek vergi çevrim katsayısı |
| `EXADDTAXAREF` | int |  | İstisna ek vergi muhasebe hesabı referansı |
| `EXADDTAXCREF` | int |  | İstisna ek vergi masraf merkezi referansı |
| `OTHRADDTAXAREF` | int |  | Diğer ek vergi muhasebe hesabı referansı |
| `OTHRADDTAXCREF` | int |  | Diğer ek vergi masraf merkezi referansı |
| `EXADDTAXAMNT` | float |  | İstisna ek vergi tutarı |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler (0: etkilemez, 1: etkiler) |
| `ALTPROMFLAG` | smallint |  | Alternatif promosyon uygulandı |
| `EIDISTFLNNR` | smallint |  | Dağıtım türü (0: dosya sıra numarası, 1: genel) |
| `EXIMTYPE` | smallint |  | Dış ticaret türü (0: ithalat, 1: ihracat) |
| `VARIANTREF` | int |  | Varyant referansı |
| `CANDEDUCT` | smallint |  | Tevkifat uygula |
| `OUTREMAMNT` | float |  | Kalan miktar |
| `OUTREMCOST` | float |  | Kalan maliyet |
| `OUTREMCOSTCURR` | float |  | Kalan maliyet (RD) |
| `REFLVATACCREF` | int |  | Yansıtılan KDV muhasebe hesabı referansı |
| `REFLVATOTHACCREF` | int |  | Yansıtılan KDV karşı muhasebe hesabı referansı |
| `PARENTLNREF` | int |  | Üst malzeme hareketi referansı |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `INEFFECTIVECOST` | smallint |  | Malzeme maliyetini etkiler (0: evet, 1: hayır) |
| `ADDTAXVATMATRAH` | float |  | Ek vergi matrahı |
| `REFLACCREF` | int |  | Yansıtma muhasebe hesabı referansı |
| `REFLOTHACCREF` | int |  | Yansıtma karşı muhasebe hesabı referansı |
| `CAMPPAYDEFREF` | int |  | Kampanya ödeme planı referansı |
| `FAREGBINDDATE` | datetime |  | Sabit kıymetle eşleşme tarihi |
| `RELTRANSLNREF` | int |  | Malzeme virmanı ilişkili satır referansı |
| `FROMTRANSFER` | smallint |  | Malzeme virmanı satırından oluştu |
| `COSTDISTPRICE` | float |  | Maliyet dağıtım tutarı toplamı |
| `COSTDISTREPPRICE` | float |  | Maliyet dağıtım tutarı toplamı (RD) |
| `DIFFPRICEUFRS` | float |  | Fiyat farkı toplamı (UFRS) |
| `DIFFREPPRICEUFRS` | float |  | Fiyat farkı toplamı (UFRS, RD) |
| `OUTCOSTUFRS` | float |  | Çıkış maliyeti (UFRS) |
| `OUTCOSTCURRUFRS` | float |  | Çıkış maliyeti (UFRS, döviz) |
| `DIFFPRCOSTUFRS` | float |  | Fiyat farkından doğan maliyet (UFRS) |
| `DIFFPRCRCOSTUFRS` | float |  | Fiyat farkından doğan maliyet (UFRS, RD) |
| `RETCOSTUFRS` | float |  | İade maliyeti (UFRS) |
| `RETCOSTCURRUFRS` | float |  | İade maliyeti (UFRS, döviz) |
| `OUTREMCOSTUFRS` | float |  | Kalan maliyet (UFRS) |
| `OUTREMCOSTCURRUFRS` | float |  | Kalan maliyet (UFRS, RD) |
| `INFIDXUFRS` | float |  | Enflasyon endeksi (UFRS) |
| `ADJPRICEUFRS` | float |  | UFRS farkı |
| `ADJREPPRICEUFRS` | float |  | UFRS farkı (RD) |
| `ADJPRCOSTUFRS` | float |  | UFRS farkından doğan maliyet |
| `ADJPRCRCOSTUFRS` | float |  | UFRS farkından doğan maliyet (RD) |
| `COSTDISTPRICEUFRS` | float |  | Maliyet dağıtım tutarı toplamı (UFRS) |
| `COSTDISTREPPRICEUFRS` | float |  | Maliyet dağıtım tutarı toplamı (UFRS, RD) |
| `PURCHACCREFUFRS` | int |  | Satınalma muhasebe hesabı referansı (UFRS) |
| `PURCHCENTREFUFRS` | int |  | Satınalma masraf merkezi referansı (UFRS) |
| `COSACCREFUFRS` | int |  | Satışların maliyeti muhasebe hesabı referansı (UFRS) |
| `COSCNTREFUFRS` | int |  | Satışların maliyeti masraf merkezi referansı (UFRS) |
| `PROUTCOSTUFRSDIFF` | float |  | Önceki çıkış maliyeti (UFRS) |
| `PROUTCOSTCRUFRSDIFF` | float |  | Önceki çıkış maliyeti (UFRS, döviz) |
| `UNDERDEDUCTLIMIT` | smallint |  | Tevkifat limitinin altında |
| `GLOBALID` | varchar | 51 | Global kimlik |
| `DEDUCTIONPART1` | smallint |  | Tevkifat oranının payı |
| `DEDUCTIONPART2` | smallint |  | Tevkifat oranının paydası |
| `GUID` | varchar | 37 | Benzersiz kayıt kimliği (GUID) |
| `SPECODE2` | varchar | 41 | Özel kod 2 |
| `OFFERREF` | int |  | Teklif referansı |
| `OFFTRANSREF` | int |  | Teklif satırı referansı |
| `VATEXCEPTREASON` | varchar | 201 | KDV istisna sebebi |
| `DEDUCTCODE` | varchar | 11 | Tevkifat kodu |
| `VATEXCEPTCODE` | varchar | 11 | KDV istisna kodu |
| `PORDERFICHENO` | varchar | 17 | Üretim emri fiş numarası |
| `RELTRANSFCREF` | int |  | İlişkili fiş referansı |
| `ATAXEXCEPTREASON` | varchar | 201 | Ek vergi istisna nedeni |
| `ATAXEXCEPTCODE` | varchar | 11 | Ek vergi istisna kodu |
| `SUBCONTORDERREF` | int |  | Fason sipariş referansı |
| `FAPROFITACCREF` | int |  | Sabit kıymet kâr hesabı referansı |
| `FAPROFITCENTREF` | int |  | Sabit kıymet kâr masraf merkezi referansı |
| `FALOSSACCREF` | int |  | Sabit kıymet zarar hesabı referansı |
| `FALOSSCENTREF` | int |  | Sabit kıymet zarar masraf merkezi referansı |
| `CPACODE` | varchar | 25 | CPA kodu |
| `GTIPCODE` | varchar | 25 | GTİP kodu |
| `FUTMONTHCNT` | smallint |  | Gelecek ay sayısı |
| `FUTMONTHBEGDATE` | int |  | Gelecek aylar başlangıç tarihi |
| `FUTMONTHENDDATE` | datetime |  | Gelecek aylar bitiş tarihi |
| `KKEGACCREF` | int |  | KKEG muhasebe hesabı referansı |
| `KKEGCENTREF` | int |  | KKEG masraf merkezi referansı |
| `MNTORDERFREF` | int |  | Bakım iş emri referansı |
| `FAKKEGAMOUNT` | float |  | Sabit kıymet kanunen kabul edilmeyen gider tutarı |
| `KKEGVATACCREF` | int |  | KKEG KDV muhasebe hesabı referansı |
| `KKEGVATCENTREF` | int |  | KKEG KDV masraf merkezi referansı |
| `FUTMONTHBEGDATE_` | datetime |  | Gelecek aylar başlangıç tarihi |
| `ADDTAXVATACCREF` | int |  | Ek vergi KDV muhasebe hesabı referansı |
| `ADDTAXVATCENREF` | int |  | Ek vergi KDV masraf merkezi referansı |
| `ADDTAXREF` | int |  | Ek vergi referansı |
| `ADDTAXEFFECTKDV` | smallint |  | Ek vergi KDV matrahını etkiler |
| `ADDTAXINLINENET` | smallint |  | Ek vergi satır net tutarına dahil |
| `COSCNTREFINFL` | int |  | Satış maliyeti masraf merkezi referansı (enflasyon muhasebesi) |
| `PURCHACCREFINFL` | int |  | Satınalma muhasebe hesabı referansı (enflasyon muhasebesi) |
| `PURCHCENTREFINFL` | int |  | Satınalma masraf merkezi referansı (enflasyon muhasebesi) |
| `COSACCREFINFL` | int |  | Satış maliyeti muhasebe hesabı referansı (enflasyon muhasebesi) |
| `DIIBLINECODE` | varchar | 12 | DİİB satır kodu |
| `SOURCEINVNO` | varchar | 17 | Kaynak fatura numarası |
| `SOURCEINVDATE` | datetime |  | Kaynak fatura tarihi |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | `LINETYPE = 0,1,5,6,7,9,10` |
| `PREVLINEREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `PRODORDERREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) |  |
| `SOURCEWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `SOURCEPOLNREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `DESTWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `DESTPOLNREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](#lg_xxx_xx_stfiche) |  |
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ORDTRANSREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROMREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) |  |
| `FADACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `FADCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `FARACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `FARCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `FAPLACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `FAPLCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `DREF` | [`LG_XXX_DISTTEMP`](16-uretim-tanimlari.md#lg_xxx_disttemp) |  |
| `POLINEREF` | [`LG_XXX_POLINE`](17-uretim-islemleri.md#lg_xxx_poline) |  |
| `PLNSTTRANSREF` | [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) |  |
| `CONDITIONREF` | [`LG_XXX_ASCOND`](06-satis-ve-fiyat.md#lg_xxx_ascond) |  |
| `DISTORDERREF` | [`LG_XXX_XX_DISTORD`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distord) | `LINETYPE = 2, 3` |
| `DISTORDLINEREF` | [`LG_XXX_XX_DISTORDLINE`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distordline) | `LINETYPE = 4, 11` |
| `DISTORDERREF` | [`LG_XXX_XX_DISTORD`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distord) |  |
| `PROMCLASITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `DISTORDLINEREF` | [`LG_XXX_XX_DISTORDLINE`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distordline) |  |
| `CAMPAIGNREFS1` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS2` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS3` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS4` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS5` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `POINTCAMPREF` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CMPGLINEREF` | [`LG_XXX_CMPGNLINE`](06-satis-ve-fiyat.md#lg_xxx_cmpgnline) |  |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | `LINETYPE = 8` |
| `COSTOFSALEACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PURCHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `COSTOFSALECNTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PURCHCENTREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ADDTAXACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `ADDTAXCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `ADDTAXCOSACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `COSTDIFFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `COSTDIFFCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXIMWHFCREF` | [`LG_XXX_XX_EXIMWHFC`](23-dis-ticaret.md#lg_xxx_xx_eximwhfc) | * |
| `EXIMWHLNREF` | [`LG_XXX_XX_EXIMWHTRANS`](23-dis-ticaret.md#lg_xxx_xx_eximwhtrans) | * |
| `EXIMFILEREF` | [`LG_XXX_XX_INVEXIMINFO`](23-dis-ticaret.md#lg_xxx_xx_inveximinfo) | * |
| `PRCLISTREF` | [`LG_XXX_PRCLIST`](06-satis-ve-fiyat.md#lg_xxx_prclist) | * |
| `EXADDTAXAREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `EXADDTAXCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `OTHRADDTAXAREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `OTHRADDTAXCREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `REFLVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `REFLVATOTHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `REFLACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `REFLOTHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CAMPPAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `OFFTRANSREF` | [`LG_OFFTRNS`](27-crm.md#lg_offtrns) | * |
| `KKEGACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `MNTORDERFREF` | [`LG_XXX_MNTORDERFICHE`](21-bakim.md#lg_xxx_mntorderfiche) | * |
| `KKEGVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](25-vergi-ve-beyanname.md#lg_xxx_addtax) | * |

**İndeksler:** `DATE_` + `FTIME` + `IOCODE` + `STOCKREF` + `SOURCEINDEX`; `ORDTRANSREF`; `STFICHEREF` + `STFICHELNNO`; `INVOICEREF` + `INVOICELNNO`; `CLIENTREF` + `DATE_` + `FTIME`; `SOURCELINK`; `STOCKREF` + `CLIENTREF` + `DATE_` + `FTIME`; `SALESMANREF` + `STOCKREF` + `DATE_` + `FTIME`; `UOMREF`; `STFICHEREF` + `PREVLINEREF` + `PREVLINENO`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_STINVTOT

Malzemelerin günlük ambar toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `INVENNO` | smallint |  | Ambar Numarası ( -1 tüm ambarlar) |
| `DATE_` | datetime |  | Tarih (Kümülatif Toplam) |
| `PLNPRODIN` | float |  | Planlama (üretimden girişler) |
| `PLNPRODOUT` | float |  | Planlama Sarflar/Fireler |
| `PLNOTHERIN` | float |  | Planlama (diğer girişler) |
| `PLNOTHEROUT` | float |  | Planlama (diğer çıkışlar) |
| `PLNWHOUSEIN` | float |  | Planlama (ambardan girişler) |
| `PLNWHOUSEOUT` | float |  | Planlama (ambardan çıkışlar) |
| `TEMPIN` | float |  | Konsinye Girişler |
| `TEMPOUT` | float |  | Konsinye Çıkışlar |
| `RESERVED` | float |  | Rezerve miktarı |
| `ACTPORDER` | float |  | Verilen siparişler |
| `RECEIVED` | float |  | Sevkedilen Alış Siparişleri |
| `ACTPRODIN` | float |  | Gerçekleşen Üretimden Girişler |
| `ACTOTHERIN` | float |  | Gerçekleşen Diğer Girişler |
| `ACTSORDER` | float |  | Alınan Siparişler |
| `SHIPPED` | float |  | Alınan siparişlerden sevk edilen |
| `ACTWASTE` | float |  | Gerçekleşen Sarf / Fire |
| `ACTOTHEROUT` | float |  | Gerçekleşen Diğer Çıkışlar |
| `TRANSFERRED` | float |  | Açılış tutarı |
| `AVGVALUE` | float |  | Ortalama Değer |
| `AVGCURRVAL` | float |  | Ortalama Değer (Raporlama Dövizi) |
| `PURAMNT` | float |  | Alımlar Miktarı |
| `PURCASH` | float |  | Alımlar Tutarı |
| `PURCURR` | float |  | Alımlar Tutarı (RD) |
| `SALAMNT` | float |  | Satış Miktarı |
| `SALCASH` | float |  | Satış Tutarı |
| `SALCURR` | float |  | Satış Tutarı (RD) |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi |
| `ONHAND` | float |  | Eldekiler |
| `ACTWHOUSEIN` | float |  | Gerçekleşen Ambar Girişleri |
| `ACTWHOUSEOUT` | float |  | Gerçekleşen Ambar Çıkışları |
| `COUNTADD` | float |  | Sayım Fazlası |
| `COUNTDEC` | float |  | Sayım Eksiği |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı |
| `ONVEHICLE` | float |  | Dağıtımda |
| `VARIANTREF` | int |  | Varyant referansı |
| `INVENCOSTGRP` | smallint |  | Ambar maliyet grubu |

Sistem alanları: `SITEID`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `STOCKREF` + `INVENNO` + `DATE_`; `INVENNO` + `STOCKREF` + `DATE_`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_STINVENS

Malzemelerin aylık alış/satış toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STOCKREF` | int |  | Malzemeler referansı ITEMS |
| `INVENNO` | smallint |  | Ambar Numarası |
| `MONTH_` | smallint |  | Ay |
| `SALES_AMOUNT` | float |  | Satış Miktarı |
| `SALES_CASHAMNT` | float |  | Satış Tutarı |
| `SALES_CURRAMNT` | float |  | Satış Tutarı (RD) |
| `PURCHASES_AMOUNT` | float |  | Alımlar Miktarı |
| `PURCHASES_CASHAMNT` | float |  | Alımlar Tutarı |
| `PURCHASES_CURRAMNT` | float |  | Alımlar Tutarı (RD) |
| `YEAR_` | smallint |  | Yıl |
| `SALES_VATAMNT` | float |  | Satış KDV tutarı |
| `SALES_DISCAMNT` | float |  | Satış indirim tutarı |
| `PURCHASES_VATAMNT` | float |  | Alım KDV tutarı |
| `PURCHASES_DISCAMNT` | float |  | Alım indirim tutarı |
| `PURCHASES_RETAMNT` | float |  | Alım iade tutarı |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `STOCKREF` + `INVENNO` + `MONTH_`


## LG_XXX_XX_GNTOTST

Malzemelerin ambar bazında genel toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `INVENNO` | smallint |  | Ambar Numarası ( -1 tüm ambarlar) |
| `PLNPRODIN` | float |  | Planlama (üretimden girişler) |
| `PLNPRODOUT` | float |  | Planlama Sarflar/Fireler |
| `PLNOTHERIN` | float |  | Planlama (diğer girişler) |
| `PLNOTHEROUT` | float |  | Planlama (diğer çıkışlar) |
| `PLNWHOUSEIN` | float |  | Planlama (ambardan girişler) |
| `PLNWHOUSEOUT` | float |  | Planlama (ambardan çıkışlar) |
| `TEMPIN` | float |  | Konsinye Girişler |
| `TEMPOUT` | float |  | Konsinye Çıkışlar |
| `RESERVED` | float |  | Rezerve miktarı |
| `ACTPORDER` | float |  | Verilen siparişler |
| `RECEIVED` | float |  | Sevkedilen Alış Siparişleri |
| `ACTPRODIN` | float |  | Gerçekleşen Üretimden Girişler |
| `ACTOTHERIN` | float |  | Gerçekleşen Diğer Girişler |
| `ACTSORDER` | float |  | Alınan Siparişler |
| `SHIPPED` | float |  | Alınan siparişlerden sevk edilen |
| `ACTWASTE` | float |  | Gerçekleşen Sarf / Fire |
| `ACTOTHEROUT` | float |  | Gerçekleşen Diğer Çıkışlar |
| `TRANSFERRED` | float |  | Açılış tutarı |
| `AVGVALUE` | float |  | Ortalama Değer |
| `AVGCURRVAL` | float |  | Ortalama Değer (Raporlama Dövizi) |
| `PURAMNT` | float |  | Alımlar Miktarı |
| `PURCASH` | float |  | Alımlar Tutarı |
| `PURCURR` | float |  | Alımlar Tutarı (RD) |
| `SALAMNT` | float |  | Satış Miktarı |
| `SALCASH` | float |  | Satış Tutarı |
| `SALCURR` | float |  | Satış Tutarı (RD) |
| `LASTTRDATE` | datetime |  | Son Hareket Tarihi |
| `ONHAND` | float |  | Eldekiler |
| `ACTWHOUSEIN` | float |  | Gerçekleşen Ambar Girişleri |
| `ACTWHOUSEOUT` | float |  | Gerçekleşen Ambar Çıkışları |
| `COUNTADD` | float |  | Sayım Fazlası |
| `COUNTDEC` | float |  | Sayım Eksiği |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı |
| `ONVEHICLE` | float |  | Dağıtımda |
| `VARIANTREF` | int |  | Varyant referansı |
| `PLNRSRVPRODIN` | float |  | Planlanan rezerve (üretimden giriş) * |
| `PLNRSRVPRODOUT` | float |  | Planlanan rezerve (üretime çıkış) * |
| `PLNRSRVWHOUSEIN` | float |  | Planlanan rezerve (ambar girişi) * |
| `PLNRSRVWHOUSEOUT` | float |  | Planlanan rezerve (ambar çıkışı) * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `STOCKREF` + `INVENNO`; `INVENNO` + `STOCKREF`


## LG_XXX_XX_SERILOTN

Seri ve lot numarası tanımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `SLTYPE` | smallint |  | Lot / Seri Türü (1: Seri; 2: Lot) |
| `CODE` | varchar | 25 | Lot / Seri Kodu |
| `NAME` | varchar | 51 | Lot / Seri Açıklaması |
| `STATE` | smallint |  | Durumu |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi |
| `VARIANTREF` | int |  | Varyant referansı |
| `GROUPLOTNO` | varchar | 101 | Grup lot numarası |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `ITEMREF` + `SLTYPE` + `CODE`; `ITEMREF` + `SLTYPE` + `CODE`


## LG_XXX_XX_SLTRANS

Seri/lot ve stok yeri hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STFICHEREF` | int |  | Malzeme Fişi referansı |
| `STTRANSREF` | int |  | Malzeme Hareketi referansı |
| `INTRANSREF` | int |  | Giriş Malzeme Hareket referansı |
| `INSLTRANSREF` | int |  | Giriş Lot / Seri / Stok Yeri Hareket referansı |
| `INSLAMOUNT` | float |  | Miktar (Giriş hareket birimi) |
| `LINENR` | smallint |  | Satır Numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `DATE_` | datetime |  | Tarih |
| `IOCODE` | smallint |  | Girdi / Çıktı kodu (1: Girdi; 2: Ambardan giriş; 3: Ambardan çıkış; 4: Çıktı) |
| `INVENNO` | smallint |  | Ambar Numarası |
| `FICHETYPE` | smallint |  | Bağlı fiş türü |
| `SLTYPE` | smallint |  | Lot / Seri Türü (1: Lot; 2: Seri) |
| `SLREF` | int |  | Lot / Seri Kayıt referansı |
| `LOCREF` | int |  | Stok Yeri Kaydı referansı |
| `MAINAMOUNT` | float |  | Miktar (ana birim) |
| `UOMREF` | int |  | Birim referansı |
| `AMOUNT` | float |  | Miktar (satır birimi) |
| `REMAMOUNT` | float |  | Ana birim kalan miktar |
| `REMLNUNITAMNT` | float |  | Satır birimi kalan miktar |
| `UINFO1` | float |  | Çevrim Katsayısı |
| `UINFO2` | float |  | Çevrim Katsayısı |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `EXPDATE` | datetime |  | Son Kul.T. |
| `RATESCORE` | smallint |  | Not |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `OUTCOST` | float |  | Çıkış fişi maliyeti |
| `OUTCOSTCURR` | float |  | Çıkış fişi dövizli maliyeti |
| `DIFFPRCOST` | float |  | Fiyat Farkı Maliyeti |
| `DIFFPRCOSTCURR` | float |  | Fiyat farkından oluşan maliyet (dövizli) |
| `SERIQCOK` | smallint |  | Kalite kontrol işlemi uygunluğu (1: uygun 0: uygun değil) |
| `LPRODSTAT` | smallint |  | Durumu (0: Güncel, 1: Planlanan) |
| `SOURCETYPE` | smallint |  | Kaynak türü (0: Ambar, 1: İş İstasyonu) |
| `SOURCEWSREF` | int |  | Kaynak İş İstasyonu Referansı |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `DISTORDREF` | int |  | Dağıtım Emri Referansı |
| `DISTORDLNREF` | int |  | Dağıtım Emri Satırı referansı |
| `INDORDSLTRNREF` | int |  | Dağıtımda Lot / Seri Hareketi referansı |
| `GROSSUINFO1` | float |  | Brüt Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Çevrim Katsayısı 2 |
| `ATAXPRCOST` | float |  | Ek Vergi Maliyeti |
| `ATAXPRCOSTCURR` | float |  | Ek Vergi Maliyeti (Raporlama Dövizi) |
| `INFIDX` | float |  | Enflasyon Endeksi |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi |
| `LINEEXP` | varchar | 31 | Satır Açıklaması |
| `EXIMFCTYPE` | smallint |  | İthalat / İhracat Fiş Türü |
| `EXIMFILEREF` | int |  | INVEXIMINFO referansı |
| `EXIMPROCNR` | smallint |  | İthalat / İhracat Hareket Emri |
| `MAINSLLNREF` | int |  | Lot / Seri Hareketleri |
| `MADEOFSHRED` | smallint |  | Parçalama Yoluyla Oluşmuş (0: Hayır; 1: Evet) |
| `STATUS` | smallint |  | Durum |
| `VARIANTREF` | int |  | Varyant referansı |
| `GRPBEGCODE` | varchar | 101 | Grup başlangıç kodu |
| `GRPENDCODE` | varchar | 101 | Grup bitiş kodu |
| `OUTCOSTUFRS` | float |  | Çıkış maliyeti (UFRS) |
| `OUTCOSTCURRUFRS` | float |  | Çıkış maliyeti (raporlama dövizi, UFRS) |
| `DIFFPRCOSTUFRS` | float |  | Fiyat farkı maliyeti (UFRS) |
| `DIFFPRCOSTCURRUFRS` | float |  | Fiyat farkı maliyeti (raporlama dövizi, UFRS) |
| `INFIDXUFRS` | float |  | UFRS enflasyon endeksi |
| `PRDORDREF` | int |  | Üretim emri referansı |
| `NOTSHIPPED` | smallint |  | Sevk edilmedi |
| `SPECODE` | varchar | 17 | Özel kod |
| `SPECODE2` | varchar | 41 | Özel kod 2 |
| `TIBBICIHAZURTDATE` | datetime |  | Tıbbi cihaz üretim tarihi |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](#lg_xxx_xx_stfiche) |  |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) |  |
| `INTRANSREF` | [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) |  |
| `INSLTRANSREF` | [`LG_XXX_XX_SLTRANS`](#lg_xxx_xx_sltrans) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `SLREF` | [`LG_XXX_XX_SERILOTN`](#lg_xxx_xx_serilotn) |  |
| `LOCREF` | [`LG_XXX_LOCATION`](#lg_xxx_location) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `SOURCEWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `DISTORDREF` | [`LG_XXX_XX_DISTORD`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distord) |  |
| `DISTORDLNREF` | [`LG_XXX_XX_DISTORDLINE`](22-dagitim-ve-sevkiyat.md#lg_xxx_xx_distordline) |  |
| `EXIMFILEREF` | [`LG_XXX_XX_INVEXIMINFO`](23-dis-ticaret.md#lg_xxx_xx_inveximinfo) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `STTRANSREF` + `LINENR`; `SLREF`; `ITEMREF` + `INVENNO` + `IOCODE` + `DATE_`; `INSLTRANSREF`


## LG_XXX_INVDEF

Malzemenin ambar bazındaki parametreleri (asgari, azami, güvenlik stoku)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `INVENNO` | smallint |  | Ambar Numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `MINLEVEL` | float |  | Asgari Stok Seviyesi |
| `MAXLEVEL` | float |  | Azami Stok Seviyesi |
| `SAFELEVEL` | float |  | Güvenlik stok seviyesi |
| `LOCATIONREF` | int |  | Öndeğer Stok Yeri referansı |
| `PERCLOSEDATE` | datetime |  | Periyot kapanış tarihi |
| `ABCCODE` | smallint |  | ABC Kodu |
| `MINLEVELCTRL` | smallint |  | Minimum stok seviyesi kontrolü (0: Yapılmayacak, 1: Kullanıcı uyarılacak, 2: İşlem durdurulacak) |
| `MAXLEVELCTRL` | smallint |  | Maximum stok seviyesi kontrolü (0: Yapılmayacak, 1: Kullanıcı uyarılacak, 2: İşlem durdurulacak) |
| `SAFELEVELCTRL` | smallint |  | Güvenlik stok seviyesi kontrolü (0: Yapılmayacak, 1: Kullanıcı uyarılacak, 2: İşlem durdurulacak) |
| `NEGLEVELCTRL` | smallint |  | Negatif stok seviyesi kontrolü (0: Yapılmayacak, 1: Kullanıcı uyarılacak, 2: İşlem durdurulacak) |
| `IOCTRL` | smallint |  | Giriş / Çıkış Kontrolü |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `LOCATIONREF` | [`LG_XXX_LOCATION`](#lg_xxx_location) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |


## LG_XXX_LOCATION

Ambar içindeki stok yeri tanımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `INVENNR` | smallint |  | Ambar Numarası |
| `CODE` | varchar | 25 | Stok Yeri Kodu |
| `NAME` | varchar | 51 | Stok Yeri Açıklaması |
| `WIDTH` | float |  | Raf genişliği |
| `LENGTH` | float |  | Raf uzunluğu |
| `HEIGHT` | float |  | Raf yüksekliği |
| `WIDTHREF` | int |  | Genişlik birim referansı |
| `LENGTHREF` | int |  | Uzunluk Birim referansı |
| `HEIGHTREF` | int |  | Yükseklik Birimi referansı |
| `MINLEVEL` | float |  | Raf Asgari Seviyesi |
| `MAXLEVEL` | float |  | Azami Seviye (Raf) |
| `SHELFTYPE` | smallint |  | Raf Türü Sınıfları |
| `CONTENTTYPE` | smallint |  | Raf içerik (satır) türü |
| `PRIORITY` | smallint |  | Aynı türden malzemeler için öncelik |
| `USETREF` | int |  | Birim Seti Referansı |
| `UOMREF` | int |  | Birim referansı |
| `ISEUROPALETTE` | smallint |  | Raf İçeriği EUROPALETTE |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WIDTHREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `LENGTHREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `HEIGHTREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |

**İndeksler:** `INVENNR` + `CODE`; `INVENNR` + `NAME` + `LOGICALREF`


## LG_XXX_LOCATIONSFOR

Kayıtlara bağlı stok yeri/ambar tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MODULENR` | smallint |  | Modül numarası |
| `PARENTREF` | int |  | Üst kayıt referansı |
| `TYP` | smallint |  | Tür |
| `NR` | smallint |  | Numara |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`


## LG_XXX_ITEMSUBS

Alternatif (ikame) malzemeler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MAINITEMREF` | int |  | Ana Malzeme referansı |
| `SUBITEMREF` | int |  | Alternatif Malzeme Referansı |
| `LINENO_` | smallint |  | Satır Numarası |
| `PRIORITY` | smallint |  | Öncelik |
| `CONVFACT1` | float |  | Katsayı 1 |
| `CONVFACT2` | float |  | Katsayı 2 |
| `MAXQUANTITY` | float |  | Azami Miktar |
| `MINQUANTITY` | float |  | Asgari Miktar |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `MAINVRNTREF` | int |  | Ana varyant referansı |
| `SUBVRNTREF` | int |  | Alternatif varyant referansı |
| `SOURCEINDEX` | smallint |  | Ambar numarası |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `MAINITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |

**İndeksler:** `MAINITEMREF` + `SUBITEMREF` + `PRIORITY` + `LOGICALREF`; `LOGICALREF` + `MAINITEMREF` + `SUBITEMREF` + `PRIORITY`; `MAINITEMREF` + `LINENO_` + `LOGICALREF`


## LG_XXX_ITMCLSAS

Malzeme ve malzeme sınıfı bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PARENTREF` | int |  | Üst malzeme sınıfı referansı |
| `CHILDREF` | int |  | Alt Malzeme / Malzeme Sınıfı Kart Referansı |
| `UPLEVEL` | smallint |  | Atama (Bağlantı) Seviyesi |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PARENTREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `CHILDREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |

**İndeksler:** `UPLEVEL` + `PARENTREF` + `CHILDREF`; `UPLEVEL` + `PARENTREF` + `CHILDREF`; `UPLEVEL` + `PARENTREF` + `CHILDREF`


## LG_XXX_STCOMPLN

Karma koli satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STCREF` | int |  | Malzeme Kartı Referansı |
| `AMNT` | float |  | Tutar |
| `PRICE` | float |  | Fiyat |
| `PERC` | float |  | Yüzde |
| `MAINCREF` | int |  | Karma Koli Kartı |
| `LINENO_` | smallint |  | Satır Numarası |
| `LOSTFACTOR` | float |  | Fire Faktörü |
| `SOURCEINDEX` | smallint |  | Kaynak Ambar Numarası |
| `UOMREF` | int |  | Birim seti log. referansı |
| `CARDTYPE` | smallint |  | Kart Türü |
| `DEPARTMENT` | smallint |  | Bölüm numarası |
| `VRNTREF` | int |  | Varyant referansı |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `UINFO7` | float |  | Boyut katsayısı |
| `UINFO6` | float |  | Boyut katsayısı |
| `UINFO8` | float |  | Boyut katsayısı |
| `UINFO5` | float |  | Boyut katsayısı |
| `UINFO4` | float |  | Boyut katsayısı |
| `UINFO3` | float |  | Boyut katsayısı |
| `GROSSUINFO2` | float |  | Brüt çevrim katsayısı 2 |
| `GROSSUINFO1` | float |  | Brüt çevrim katsayısı 1 |
| `UINFO1` | float |  | Çevrim katsayısı |
| `UINFO2` | float |  | Çevrim katsayısı |
| `ALTITEMUSE` | smallint |  | Alternatif malzeme kullanımı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STCREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `MAINCREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `MAINCREF` + `LINENO_`; `STCREF` + `LOGICALREF`


## LG_XXX_CHARCODE

Malzeme özellik kodları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Özellik Kodu |
| `NAME` | varchar | 51 | Özellik Açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `ACTIVE` | smallint |  | 0: Kullanımda, 1: Kullanım dışı |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`, `GUID`

**İndeksler:** `CODE`; `LOGICALREF` + `NAME`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_CHARVAL

Malzeme özelliklerinin alabileceği değerler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CHARCODEREF` | int |  | Özellik Kodu Referansı |
| `VALNO` | smallint |  | Değer numarası |
| `CODE` | varchar | 25 | Değer kodu |
| `NAME` | varchar | 51 | Değer açıklaması |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CHARCODEREF` | [`LG_XXX_CHARCODE`](#lg_xxx_charcode) | * |

**İndeksler:** `CHARCODEREF` + `VALNO` + `LOGICALREF`; `CHARCODEREF` + `CODE`; `NAME` + `CHARCODEREF` + `LOGICALREF`


## LG_XXX_CHARASGN

Malzemeye atanan özellikler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `CHARCODEREF` | int |  | Malzeme Özellik Kodu referansı |
| `CHARVALREF` | int |  | Malzeme Özellik Değeri referansı |
| `LINENR` | smallint |  | Satır Numarası |
| `MATRIXLOC` | smallint |  | Matris Stok Yeri Bilgisi (0: Satır; 1: Sütun) |
| `PRIORITY` | smallint |  | Öncelik |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `CHARCODEREF` | [`LG_XXX_CHARCODE`](#lg_xxx_charcode) |  |
| `CHARVALREF` | [`LG_XXX_CHARVAL`](#lg_xxx_charval) |  |

**İndeksler:** `CHARCODEREF` + `ITEMREF` + `CHARVALREF`; `CHARVALREF` + `ITEMREF` + `CHARCODEREF`; `ITEMREF` + `LINENR` + `LOGICALREF`; `CHARVALREF` + `ITEMREF` + `CHARCODEREF`; `CHARCODEREF` + `ITEMREF` + `CHARVALREF`


## LG_XXX_SELCHVAL

Malzemeye atanan özellik değerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CHARASGNREF` | int |  | Özellik Ataması Referansı |
| `CHARVALREF` | int |  | Özellik Değeri Referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CHARASGNREF` | [`LG_XXX_CHARASGN`](#lg_xxx_charasgn) |  |
| `CHARVALREF` | [`LG_XXX_CHARVAL`](#lg_xxx_charval) |  |

**İndeksler:** `CHARASGNREF` + `CHARVALREF`


## LG_XXX_CHARSET

Özellik setleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `CODE`; `NAME`


## LG_XXX_CHARSETASGN

Özellik setindeki özellikler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CHARSETREF` | int |  | Özellik seti referansı |
| `CHARCODEREF` | int |  | Özellik Kodu Referansı |
| `LINENR` | smallint |  | Satır numarası |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CHARSETREF` | [`LG_XXX_CHARSET`](#lg_xxx_charset) | * |
| `CHARCODEREF` | [`LG_XXX_CHARCODE`](#lg_xxx_charcode) | * |

**İndeksler:** `CHARSETREF` + `CHARCODEREF`; `CHARCODEREF` + `CHARSETREF`


## LG_XXX_ITEMCATEGORY

Malzeme kategorileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `WEBUSAGE` | smallint |  | Web kullanımı * |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `IMAGEINC` | smallint |  | Resim var |
| `WFSTATUS` | int |  | İş akışı durumu |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`; `NAME`


## LG_XXX_ITEMCATEGORYLINE

Kategoriye bağlı malzemeler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMCATEGORYREF` | int |  | Malzeme kategorisi referansı |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `LINENO_` | smallint |  | Satır numarası |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |

**İndeksler:** `ITEMCATEGORYREF` + `LINENO_`; `ITEMREF` + `ITEMCATEGORYREF`


## LG_XXX_ITEMOBTAINLIMIT

Malzeme temin limitleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OBTAINTYPE` | smallint |  | Temin türü * |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `OBTAINLIMIT` | float |  | Temin limiti * |


## LG_XXX_ITMLVLTMP

Stok seviyesi şablonları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `DEFINITION_` | varchar |  | Açıklama |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `BRANCH` | smallint |  | İşyeri |
| `FACTORY` | smallint |  | Fabrika |
| `DEPARTMENT` | smallint |  | Bölüm |
| `WAREHOUSE` | smallint |  | Ambar |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `WFSTATUS` | int |  | İş akışı durumu |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `CODE`; `DEFINITION_`


## LG_XXX_ITMLVLTMPLN

Stok seviyesi şablonu satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITMLVLTMPREF` | int |  | Stok seviyesi şablonu referansı |
| `LINENO_` | smallint |  | Satır numarası |
| `WAREHOUSE` | smallint |  | Ambar |
| `LINETYPE` | smallint |  | Satır Tipi |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `VCODE` | varchar |  | Varyant kodu * |
| `VNAME` | varchar |  | Varyant adı * |
| `EXCEPTION_` | smallint |  | İstisna * |
| `MINDAYS` | smallint |  | Asgari gün |
| `MAXDAYS` | smallint |  | Azami gün |
| `PROCUREDAYS` | smallint |  | Temin günü |
| `PERIOD` | smallint |  | Periyot |
| `ORDERCOEF` | float |  | Sipariş katsayısı * |
| `WFSTATUS` | int |  | İş akışı durumu |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `ITMLVLTMPREF` + `LINENO_` + `LOGICALREF`


## LG_XXX_MARK

Marka tanımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Marka Kodu |
| `DESCR` | varchar | 51 | Marka Tanımı |
| `SPECODE` | varchar | 11 | Marka Özel Kodu |
| `CYPHCODE` | varchar | 11 | Marka Yetki Kodu |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`; `DESCR`


## LG_XXX_MARKET

Malzemenin market bilgileri (terazi, reyon, KDV departmanı)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `SCALES` | smallint |  | Terazi * |
| `SCALENR` | smallint |  | Terazi numarası * |
| `KDVDEPNR` | smallint |  | KDV departman numarası * |
| `REYONCODE` | varchar |  | Reyon kodu |
| `ORGLOGICALREF` | int |  | Orijinal Kayıt referansı |
| `SUBSGOODCODE` | varchar |  | İkame mal kodu * |

Sistem alanları: `SITEID`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |

**İndeksler:** `ITEMREF`


## LG_XXX_WHLIST

Ambar listeleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TYP` | smallint |  | Ambar listesi türü (1: Temin Ambarları; 2: MPS Ambarları) |
| `WHLIST1` | varchar | 251 | Ambar listesi 1 |
| `WHLIST2` | varchar | 251 | Ambar listesi 2 |
| `WHLIST3` | varchar | 251 | Ambar listesi 3 |
| `WHLIST4` | varchar | 251 | Ambar listesi 4 |
| `WHLIST5` | varchar | 251 | Listedeki ambar 5 |
| `WHLIST6` | varchar | 251 | Listedeki ambar 6 |
| `WHLIST7` | varchar | 251 | Listedeki ambar 7 |
| `WHLIST8` | varchar | 251 | Listedeki ambar 8 |
| `WHLIST9` … `WHLIST40` | varchar |  | Listedeki ambar (32 alan) |

**İndeksler:** `TYP`


## LG_XXX_AUTOCTEMPLATE

Otomatik kod oluşturma şablonları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TYP` | smallint |  | Tür |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `INCREMENT_` | smallint |  | Artış |
| `CHARREF` | int |  | Özellik referansı * |
| `LENGTH` | smallint |  | Uzunluk |
| `SSTART` | varchar |  | Başlangıç konumu * |
| `SEND` | varchar |  | Bitiş konumu * |
| `CHARVALREF` | int |  | Özellik değeri referansı |
| `CHARABBREV` | varchar |  | Özellik kısaltması * |
| `LINENR` | smallint |  | Satır numarası |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |

**İndeksler:** `ITEMREF` + `LINENR`


## LG_XXX_XX_QPRODUCT

Hızlı üretim fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar | 17 | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `ITEMREF` | int |  | Malzemeler referansı |
| `UOMREF` | int |  | Birim seti log. referansı |
| `USETREF` | int |  | Birim seti log. referansı |
| `UINFO1` … `UINFO8` | float |  | Çevrim Katsayısı (8 alan) |
| `ORDERREF` | int |  | Sipariş fişi log. referansı |
| `AMOUNT` | float |  | Tutar |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `PRODTYPE` | smallint |  | Ürün tipi (1: Ürün; 2: Parçalama) |
| `LOSTFACTOR` | float |  | Fire Faktörü |
| `PROJECTREF` | int |  | Proje Referansı |
| `DEPARTMENT` | smallint |  | Bölüm |
| `CALCOPTION` | smallint |  | Hesaplama seçeneği * |
| `APPROVE` | smallint |  | Kilit/onay bilgisi |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `CREATEWHFICHE` | smallint |  | Ambar fişi oluştur * |
| `GENEXP1` | varchar |  | Genel açıklama 1 |
| `GENEXP2` | varchar |  | Genel açıklama 2 |
| `GENEXP3` | varchar |  | Genel açıklama 3 |
| `GENEXP4` | varchar |  | Genel açıklama 4 |
| `GENEXP5` | varchar |  | Genel açıklama 5 |
| `GENEXP6` | varchar |  | Genel açıklama 6 |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |
| `STATUS` | smallint |  | Durum |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USETREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `ORDERREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `ITEMREF`; `FICHENO` + `PRODTYPE`; `DATE_` + `PRODTYPE`


## LG_XXX_XX_QPRODLINE

Hızlı üretim fişi satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STCREF` | int |  | Malzeme referansı |
| `AMNT` | float |  | Miktar |
| `PRICE` | float |  | Fiyat |
| `PERC` | float |  | Yüzde |
| `MAINCREF` | int |  | Karma Koli Kartı |
| `LINENO_` | smallint |  | Satır numarası |
| `LOSTFACTOR` | float |  | Fire Faktörü |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `UOMREF` | int |  | Birim referansı |
| `CARDTYPE` | smallint |  | Kart Türü |
| `DEPARTMENT` | smallint |  | Bölüm |
| `QPROFCREF` | int |  | Hızlı üretim fişi referansı * |
| `VRNTREF` | int |  | Varyant referansı |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `COMPTYPE` | smallint |  | Bileşen türü * |
| `ALTITEMUSE` | smallint |  | Alternatif malzeme kullanımı |
| `UINFO1` | float |  | Birim çevrim katsayısı 1 |
| `UINFO2` | float |  | Birim çevrim katsayısı 2 |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `GROSSUINFO1` | float |  | Brüt Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Çevrim Katsayısı 2 |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `MAINCREF` + `LINENO_`; `STCREF`; `QPROFCREF` + `LINENO_`


## LG_XXX_XX_PACKAGEFICHE

Paketleme/koli fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar | 17 | Paket fişi num. |
| `DATE_` | datetime |  | Paket fiş tarihi |
| `TIME_` | int |  | Paket fişi (zaman) |
| `USERNO` | smallint |  | Paket fişi kullanıcı num. |
| `SPECODE` | varchar | 11 | Paket fişi özel kodu |
| `EXPLAIN` | varchar | 51 | Paket fişi açıklaması |
| `GROSSWEIGHT` | float |  | Brüt Ağırlık (Fiş geneli) |
| `NETWEIGHT` | float |  | Net Ağırlık (fiş geneli) |
| `CYPHCODE` | varchar | 11 | Paket fişi yetki kodu |
| `BRANCHNO` | smallint |  | Paket fişi işyeri num. |
| `DEPARTMENTNO` | smallint |  | Paket fişi bölüm num. |
| `FACTORYNO` | smallint |  | Paket fişi fabrika num. |
| `INVENNO` | smallint |  | Paket fişi ambar num. |
| `GROSSWEIGHTREF` | int |  | Brüt Ağırlık Birim referansı |
| `NETWEIGHTREF` | int |  | Birim seti log. referansı |
| `COMPINGREDPACK` | smallint |  | Karma Koli İçerikleri Paketlenecektir |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `FICHENO`; `DATE_`


## LG_XXX_XX_PACKAGEFCLN

Paketleme fişi satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PACKFICHEREF` | int |  | Paket fişi log. referansı |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Paket fişi satırı (zaman) |
| `PARENTPACKLNREF` | int |  | Paket fişi satırı log. referansı |
| `INGREDIENTTYPE` | smallint |  | Paket fiş içerik tipi (1. paket 2. malzeme) |
| `INGREDIENTREF` | int |  | Malzemeler referansı |
| `AMOUNT` | float |  | Tutar |
| `LINEBARCODE` | varchar | 17 | Paket barkodu |
| `PACKAGENUMBER` | varchar | 51 | Paket numarası |
| `LINENO_` | smallint |  | Satır Numarası |
| `LINEINDEX` | smallint |  | Paket seviyesi |
| `PACKUINFO1` | float |  | Net Ağırlık (Paket) |
| `PACKUINFO2` | float |  | Brüt Ağırlık (Paket) |
| `PACKUINFO3` | float |  | Net Hacim (Paket) |
| `PACKUINFO4` | float |  | Brüt Hacim (Paket) |
| `PACKUINFO5` | float |  | Paket birim bilgisi 5 * |
| `PACKUINFO6` | float |  | Paket birim bilgisi 6 * |
| `PACKUINFO7` | float |  | Paket birim bilgisi 7 * |
| `PACKUINFO8` | float |  | Paket birim bilgisi 8 * |
| `UOMREF` | int |  | Birim seti log. referansı |
| `FILLEDRATE` | float |  | Paket Doluluk Oranı |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |


## LG_XXX_XX_PACKAGEASGN

Paketlerin fiş ve hareketlerle eşleşmeleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PACKFICHEREF` | int |  | Paket fişi log. referansı |
| `PACKLNREF` | int |  | Paket fişi satırı log. referansı |
| `PARENTPACKLNREF` | int |  | Paket fişi satırı log. referansı |
| `ITEMREF` | int |  | Malzemeler referansı |
| `UOMREF` | int |  | Birim seti log. referansı |
| `ASGNFICHETYPE` | smallint |  | İlişkili fiş türü (1. Sipariş; 2. İrsaliye) |
| `ASGNFICHEREF` | int |  | Fiş Atama referansı 1. Sipariş (2. İrsaliye) |
| `ASGNTRANSREF` | int |  | Hareket Atama referansı 1. Sipariş (2. İrsaliye) |
| `AMOUNT` | float |  | Tutar |
| `ASGNSLTRANREF` | int |  | SLTRANS LOGICALREF |
| `MAINITEMLNREF` | int |  | Paket fişi satırı log. referansı |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PACKFICHEREF` | [`LG_XXX_XX_PACKAGEFICHE`](#lg_xxx_xx_packagefiche) |  |
| `PACKLNREF` | [`LG_XXX_XX_PACKAGEFCLN`](#lg_xxx_xx_packagefcln) |  |
| `PARENTPACKLNREF` | [`LG_XXX_XX_PACKAGEFCLN`](#lg_xxx_xx_packagefcln) |  |
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `ASGNFICHEREF` | [`LG_XXX_XX_ORFICHE`](05-siparis-ve-talep.md#lg_xxx_xx_orfiche) |  |
| `ASGNFICHEREF` | [`LG_XXX_XX_STFICHE`](#lg_xxx_xx_stfiche) |  |
| `ASGNTRANSREF` | [`LG_XXX_XX_ORFLINE`](05-siparis-ve-talep.md#lg_xxx_xx_orfline) |  |
| `ASGNTRANSREF` | [`LG_XXX_XX_STLINE`](#lg_xxx_xx_stline) |  |
| `ASGNSLTRANREF` | [`LG_XXX_XX_SLTRANS`](#lg_xxx_xx_sltrans) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `PACKFICHEREF`; `PACKLNREF`


## LG_XXX_XX_INVENVAL

Envanter değerleme fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar |  | Fiş Numarası |
| `CALCDATE` | datetime |  | Hesaplama tarihi |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `COSTMETHOD` | smallint |  | Maliyet yöntemi |
| `VALUEDEC` | float |  | Değer azalışı * |
| `VALUEINC` | float |  | Değer artışı * |
| `DEBITACCREF` | int |  | Borç hesabı referansı * |
| `CREDITACCREF` | int |  | Alacak hesabı referansı * |
| `CROSSACCREF` | int |  | Karşı hesap referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `FICHENO`; `CALCDATE`; `BRANCH`


## LG_XXX_XX_INVENVALLN

Envanter değerleme satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BATCHREF` | int |  | Değerleme fişi referansı * |
| `LINENR` | smallint |  | Satır numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `VARIANTREF` | int |  | Varyant referansı |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Birim çevrim katsayısı 1 |
| `UINFO2` | float |  | Birim çevrim katsayısı 2 |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `INVTURNOVER` | float |  | Stok devir hızı * |
| `INVENAMOUNT` | float |  | Envanter miktarı * |
| `INVENPRICE` | float |  | Envanter fiyatı * |
| `INVENTOTAL` | float |  | Envanter tutarı * |
| `SALESPRICE` | float |  | Satış fiyatı |
| `LASTSPRICE` | float |  | Son satış fiyatı * |
| `FIFOCOST` | float |  | FIFO maliyeti |
| `LIFOCOST` | float |  | LIFO maliyeti |
| `USERPRICE` | float |  | Kullanıcı fiyatı * |
| `VALUETOTAL` | float |  | Değer toplamı * |
| `VALUEDEC` | float |  | Değer azalışı * |
| `VALUEINC` | float |  | Değer artışı * |
| `DEBITACCREF` | int |  | Borç hesabı referansı * |
| `CREDITACCREF` | int |  | Alacak hesabı referansı * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |

**İndeksler:** `BATCHREF` + `LINENR`


## LG_XXX_XX_STLNIOPEGGING

Giriş ve çıkış hareketlerinin eşleşmeleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `OUTSTTRREF` | int |  | Çıkış hareketi referansı * |
| `OUTSTFCREF` | int |  | Çıkış fişi referansı * |
| `OUTSTTRDATE` | datetime |  | Çıkış hareketi tarihi * |
| `INSTTRREF` | int |  | Giriş hareketi referansı * |
| `INSTFCREF` | int |  | Giriş fişi referansı * |
| `INSTTRDATE` | datetime |  | Giriş hareketi tarihi * |
| `LINENR` | smallint |  | Satır numarası |
| `AMOUNT` | float |  | Miktar/tutar |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `STOCKREF` + `VARIANTREF`; `OUTSTTRREF`; `INSTTRREF`; `STOCKREF` + `VARIANTREF` + `OUTSTTRDATE`; `STOCKREF` + `VARIANTREF` + `INSTTRREF`; `OUTSTTRREF` + `LINENR`; `INSTTRREF` + `LINENR`


## LG_XXX_XX_STFEXCH

Malzeme fişi toplamlarının ek döviz karşılıkları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHEREF` | int |  | Fiş referansı |
| `ADDDISCOUNTSX` | float |  | Satıra Uygulanan Ek İndirimler (ek döviz) * |
| `TOTALDISCOUNTSX` | float |  | Toplam İndirimler (ek döviz) * |
| `TOTALDISCOUNTEDX` | float |  | İndirimler Satır Toplamı (ek döviz) * |
| `ADDEXPENSESX` | float |  | Satıra Uygulanan Ek Masraflar (ek döviz) * |
| `TOTALEXPENSESX` | float |  | Toplam Masraflar (ek döviz) * |
| `DISTEXPENSEX` | float |  | Malzemelere Dağıtılacak Maliyet (ek döviz) * |
| `TOTALDEPOZITOX` | float |  | Toplam Depozito (ek döviz) * |
| `TOTALPROMOTIONSX` | float |  | Toplam Promosyonlar (ek döviz) * |
| `VATINCGROSSX` | float |  | KDV Dahil Tutar (ek döviz) * |
| `TOTALVATX` | float |  | Toplam KDV (ek döviz) * |
| `GROSSTOTALX` | float |  | Toplam (ek döviz) * |
| `TOTALADDTAXX` | float |  | Ek Vergi Toplamı (ek döviz) * |
| `TOTALEXADDTAXX` | float |  | İstisna ek vergi toplamı (ek döviz) * |
| `BAGKURX` | float |  | Bağ-Kur kesintisi (ek döviz) * |
| `STOPAJX` | float |  | Stopaj (ek döviz) * |
| `SSDFX` | float |  | SSDF kesintisi (ek döviz) * |
| `BORSAX` | float |  | Borsa kesintisi (ek döviz) * |
| `KOMISYONX` | float |  | Komisyon (ek döviz) * |
| `KOMKDVX` | float |  | Komisyon KDV'si (ek döviz) * |
| `EK1X` | float |  | Ek kesinti 1 (ek döviz) * |
| `EK2X` | float |  | Ek kesinti 2 (ek döviz) * |
| `EK3X` | float |  | Ek kesinti 3 (ek döviz) * |
| `EK4X` | float |  | Ek kesinti 4 (ek döviz) * |
| `EK5X` | float |  | Ek kesinti 5 (ek döviz) * |
| `TOTALSERVICESX` | float |  | Hizmet toplamı (ek döviz) * |
| `ADDEXPENSESVATX` | float |  | Ek masraf KDV'si (ek döviz) * |
| `TOTALEXPENSESVATX` | float |  | Toplam masraf KDV'si (ek döviz) * |

**İndeksler:** `FICHEREF`


## LG_XXX_XX_STLINEEXCH

Malzeme hareketi tutarlarının ek döviz karşılıkları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TRANSREF` | int |  | Hareket referansı |
| `PRICEX` | float |  | Birim fiyat (ek döviz) * |
| `TOTALX` | float |  | Toplam (ek döviz) * |
| `DISTCOSTX` | float |  | Satıra Dağıtılan Maliyet (ek döviz) * |
| `DISTDISCX` | float |  | Satıra Dağıtılan İndirim (ek döviz) * |
| `DISTEXPX` | float |  | Satıra Dağıtılan Masraf (ek döviz) * |
| `DISTPROMX` | float |  | Satıra Dağıtılan Promosyon (ek döviz) * |
| `VATAMNTX` | float |  | Net KDV Tutarı (ek döviz) * |
| `VATMATRAHX` | float |  | KDV matrahı (ek döviz) * |
| `LINENETX` | float |  | Net Satır Toplamı (ek döviz) * |
| `DISTADDEXPX` | float |  | Satıra Dağıtılan Ek Masraf (ek döviz) * |
| `NETDISCAMNTX` | float |  | Net İndirim Tutarı (ek döviz) * |
| `VATCALCDIFFX` | float |  | Alım faturasında KDV farkı (ek döviz) * |
| `EUVATAMOUNTX` | float |  | AB KDV tutarı (ek döviz) * |
| `ADDTAXAMOUNTX` | float |  | Ek Vergi Tutarı (ek döviz) * |
| `ADDTAXCONVFACTX` | float |  | Ek Vergi Çevrim Katsayısı (ek döviz) * |
| `ADDTAXDISCAMOUNTX` | float |  | Ek Vergi İndirim Tutarı (ek döviz) * |
| `EXADDTAXAMNTX` | float |  | İstisna ek vergi tutarı (ek döviz) * |
| `EXADDTAXCONVFX` | float |  | İstisna ek vergi çevrim katsayısı (ek döviz) * |
| `ADDTAXVATMATRAHX` | float |  | Ek vergi KDV matrahı (ek döviz) * |
| `DISTEXPVATX` | float |  | Dağıtılan masraf KDV'si (ek döviz) * |

**İndeksler:** `TRANSREF`


## LG_XXX_XX_STFCEXTINF

Malzeme fişi ek bilgileri (Intrastat) *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STFCREF` | int |  | Malzeme Fişleri Referansı |
| `ARTDESGES` | varchar | 17 | Ticaret Cinsi |
| `VERKEHRSZ` | varchar | 17 | Verkehrszweign |
| `VERFAHREN` | varchar | 17 | Verfahren (Export-Import) |

**İndeksler:** `STFCREF`


## LG_XXX_PTSNOTICE

Paket transfer sistemi (PTS) bildirimleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOCNUMBER` | varchar |  | Belge numarası |
| `DOCDATE` | datetime |  | Belge tarihi |
| `GTIN` | varchar |  | GTIN numarası |
| `LOTNUMBER` | varchar |  | Lot numarası |
| `EXPIRATIONDATE` | datetime |  | Son kullanma tarihi |
| `SERIALNUMBER` | varchar |  | Seri numarası |
| `PRODUCTIONDATE` | datetime |  | Üretim tarihi |
| `STOCKREF` | int |  | Malzeme referansı |
| `READFLAG` | smallint |  | Okundu |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](#lg_xxx_items) | * |


## LG_XXX_PERFTEST

Performans testi kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) |
| `CARDTYPE` | smallint |  | Kart Türü |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `STGRPCODE` | varchar |  | Malzeme Grup Kodu |
| `PRODUCERCODE` | varchar |  | Üretici Kodu |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `CLASSTYPE` | smallint |  | Sınıf Türü |
| `PURCHBRWS` | smallint |  | Satınalma Kullanım Yeri |
| `SALESBRWS` | smallint |  | Satış ve Dağıtım Kullanım Yeri |
| `MTRLBRWS` | smallint |  | Malzeme Yönetimi Kullanım Yeri |
| `VAT` | float |  | KDV |
| `PAYMENTREF` | int |  | Ödeme Planı Referansı |
| `TRACKTYPE` | smallint |  | İzleme Yöntemi |
| `LOCTRACKING` | smallint |  | Stok Yeri Takibi |
| `TOOL` | smallint |  | Araç mı |
| `AUTOINCSL` | smallint |  | Otomatik Lot/Seri Numarası Artırımı |
| `DIVLOTSIZE` | smallint |  | Bölünebilir Lot Büyüklüğü |
| `SHELFLIFE` | float |  | Raf Ömrü |
| `SHELFDATE` | smallint |  | Raf ömrü birimi (0: gün, 1: hafta, 2: ay, 3: yıl) |
| `DOMINANTREFS1` | int |  | Genel Bilgiler (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS2` | int |  | Ambar Parametreleri (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS3` | int |  | Fabrika Parametreleri (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS4` | int |  | İş İstasyonu Parametreleri (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS5` | int |  | Birimler (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS6` | int |  | Fiyatlar (Üst Malzeme Sınıfı Referansı) ITEMS |
| `DOMINANTREFS7` | int |  | Tablolu Malzeme Sınıfı Referansı |
| `DOMINANTREFS8` | int |  | Müşteri/Tedarikçi Bağlantıları (Üst Malzeme Sınıfı Referansı) |
| `DOMINANTREFS9` | int |  | Genel Muhasebe Hesabı Kodları (Üst Malzeme Sınıfı Referansı) |
| `DOMINANTREFS10` | int |  | Kalite Kontrol Kriteri Setleri (Üst Malzeme Sınıfı Referansı) |
| `DOMINANTREFS11` | int |  | Reçete Bağlantıları (Üst Malzeme Sınıfı Referansı) |
| `DOMINANTREFS12` | int |  | Kullanımda değil |
| `IMAGEINC` | smallint |  | Resim var |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `DEPRTYPE` | smallint |  | Amortisman Türü |
| `DEPRRATE` | float |  | Amortisman Oranı |
| `DEPRDUR` | smallint |  | Amortisman Süresi |
| `SALVAGEVAL` | float |  | Hurda Değeri |
| `REVALFLAG` | smallint |  | Yeniden Değerleme |
| `REVDEPRFLAG` | smallint |  | Değerleme Amortismanı |
| `PARTDEP` | smallint |  | Parçalı Amortisman |
| `DEPRTYPE2` | smallint |  | Ulusal Amortisman Türü |
| `DEPRRATE2` | float |  | Ulusal Amortisman Oranı |
| `DEPRDUR2` | smallint |  | Ulusal Amortisman Süresi |
| `REVALFLAG2` | smallint |  | Ulusal Yeniden Değerleme |
| `REVDEPRFLAG2` | smallint |  | Ulusal Değerleme Amortismanı |
| `PARTDEP2` | smallint |  | Ulusal Parçalı Amortisman |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `UNITSETREF` | int |  | Birim Seti Referansı |
| `QCCSETREF` | int |  | Kalite Kontrol Kriter Seti Referansı |
| `DISTAMOUNT` | float |  | Tablolu Malzeme Sınıfı Dağıtım Miktarı |
| `UNIVID` | varchar |  | Evrensel ürün kodu |
| `DISTLOTUNITS` | smallint |  | Lot Birimleri Dağıtılabilir |
| `COMBLOTUNITS` | smallint |  | Lot Birimleri Birleştirilebilir |
| `WFSTATUS` | int |  | İş akışı durumu |
| `DISTPOINT` | float |  | Dağıtım Noktası |
| `CAMPPOINT` | float |  | Kampanya Puanı |
| `CANUSEINTRNS` | smallint |  | Hareketlerde Kullanılabilir |
| `ISONR` | varchar |  | Malzeme ISO Numarası |
| `GROUPNR` | varchar |  | Grup numarası |
| `PRODCOUNTRY` | varchar |  | Üretildiği Ülke |
| `ADDTAXREF` | int |  | Ek Vergi Referansı |
| `QPRODAMNT` | float |  | Hızlı Üretim Miktarı |
| `QPRODUOM` | int |  | Hızlı Üretim Birimi |
| `QPRODSRCINDEX` | smallint |  | Hızlı Üretim Ambarı |
| `EXTACCESSFLAGS` | int |  | 1. E-iş ortamında erişilebilir 2. Satış noktalarında erişilebilir |
| `PACKET` | smallint |  | Paket |
| `SALVAGEVAL2` | float |  | Uluslararası Hurda Değeri |
| `SELLVAT` | float |  | Satışlar KDV Oranı |
| `RETURNVAT` | float |  | İade KDV Oranı |
| `LOGOID` | varchar |  | Logo ID |
| `LIDCONFIRMED` | smallint |  | Logo ID Onaylansın mı? (Evet / Hayır) |
| `GTIPCODE` | varchar |  | GTIP Kodu |
| `EXPCTGNO` | varchar |  | İhracat Kategori Numarası |
| `B2CCODE` | varchar |  | E-Mağaza Kodu |
| `MARKREF` | int |  | Marka referansı |
| `IMAGE2INC` | smallint |  | İkinci resim var |
| `AVRWHDURATION` | float |  | Stokta Kalma Süresi |
| `EXTCARDFLAGS` | int |  | Dış kart işaretleri |
| `MINORDAMOUNT` | float |  | Asgari Sipariş |
| `FREIGHTPLACE` | varchar |  | Sevkiyat Çıkış Yeri |
| `FREIGHTTYPCODE1` | varchar |  | Sevkiyat Türü1 |
| `FREIGHTTYPCODE2` | varchar |  | Sevkiyat Türü2 |
| `FREIGHTTYPCODE3` | varchar |  | Sevkiyat Türü3 |
| `FREIGHTTYPCODE4` | varchar |  | Sevkiyat Türü4 |
| `FREIGHTTYPCODE5` | varchar |  | Sevkiyat Türü5 |
| `FREIGHTTYPCODE6` | varchar |  | Sevkiyat Türü6 |
| `FREIGHTTYPCODE7` | varchar |  | Sevkiyat Türü7 |
| `FREIGHTTYPCODE8` | varchar |  | Sevkiyat Türü8 |
| `FREIGHTTYPCODE9` | varchar |  | Sevkiyat Türü9 |
| `FREIGHTTYPCODE10` | varchar |  | Sevkiyat Türü10 |
| `STATECODE` | varchar |  | Eyalet Kodu |
| `STATENAME` | varchar |  | Eyalet İsmi |
| `EXPCATEGORY` | varchar |  | İhraç Kategorisi |
| `LOSTFACTOR` | float |  | Fire Faktörü |
| `TEXTINCENG` | smallint |  | Ayrıntılı Açıklama İçerir (İng) |
| `EANBARCODE` | varchar |  | Ürün Barkodu (EAN) |
| `DEPRCLASSTYPE` | varchar |  | Amortisman sınıfı türü |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı |
| `SELLPRVAT` | float |  | Perakende satış KDV oranı (%) |
| `RETURNPRVAT` | float |  | Perakende satış iade KDV oranı (%) |
| `LOWLEVELCODES1` … `LOWLEVELCODES10` | int |  | Düşük seviye kodu * (10 alan) |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |
| `QPRODDEPART` | smallint |  | Bölüm (hızlı üretim fişi) |
| `CANCONFIGURE` | smallint |  | Malzeme varyantı seçilebilir |
| `CHARSETREF` | int |  | Özellik seti referansı |
| `CANDEDUCT` | smallint |  | Tevkifat uygula |
| `CONSCODEREF` | int |  | Konsolosluk kodu referansı |
| `SPECODE2` | varchar |  | Özel kod 2 |
| `SPECODE3` | varchar |  | Özel kod 3 |
| `SPECODE4` | varchar |  | Özel kod 4 |
| `SPECODE5` | varchar |  | Özel kod 5 |
| `EXPENSE` | smallint |  | Sabit kıymet türü (0: sabit kıymet, 1: sabit kıymet gideri) |
| `ORIGIN` | varchar |  | Geldiği Ülke |
| `NAME2` | varchar |  | Açıklama 2 |
| `COMPKDVUSE` | smallint |  | KDV oranını bütün karma koli satırlarına uygula |
| `USEDINPERIODS` | smallint |  | Diğer dönemlerde kullanıldı |
| `EXIMTAX1` … `EXIMTAX5` | float |  | Dış ticaret vergisi * (5 alan) |
| `PRODUCTLEVEL` | smallint |  | Üretim girdi seviyesi |
| `APPSPEVATMATRAH` | smallint |  | Özel matrah uygula |
| `NAME3` | varchar |  | Açıklama 3 |
| `FACOSTKEYS` | smallint |  | Sabit kıymet ek maliyeti (onay kutusu) |
| `KKLINESDISABLE` | smallint |  | Karma koli içeriği değiştirilmesin (onay kutusu) |
| `APPROVE` | smallint |  | Kilit/onay bilgisi |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi |
| `GLOBALID` | varchar |  | Global kimlik |
| `SALEDEDUCTPART1` | smallint |  | Satış tevkifat oranının payı |
| `SALEDEDUCTPART2` | smallint |  | Satış tevkifat oranının paydası |
| `PURCDEDUCTPART1` | smallint |  | Satınalma tevkifat oranının payı |
| `PURCDEDUCTPART2` | smallint |  | Satınalma tevkifat oranının paydası |
| `CATEGORYID` | varchar |  | Kategori kodu |
| `CATEGORYNAME` | varchar |  | Kategori adı |
| `KEYWORD1` … `KEYWORD5` | varchar |  | Anahtar kelime * (5 alan) |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `DEMANDMEETSORTFLD1` … `DEMANDMEETSORTFLD5` | varchar |  | Talep karşılama sıralama alanı * (5 alan) |
| `DEDUCTCODE` | varchar |  | Tevkifat kodu * |
| `PROJECTREF` | int |  | Proje Referansı |
| `NAME4` | varchar |  | Açıklama 4 * |
| `QPRODSUBAMNT` | float |  | Hızlı üretim alt miktarı * |
| `QPRODSUBUOM` | int |  | Hızlı üretim alt birimi * |
| `QPRODSUBSRCINDEX` | smallint |  | Hızlı üretim alt ambarı * |
| `QPRODSUBDEPART` | smallint |  | Hızlı üretim alt bölümü * |
| `PORDAMNTTOLERANCE` | float |  | Satınalma siparişi miktar toleransı * |
| `SORDAMNTTOLERANCE` | float |  | Satış siparişi miktar toleransı * |
| `MULTIADDTAX` | smallint |  | Birden fazla ek vergi * |
| `CPACODE` | varchar |  | CPA kodu * |
| `PUBLICCOUNTRYREF` | int |  | Ülke referansı * |
| `FAUSEFULLIFECODE` | varchar |  | Sabit kıymet faydalı ömür kodu * |
| `FAUSEFULLIFECODE2` | varchar |  | Sabit kıymet faydalı ömür kodu 2 * |
| `MOLD` | smallint |  | Kalıp * |
| `MOLDLIFETRACKTYPE` | smallint |  | Kalıp ömür izleme türü * |
| `MOLDUSAGELIFE` | float |  | Kalıp kullanım ömrü * |
| `MOLDFACTOR` | smallint |  | Kalıp katsayısı * |
| `MOLDMAINTNUMBER` | int |  | Kalıp bakım sayısı * |
| `MOLDMAINTLIFETYPE` | smallint |  | Kalıp bakım ömrü türü * |
| `MOLDMAINTLIFE` | float |  | Kalıp bakım ömrü * |
| `MOLDLIFEASRATIO` | smallint |  | Kalıp ömrü oran olarak * |
| `MOLDMAINTTYPE` | smallint |  | Kalıp bakım türü * |
| `MOLDMAINTBEGDATE` | datetime |  | Kalıp bakım başlangıç tarihi * |
| `MOLDMAINTPERIOD` | float |  | Kalıp bakım periyodu * |
| `MOLDMAINTPERUNIT` | smallint |  | Kalıp bakım periyodu birimi * |
| `OBTAINTYPE` | smallint |  | Temin türü * |
| `GAINTYPE` | smallint |  | Kazanç türü * |
| `FORECASTCODE` | varchar |  | Tahmin kodu * |
| `SALESLIMITQUANTITY` | float |  | Satış limit miktarı * |
| `NODISCOUNT` | smallint |  | İndirim uygulanmaz * |
| `LEVELCONTROL` | smallint |  | Seviye kontrolü * |
| `NOTIFYCRDREF` | int |  | Bildirim yapılacak cari hesap referansı * |
| `UETDSTRANSPORTTYPE` | smallint |  | U-ETDS taşıma türü * |
| `UETDSLOADTYPE` | varchar |  | U-ETDS yük türü * |
| `UETDSLOADTYPEDEF` | varchar |  | U-ETDS yük türü açıklaması * |
| `UETDSTRANSPORTMODE` | smallint |  | U-ETDS taşıma şekli * |
| `UETDSUNCODE` | varchar |  | U-ETDS UN (tehlikeli madde) kodu * |
| `UETDSUNDEF` | varchar |  | U-ETDS UN kodu açıklaması * |
| `UETDSLOADUNIT` | varchar |  | U-ETDS yük birimi * |
| `TSENR` | varchar |  | TSE numarası * |
| `PAYERNAME` | varchar |  | Ödeyici adı * |
| `PAYERSUBTITLE` | varchar |  | Ödeyici alt başlığı * |
| `PAYERBARCODE` | varchar |  | Ödeyici barkodu * |
| `PAYERPURCHPRICE` | float |  | Ödeyici alış fiyatı * |
| `PAYERSALESPRICE` | float |  | Ödeyici satış fiyatı * |
| `PAYERID` | varchar |  | Ödeyici kurum kimliği * |
| `PAYERACTIVE` | smallint |  | Ödeyici kaydı etkin * |
| `PURCHDEDUCTCODE` | varchar |  | Satınalma tevkifat kodu * |
| `EXIMREGTYPREF` | int |  | Dış ticaret rejim türü referansı * |
| `PROFITMARGINRATE` | float |  | Kâr marjı oranı * |
| `ORDCMPRICETYPECODE` | varchar |  | Sipariş taahhüt fiyat türü kodu * |
| `PURCHDISPRATETOT` | float |  | Satınalma indirim oranı toplamı * |
| `SALESDISPRATETOT` | float |  | Satış indirim oranı toplamı * |
| `ADDTAXPURCHBRWS` | smallint |  | Ek vergi satınalmada kullanılır * |
| `ADDTAXSALESBRWS` | smallint |  | Ek vergi satışta kullanılır * |
| `DRAFTOFFERBRWS` | smallint |  | Taslak teklifte kullanılır * |
| `PRODCLREF` | int |  | Üretici cari hesap referansı |
| `TIBBICIHAZ` | smallint |  | Tıbbi cihaz * |
| `GTIN_UNO` | varchar |  | GTIN / ürün numarası * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `QCCSETREF` | [`LG_XXX_QCSET`](20-kalite-kontrol.md#lg_xxx_qcset) | * |
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](25-vergi-ve-beyanname.md#lg_xxx_addtax) | * |
| `MARKREF` | [`LG_XXX_MARK`](#lg_xxx_mark) | * |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |
| `CHARSETREF` | [`LG_XXX_CHARSET`](#lg_xxx_charset) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `NOTIFYCRDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `CODE`; `NAME`; `PRODUCERCODE`; `STGRPCODE`; `CLASSTYPE` + `ACTIVE` + `CODE`; `CLASSTYPE` + `ACTIVE` + `NAME`; `PURCHBRWS` + `CLASSTYPE` + `ACTIVE` + `CODE`; `SALESBRWS` + `CLASSTYPE` + `ACTIVE` + `CODE`; `MTRLBRWS` + `CLASSTYPE` + `ACTIVE` + `CODE`; `UNITSETREF`; `PURCHBRWS` + `CLASSTYPE` + `ACTIVE` + `NAME`; `SALESBRWS` + `CLASSTYPE` + `ACTIVE` + `NAME`; `MTRLBRWS` + `CLASSTYPE` + `ACTIVE` + `NAME`; `LOGOID`; `ACTIVE` + `CODE`; `ACTIVE` + `NAME`; `DOMINANTREFS5`; `CARDTYPE` + `DOMINANTREFS5`; `ACTIVE` + `CARDTYPE`; `CLASSTYPE` + `DOMINANTREFS5` + `LOGICALREF`; `LOWLEVELCODES1` + `LOWLEVELCODES2` + `LOWLEVELCODES3` + `LOWLEVELCODES4` + `LOWLEVELCODES5` + `LOWLEVELCODES6` + `LOWLEVELCODES7` + `LOGICALREF`
