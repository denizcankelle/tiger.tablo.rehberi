# Sipariş, Talep ve Teklif Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) | Sipariş fişlerinin başlık bilgileri | 111 |
| [`LG_XXX_XX_ORFLINE`](#lg_xxx_xx_orfline) | Sipariş fişi satırları | 165 |
| [`LG_XXX_XX_ORDFEXCH`](#lg_xxx_xx_ordfexch) | Sipariş toplamlarının ek döviz karşılıkları * | 29 |
| [`LG_XXX_XX_ORDLINEEXCH`](#lg_xxx_xx_ordlineexch) | Sipariş satırı tutarlarının ek döviz karşılıkları * | 22 |
| [`LG_XXX_XX_ORDPEGGING`](#lg_xxx_xx_ordpegging) | Satınalma siparişi karşılama bağlantıları | 25 |
| [`LG_XXX_XX_ORDCMFINTRANS`](#lg_xxx_xx_ordcmfintrans) | Sipariş taahhüt finans hareketleri * | 6 |
| [`LG_XXX_XX_ORDCMPRICE`](#lg_xxx_xx_ordcmprice) | Sipariş taahhüt fiyatları * | 6 |
| [`LG_XXX_XX_STSHIPPEDAMOUNT`](#lg_xxx_xx_stshippedamount) | Sipariş satırlarının sevk edilen miktarları | 5 |
| [`LG_XXX_XX_DEMANDFICHE`](#lg_xxx_xx_demandfiche) | Talep fişleri | 37 |
| [`LG_XXX_XX_DEMANDLINE`](#lg_xxx_xx_demandline) | Talep fişi satırları | 74 |
| [`LG_XXX_XX_DEMANDPEGGING`](#lg_xxx_xx_demandpegging) | Talep karşılama bağlantıları | 33 |
| [`LG_XXX_PURCHOFFER`](#lg_xxx_purchoffer) | Satınalma teklifleri ve sözleşmeleri | 149 |
| [`LG_XXX_PURCHOFFERLN`](#lg_xxx_purchofferln) | Satınalma teklif/sözleşme satırları | 186 |
| [`LG_XXX_OFFFCEXCH`](#lg_xxx_offfcexch) | Teklif toplamlarının ek döviz karşılıkları * | 29 |
| [`LG_XXX_OFFLINEEXCH`](#lg_xxx_offlineexch) | Teklif satırı tutarlarının ek döviz karşılıkları * | 22 |

## LG_XXX_XX_ORFICHE

Sipariş fişlerinin başlık bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TRCODE` | smallint |  | Fiş Türü (1: Alınan siparişler; 2: Verilen siparişler) |
| `FICHENO` | varchar | 9 | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `RECVREF` | int |  | Müşteri Cari Hesap Referansı |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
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
| `GENEXP1` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP2` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP3` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP4` | varchar | 51 | Fiş Genel Açıklaması |
| `GENEXP5` | varchar | 51 | Fiş genel açıklaması |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `STATUS` | smallint |  | Onay bilgisi (1: Öneri, 2: Sevkedilemez, 4: Sevkedilebilir) |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `SHPTYPCOD` | varchar | 13 | Teslimat Şekli |
| `SHPAGNCOD` | varchar | 13 | Taşıyıcı Kodu |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `TIME_` | int |  | Zaman |
| `SOURCECOSTGRP` | smallint |  | Kaynak Ambar Maliyet Grubu |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `SHIPINFOREF` | int |  | Teslimat Bilgisi referansı |
| `CUSTORDNO` | varchar | 25 | Müşteri Sipariş Fişi Numarası |
| `SENDCNT` | smallint |  | Gönderilenlerin Sayısı |
| `DLVCLIENT` | smallint |  | Teslimat Adresi Müşteri Tipi |
| `DOCTRACKINGNR` | varchar | 21 | Belge İzleme Numarası |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi |
| `OFFERREF` | int |  | Teklifler log. referansı |
| `OFFALTREF` | int |  | Teklif Alternatif log. referansı |
| `TYP` | smallint |  | Değer (0:Sipariş) |
| `ALTNR` | smallint |  | Kullanımda Değil |
| `ADVANCEPAYM` | float |  | Kullanımda Değil |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `TRNET` | float |  | İşlem dövizi tutarı |
| `PAYMENTTYPE` | smallint |  | Ödeme türü |
| `ONLYONEPAYLINE` | smallint |  | Tek satırlı ödeme hareketi |
| `OPSTAT` | smallint |  | Hareket durumu |
| `WITHPAYTRANS` | smallint |  | Ödemeli / Ödemesiz? |
| `PROJECTREF` | int |  | Proje Referansı |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı |
| `UPDTRCURR` | smallint |  | Güncellenen İşlem Dövizi |
| `GENEXP6` | varchar | 51 | Genel açıklama 6 |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler |
| `REVISNR` | varchar | 17 | Revizyon numarası |
| `LASTREVISION` | smallint |  | Son revizyon numarası |
| `SLSOPPRREF` | int |  | Satış fırsatı referansı |
| `SLSACTREF` | int |  | Satış aktivitesi referansı |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `TOTALADDTAX` | float |  | Ek vergi toplamı |
| `APPROVE` | smallint |  | Onay durumu |
| `APPROVEDATE` | datetime |  | Onay tarihi |
| `DEDUCTIONPART1` | smallint |  | Tevkifat oranı (pay) |
| `DEDUCTIONPART2` | smallint |  | Tevkifat oranı (payda) |
| `GLOBALID` | varchar | 51 | Global kimlik |
| `LEASINGREF` | int |  | Leasing kaydı referansı |
| `CAMPAIGNCODE` | varchar | 25 | Kampanya kodu |
| `TOTALEXPENSESVAT` | float |  | Masrafların KDV toplamı |
| `DEVIR` | smallint |  | Devir |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |
| `DELIVERYCODE` | varchar | 11 | Teslimat kodu |
| `EINVOICETYP` | smallint |  | E-Fatura tipi |
| `EINVOICE` | smallint |  | E-Fatura |
| `INSTEADOFDESP` | smallint |  | İrsaliye yerine geçer |
| `VATEXCEPTCODE` | varchar | 11 | KDV istisna kodu |
| `VATEXCEPTREASON` | varchar | 201 | KDV istisna sebebi |
| `ATAXEXCEPTCODE` | varchar | 11 | Ek vergi istisna kodu |
| `ATAXEXCEPTREASON` | varchar | 201 | Ek vergi istisna nedeni |
| `CONTACTREF` | int |  | İlgili kişi referansı |
| `STFICHEREF` | int |  | Malzeme fişi referansı |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREATEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREADEDDATE`, `RECSTATUS`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `RECVREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `EXTENREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) |  |
| `OFFALTREF` | [`LG_OFFALTER`](27-crm.md#lg_offalter) | * |
| `LEASINGREF` | [`LG_XXX_LEASINGREG`](15-sabit-kiymet.md#lg_xxx_leasingreg) | * |
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

**İndeksler:** `TRCODE` + `FICHENO`; `TRCODE` + `DATE_`; `CLIENTREF` + `TRCODE` + `DATE_`; `SALESMANREF` + `DATE_` + `TIME_`; `TRCODE`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_ORFLINE

Sipariş fişi satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `ORDFICHEREF` | int |  | Sipariş fişi referansı |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `LINETYPE` | smallint |  | Satır türü (0: Malzeme satırı; 1: Promosyon; 2: İndirim; 3: Masraf; 4: Hizmet; 5: Depozito; 6: Karma koli satırı; 7: Karma koli detayı; 8: Sabit kıymet satırı) |
| `PREVLINEREF` | int |  | Üst Malzeme Sınıfı Satır Referansı |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası |
| `DETLINE` | int |  | Malzeme sınıfı detay satırı (0 : Hayır, 1 : Evet) |
| `LINENO_` | smallint |  | Satır Numarası |
| `TRCODE` | smallint |  | Fiş Türü (1: Alınan siparişler; 2: Verilen siparişler) |
| `DATE_` | datetime |  | Tarih |
| `GLOBTRANS` | smallint |  | İndirim / Masraf ve Promosyon Satırları (0: Satır; 1: Genel) |
| `CALCTYPE` | smallint |  | Hesaplama Türü (0: Yüzde %; 1: Fonksiyon f(x); 2: Tutar TL) |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `VATACCREF` | int |  | KDV muhasebe hesabı referansı |
| `VATCENTERREF` | int |  | KDV masraf merkezi referansı |
| `PRACCREF` | int |  | Promosyon muhasebe hesabı referansı |
| `PRCENTERREF` | int |  | Promosyon masraf merkezi referansı |
| `PRVATACCREF` | int |  | Promosyon KDV Genel Muhasebe Hesabı Numarası |
| `PRVATCENREF` | int |  | Promosyon KDV Masraf Merkezi referansı |
| `PROMREF` | int |  | Promosyon kartı referansı |
| `SPECODE` | varchar | 17 | Özel Kod |
| `DELVRYCODE` | varchar | 5 | Teslimat Kodu |
| `AMOUNT` | float |  | Miktar |
| `PRICE` | float |  | Fiyat |
| `TOTAL` | float |  | Toplam |
| `SHIPPEDAMOUNT` | float |  | Sevkedilen Miktar |
| `DISCPER` | float |  | İndirim yüzdesi |
| `DISTCOST` | float |  | Satıra Dağıtılan Maliyet (Karma Koli) |
| `DISTDISC` | float |  | Satıra Dağıtılan İndirim (Karma Koli) |
| `DISTEXP` | float |  | Satıra Dağıtılan Masraf (Karma Koli) |
| `DISTPROM` | float |  | Satıra Dağıtılan Promosyon (Karma Koli) |
| `VAT` | float |  | KDV |
| `VATAMNT` | float |  | Net KDV Tutarı |
| `VATMATRAH` | float |  | KDV matrahı |
| `LINEEXP` | varchar | 31 | Satır Açıklaması |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Çevrim Katsayısı |
| `UINFO2` | float |  | Çevrim Katsayısı |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `VATINC` | smallint |  | KDV dahil / hariç |
| `CLOSED` | smallint |  | Sipariş kapandı |
| `DORESERVE` | smallint |  | Malzeme Rezerve Edilecek |
| `INUSE` | smallint |  | Kullanımda |
| `DUEDATE` | datetime |  | Teslimat Tarihi |
| `PRCURR` | smallint |  | Fiyatlandırma dövizi kuru |
| `PRPRICE` | float |  | Fiyat (Fiyatlandırma dövizi) |
| `REPORTRATE` | float |  | Raporlama dövizi kuru |
| `BILLEDITEM` | int |  | Faturalanacak Malzeme |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı |
| `CPSTFLAG` | smallint |  | Karma Koli Satırı |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `SOURCECOSTGRP` | smallint |  | Ambar maliyet grubu |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `LINENET` | float |  | Net Satır Toplamı |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `STATUS` | smallint |  | Onay bilgisi (1 : Öneri, 2 : Sevkedilemez, 4 : Sevkedilebilir) |
| `DREF` | smallint |  | Satır Dağıtım Şablonları Kayıt Referansı |
| `TRGFLAG` | smallint |  | Trigger işareti (0: Trigger kullanılacak; 1: Trigger kullanılmayacak) |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `TIME_` | int |  | Zaman |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `NETDISCFLAG` | smallint |  | Net İndirim Satırı ve Tutar İşareti |
| `NETDISCPERC` | float |  | Net İndirim Oranı (%) |
| `NETDISCAMNT` | float |  | Net İndirim Tutarı |
| `CONDITIONREF` | int |  | Satınalma / Satış koşulları referansı |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı |
| `ONVEHICLE` | float |  | Dağıtımda |
| `CAMPAIGNREFS1` … `CAMPAIGNREFS5` | int |  | Kampanya Kartı Referansı (5 alan) |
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
| `OFFERREF` | int |  | Teklifler referansı |
| `ORDERPARAM` | smallint |  | Kullanımda Değil |
| `ITEMASGREF` | int |  | Kullanımda Değil |
| `EXIMAMOUNT` | float |  | İthalat/İhracat Miktarı |
| `OFFTRANSREF` | int |  | Teklif işlemi log. referansı |
| `ORDEREDAMOUNT` | float |  | Sipariş miktarı |
| `ORGLOGOID` | varchar | 25 | Veri Merkezi |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `WITHPAYTRANS` | smallint |  | Ödemeli / Ödemesiz? |
| `PROJECTREF` | int |  | Proje Referansı |
| `POINTCAMPREFS1` … `POINTCAMPREFS4` | int |  | Puan kampanyası referansı (4 alan) |
| `CAMPPOINTS1` … `CAMPPOINTS4` | float |  | Kampanya puanı (4 alan) |
| `CMPGLINEREFS1` … `CMPGLINEREFS4` | int |  | Ek kampanya satırı referansı (4 alan) |
| `PRCLISTREF` | int |  | Fiyat kartı referansı |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler |
| `DEMFICHEREF` | int |  | Talep fişi referansı |
| `DEMTRANSREF` | int |  | Talep satırı referansı |
| `VARIANTREF` | int |  | Varyant referansı |
| `PRIORITY` | smallint |  | Öncelik |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `BOMREF` | int |  | Ürün reçetesi referansı |
| `BOMREVREF` | int |  | Ürün reçetesi revizyonu referansı |
| `ROUTINGREF` | int |  | Üretim rotası referansı |
| `OPERATIONREF` | int |  | Operasyon referansı |
| `WSREF` | int |  | İş istasyonu referansı |
| `ADDTAXRATE` | float |  | Ek vergi oranı |
| `ADDTAXCONVFACT` | float |  | Ek vergi çevrim katsayısı |
| `ADDTAXAMOUNT` | float |  | Ek vergi tutarı |
| `ADDTAXACCREF` | int |  | Ek vergi muhasebe hesabı referansı |
| `ADDTAXCENTERREF` | int |  | Ek vergi masraf merkezi referansı |
| `ADDTAXAMNTISUPD` | smallint |  | Ek vergi tutarı elle değiştirildi |
| `ADDTAXDISCAMOUNT` | float |  | Ek vergi indirim tutarı |
| `ADDTAXVATMATRAH` | float |  | Ek vergi KDV matrahı |
| `SPECODE2` | varchar | 41 | Özel kod 2 |
| `RESERVEDATE` | datetime |  | Rezervasyon tarihi |
| `CANDEDUCT` | smallint |  | Tevkifat uygulanabilir |
| `UNDERDEDUCTLIMIT` | smallint |  | Tevkifat limitinin altında |
| `GLOBALID` | varchar | 51 | Global kimlik |
| `DEDUCTIONPART1` | smallint |  | Tevkifat oranı (pay) |
| `DEDUCTIONPART2` | smallint |  | Tevkifat oranı (payda) |
| `PARENTLNREF` | int |  | Üst satır referansı |
| `RESERVEAMOUNT` | float |  | Rezerve miktarı |
| `DEDUCTCODE` | varchar | 11 | Tevkifat kodu |
| `BOMTYPE` | smallint |  | Ürün reçetesi türü |
| `DEVIR` | smallint |  | Devir kaydı |
| `FAREGREF` | int |  | Sabit kıymet kaydı referansı |
| `VATEXCEPTCODE` | varchar | 11 | KDV istisna kodu |
| `VATEXCEPTREASON` | varchar | 201 | KDV istisna sebebi |
| `ATAXEXCEPTCODE` | varchar | 11 | Ek vergi istisna kodu |
| `ATAXEXCEPTREASON` | varchar | 201 | Ek vergi istisna nedeni |
| `CPACODE` | varchar | 25 | CPA kodu |
| `GTIPCODE` | varchar | 25 | GTİP kodu |
| `ADDTAXREF` | int |  | Ek vergi referansı |
| `ADDTAXEFFECTKDV` | smallint |  | Ek vergi KDV matrahını etkiler |
| `ADDTAXINLINENET` | smallint |  | Ek vergi satır net tutarına dahil |
| `DRAFTSTOCKNAME` | varchar | 51 | Taslak malzeme adı |
| `DRAFTSTOCKNAME2` | varchar | 201 | Taslak malzeme adı 2 |
| `DRAFTSTOCKNAME3` | varchar | 201 | Taslak malzeme adı 3 |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `RECSTATUS`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | `LINETYPE = 0, 5, 6, 7` |
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PROMREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) |  |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) |  |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) |  |
| `DREF` | [`LG_XXX_DISTTEMP`](16-uretim-tanimlari.md#lg_xxx_disttemp) |  |
| `PREVLINEREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `PREVLINENO` | [`LG_XXX_XX_ORFLINE`](#lg_xxx_xx_orfline) |  |
| `STOCKREF` | [`LG_XXX_PRCARDS`](06-satis-ve-fiyat.md#lg_xxx_prcards) | `LINETYPE = 1` |
| `STOCKREF` | [`LG_XXX_DECARDS`](06-satis-ve-fiyat.md#lg_xxx_decards) | `LINETYPE = 2, 3` |
| `STOCKREF` | [`LG_XXX_SRVCARD`](07-hizmet.md#lg_xxx_srvcard) | `LINETYPE = 4` |
| `STOCKREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | `LINETYPE = 8` |
| `CAMPAIGNREFS1` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS2` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS3` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS4` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `CAMPAIGNREFS5` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `POINTCAMPREF` | [`LG_XXX_CAMPAIGN`](06-satis-ve-fiyat.md#lg_xxx_campaign) |  |
| `PROMCLASITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `CMPGLINEREF` | [`LG_XXX_CMPGNLINE`](06-satis-ve-fiyat.md#lg_xxx_cmpgnline) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `PRCLISTREF` | [`LG_XXX_PRCLIST`](06-satis-ve-fiyat.md#lg_xxx_prclist) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) | * |
| `ROUTINGREF` | [`LG_XXX_ROUTING`](16-uretim-tanimlari.md#lg_xxx_routing) | * |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |
| `ADDTAXACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](25-vergi-ve-beyanname.md#lg_xxx_addtax) | * |

**İndeksler:** `STOCKREF` + `DATE_` + `TRCODE` + `ORDFICHEREF`; `DATE_` + `TRCODE` + `STOCKREF` + `ORDFICHEREF`; `ORDFICHEREF` + `LINENO_`; `CLIENTREF` + `DATE_` + `TRCODE`; `SALESMANREF` + `STOCKREF` + `TRCODE`; `UOMREF`; `PREVLINEREF` + `PREVLINENO` + `ORDFICHEREF`; `SITEID` + `ORGLOGICREF`


## LG_XXX_XX_ORDFEXCH

Sipariş toplamlarının ek döviz karşılıkları *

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


## LG_XXX_XX_ORDLINEEXCH

Sipariş satırı tutarlarının ek döviz karşılıkları *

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


## LG_XXX_XX_ORDPEGGING

Satınalma siparişi karşılama bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PURORDLNREF` | int |  | Verilen sipariş satır referansı |
| `PURORDFREF` | int |  | Verilen sipariş fiş referansı |
| `PARENTTYPE` | smallint |  | Talep/Kaynak Türü (0=Manüel 1=MPS 2=MRP 4=Satış Siparişleri) |
| `PARENTREF` | int |  | Alınan sipariş referansı |
| `ITEMALTER` | smallint |  | Alternatif Malzeme Kullanımı |
| `ITEMREF` | int |  | Alternatif Malzeme Referansı |
| `UNITREF` | int |  | Alternatif Birim Referansı |
| `MAINITEMREF` | int |  | Malzeme referansı |
| `MAINUNITREF` | int |  | Birim referansı |
| `MEETAMNT` | float |  | Alternatif İlişkili Miktar |
| `MAINMEETAMNT` | float |  | İlişkili Miktar |
| `SUPPLIERREF` | int |  | Verilen sipariş cari hesap referansı |
| `CUSTREF` | int |  | Alınan sipariş cari hesap referansı |
| `LINETYPE` | smallint |  | Satır Tipi |
| `DETLINE` | smallint |  | Detay Satırı |
| `PREVLINEREF` | int |  | Talep Tespiti referansı |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası |
| `LINENO_` | smallint |  | Satır Numarası |
| `VARIANTREF` | int |  | Varyant referansı |
| `MAINVARIANTREF` | int |  | Ana varyant referansı |
| `SALEORDFREF` | int |  | Satış siparişi fişi referansı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `MAINITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `MAINUNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `MAINVARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `PARENTTYPE` + `PARENTREF`; `PURORDLNREF`


## LG_XXX_XX_ORDCMFINTRANS

Sipariş taahhüt finans hareketleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TRANSREF` | int |  | Hareket referansı |
| `ORDFICHEREF` | int |  | Sipariş fişi referansı |
| `LINENO_` | smallint |  | Satır numarası |
| `FICHETYPE` | smallint |  | Fiş Türü |
| `AMOUNT` | float |  | Miktar/tutar |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) | * |


## LG_XXX_XX_ORDCMPRICE

Sipariş taahhüt fiyatları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ORDFICHEREF` | int |  | Sipariş fişi referansı |
| `LINENO_` | smallint |  | Satır numarası |
| `PRICETYPECODE` | varchar |  | Fiyat türü kodu * |
| `PRICE` | float |  | Fiyat |
| `DEFAULTFLG` | smallint |  | Öndeğer |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) | * |


## LG_XXX_XX_STSHIPPEDAMOUNT

Sipariş satırlarının sevk edilen miktarları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TRANSREF` | int |  | Hareket referansı |
| `ORDTRANSREF` | int |  | Sipariş fiş satırı log. referansı |
| `SHIPPEDAMOUNT` | float |  | Sevkedilen Miktar |
| `SHIPPEDRSRVAMT` | float |  | Sevk edilen rezerve miktarı * |

**İndeksler:** `TRANSREF` + `ORDTRANSREF`


## LG_XXX_XX_DEMANDFICHE

Talep fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar | 17 | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `STATUS` | smallint |  | Durumu |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `SOURCEINDEX` | smallint |  | Kaynak Ambar Numarası |
| `BRANCH` | smallint |  | Şube |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `DEMANDTYPE` | smallint |  | Talep Türü |
| `DEMANDREF` | int |  | MRPHEAD referansı |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `USERNO` | smallint |  | Kullanıcı numarası |
| `WFLOWCRDREF` | int |  | İş Akış Kartı Referansı |
| `PROJECTREF` | int |  | Proje Referansı |
| `PERREF` | int |  | Çalışan referansı * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |
| `NOTIFYCRDREF` | int |  | Bildirim yapılacak cari hesap referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `DEMANDREF` | [`LG_XXX_MRPHEAD`](18-mrp.md#lg_xxx_mrphead) |  |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `PERREF` | [`LH_XXX_PERSON`](34-bordro.md#lh_xxx_person) | * |
| `NOTIFYCRDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `DEMANDTYPE` + `FICHENO`; `DEMANDTYPE` + `DATE_` + `TIME_`


## LG_XXX_XX_DEMANDLINE

Talep fişi satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DEMANDFICHEREF` | int |  | Talep Fişi referansı |
| `ITEMREF` | int |  | Malzemeler referansı |
| `CLIENTREF` | int |  | Müşteri Kartı referansı |
| `AMOUNT` | float |  | Tutar |
| `MEETAMNT` | float |  | Sevkedilen Miktar |
| `CANCAMOUNT` | float |  | İptal edilen miktar |
| `UOMREF` | int |  | Birim seti log. referansı |
| `USREF` | int |  | Birim seti log. referansı |
| `UINFO1` … `UINFO8` | float |  | Çevrim Katsayısı (8 alan) |
| `MEETTYPE` | smallint |  | Teslimat Şekli (0=Alış Siparişi; 1=Üretim Emri; 2=Ambar Fişi) |
| `PROCUREDATE` | datetime |  | Temin tarihi |
| `SOURCEINDEX` | smallint |  | Kaynak Ambar Numarası |
| `BRANCH` | smallint |  | Şube |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `SPECODE` | varchar | 17 | Özel Kod |
| `LINEEXP` | varchar | 51 | Satır Açıklaması |
| `STATUS` | smallint |  | Durumu |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `PAYDEFREF` | int |  | Ödeme planı log. referansı |
| `LINETYPE` | smallint |  | Satır Tipi |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `CPSTFLAG` | smallint |  | Karma Koli Satırı |
| `DETLINE` | smallint |  | Detay Satırı |
| `PREVLINEREF` | int |  | Malzemeler referansı |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası |
| `LINENO_` | smallint |  | Satır Numarası |
| `USERNAME` | varchar | 25 | Kullanıcı adı |
| `FICHEDATE` | datetime |  | Fiş Tarihi |
| `MRPLINEREF` | int |  | MRPLINEREF referansı |
| `MRPHEADREF` | int |  | MRPHEADREF referansı |
| `ALTITEMUSE` | smallint |  | Alternatif malzeme kullanımı |
| `MRPHEADTYPE` | smallint |  | Talep/Teklif Planlama Türü (1=MPS 2=MRP) |
| `ORDPEGUSE` | smallint |  | Verilen sipariş bağlantıları |
| `ORDPEGAMOUNT` | float |  | Verilen sipariş bağlantıları miktarı |
| `PRICE` | float |  | Birim fiyat |
| `PROCURETIME` | int |  | Temin tarihi |
| `INVUSEPARAM` | smallint |  | 0: Tüm Ambarlar Kontrol Edilecek 1: Seçilen Ambarlar Kontrol Edilecek |
| `PRODORDREF` | int |  | Üretim Emirleri referansı |
| `POLINEREF` | int |  | Üretim Emri Satırları referansı |
| `DISPLINEREF` | int |  | İş emirleri referansı |
| `PLNSTFCREF` | int |  | Malzeme Fişleri Referansı |
| `PLNSTLREF` | int |  | Malzeme Hareketleri referansı |
| `PLNFICHEPER` | smallint |  | Planlanan fiş periyodu |
| `REALSRCINDEX` | smallint |  | Talep Satırı Kaynak Ambarı |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `PROJECTREF` | int |  | Proje Referansı |
| `CRSACCOUNTREF` | int |  | Karşı hesap referansı * |
| `CRSCENTERREF` | int |  | Karşı masraf merkezi referansı * |
| `CRSPROJECTREF` | int |  | Karşı proje referansı * |
| `PRCURR` | smallint |  | Fiyatlandırma dövizi türü |
| `PRPRICE` | float |  | Fiyat (Fiyatlandırma dövizi) |
| `VARIANTREF` | int |  | Varyant referansı |
| `MEETWITHSTOCK` | smallint |  | Stoktan karşıla |
| `FICHETYPE` | smallint |  | Fiş Türü |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRODORDTYP` | smallint |  | Üretim emri türü * |
| `BOMTYPE` | smallint |  | Reçete türü |
| `PRCLISTREF` | int |  | Alış/satış fiyat kartı referansı |
| `FRCLINEREF` | int |  | Tahmin satırı referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) | * |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) | * |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) | * |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `CRSCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `PRCLISTREF` | [`LG_XXX_PRCLIST`](06-satis-ve-fiyat.md#lg_xxx_prclist) | * |

**İndeksler:** `DEMANDFICHEREF` + `LINENO_`; `PROCUREDATE`; `DEMANDFICHEREF` + `PREVLINEREF` + `PREVLINENO`; `FICHEDATE`; `BOMREVREF`


## LG_XXX_XX_DEMANDPEGGING

Talep karşılama bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DEMANDLINEREF` | int |  | Talep Satırı referansı |
| `DEMANDFICHEREF` | int |  | Talep Fişi referansı |
| `PARENTTYPE` | smallint |  | Talep/Kaynak Türü (0=Manüel 1=MPS 2=MRP) |
| `PARENTREF` | int |  | MRPHEAD (Alt Tür = 1 ==>) |
| `CHILDTYPE` | smallint |  | Talep Karşılama Türü (0=Verilen sipariş; 1=Üretim emri; 2=Ambar fişi; 3=Stoktan Karşılanan) |
| `CHILDREF` | int |  | Bağlı alt satır referansı |
| `ITEMALTER` | smallint |  | Alternatif Malzeme Temini |
| `ITEMREF` | int |  | Malzemeler referansı |
| `UNITREF` | int |  | Birim seti log. referansı |
| `MAINITEMREF` | int |  | Malzemeler referansı |
| `MAINUNITREF` | int |  | Birim seti log. referansı |
| `MEETAMNT` | float |  | Karşılama Miktarı |
| `MAINMEETAMNT` | float |  | Sevkedilen Ana Malzeme Miktarı |
| `ORDPERIOD` | int |  | Periyot numarası |
| `CLIENTREF` | int |  | Müşteri Kartı referansı |
| `BOMMASTERREF` | int |  | Ürün Reçetesi Referansı |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `LINETYPE` | smallint |  | Satır Tipi |
| `DETLINE` | smallint |  | Detay Satırı |
| `PREVLINEREF` | int |  | Talep Tespiti referansı |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası |
| `LINENO_` | smallint |  | Satır Numarası |
| `PAYPLANREF` | int |  | Ödeme Planları |
| `PRICE` | float |  | Fiyat |
| `PROJECTREF` | int |  | Proje Referansı |
| `VARIANTREF` | int |  | Varyant referansı |
| `MAINVARIANTREF` | int |  | Ana varyant referansı |
| `FICHETYPE` | smallint |  | Fiş Türü |
| `BOMTYPE` | smallint |  | Reçete türü |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `DEMANDLINEREF` | [`LG_XXX_XX_DEMANDLINE`](#lg_xxx_xx_demandline) |  |
| `DEMANDFICHEREF` | [`LG_XXX_XX_DEMANDFICHE`](#lg_xxx_xx_demandfiche) |  |
| `PARENTREF` | [`LG_XXX_MRPHEAD`](18-mrp.md#lg_xxx_mrphead) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `BOMMASTERREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) | * |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) | * |
| `PAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `MAINVARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `PARENTTYPE` + `PARENTREF`; `CHILDTYPE` + `CHILDREF`; `DEMANDLINEREF` + `CHILDTYPE`; `LINETYPE` + `DEMANDFICHEREF`; `BOMREVREF`


## LG_XXX_PURCHOFFER

Satınalma teklifleri ve sözleşmeleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TRCODE` | smallint |  | Hareket türü |
| `FICHENO` | varchar |  | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `DOCODE` | varchar |  | Belge Numarası |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `RECVREF` | int |  | Müşteri Cari Hesap Referansı |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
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
| `GENEXP1` | varchar |  | Genel açıklama 1 |
| `GENEXP2` | varchar |  | Genel açıklama 2 |
| `GENEXP3` | varchar |  | Genel açıklama 3 |
| `GENEXP4` | varchar |  | Genel açıklama 4 |
| `GENEXP5` | varchar |  | Genel açıklama 5 |
| `GENEXP6` | varchar |  | Genel açıklama 6 |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `STATUS` | smallint |  | Durum |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `SHPTYPCOD` | varchar |  | Teslimat Şekli |
| `SHPAGNCOD` | varchar |  | Taşıyıcı Kodu |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) |
| `TRADINGGRP` | varchar |  | Ticari İşlem Grubu |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `WFSTATUS` | int |  | İş akışı durumu |
| `SHIPINFOREF` | int |  | Teslimat Bilgisi referansı |
| `CUSTORDNO` | varchar |  | Müşteri Sipariş Fişi Numarası |
| `SENDCNT` | smallint |  | Gönderilenlerin Sayısı |
| `DLVCLIENT` | smallint |  | Teslimat Adresi Müşteri Tipi |
| `DOCTRACKINGNR` | varchar |  | Belge İzleme Numarası |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |
| `OFFERREF` | int |  | Teklif referansı |
| `OFFALTREF` | int |  | Teklif referansı |
| `TYP` | smallint |  | Tür |
| `ALTNR` | smallint |  | Alternatif Numara |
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
| `UPDTRCURR` | smallint |  | Güncellenen İşlem Dövizi |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler (0: etkilemez, 1: etkiler) |
| `POFFERBEGDT` | datetime |  | Teklif başlangıç tarihi * |
| `POFFERENDDT` | datetime |  | Teklif bitiş tarihi * |
| `REVISNR` | varchar |  | Teklif revizyon num. |
| `LASTREVISION` | smallint |  | Son Revizyon |
| `CHECKAMOUNT` | smallint |  | Miktar kontrolü * |
| `SLSOPPRREF` | int |  | Satış fırsatı referansı |
| `SLSACTREF` | int |  | Satış faaliyeti referansı |
| `SLSCUSTREF` | int |  | CRM müşterisi referansı * |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `TOTALADDTAX` | float |  | Ek Vergi Toplamı |
| `TOTALEXADDTAX` | float |  | İstisna ek vergi toplamı * |
| `APPROVE` | smallint |  | Kilit/onay bilgisi |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi |
| `CHECKPRICE` | smallint |  | Fiyat kontrolü * |
| `TRANSFERWITHPAY` | smallint |  | Ödeme bilgisiyle aktar * |
| `FCSTATUSREF` | int |  | Fiş statüsü referansı * |
| `CHECKTOTAL` | smallint |  | Tutar kontrolü * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `CANTCREDEDUCT` | smallint |  | Tevkifat uygulanamaz * |
| `DEDUCTIONPART1` | smallint |  | Tevkifat oranının payı |
| `DEDUCTIONPART2` | smallint |  | Tevkifat oranının paydası |
| `GLOBALID` | varchar |  | Global kimlik |
| `DEFAULTFICHE` | smallint |  | Öndeğer fiş * |
| `LEASINGREF` | int |  | Leasing kaydı referansı |
| `CAMPAIGNCODE` | varchar |  | Kampanya kodu |
| `ADDEXPENSESVAT` | float |  | Ek masraf KDV'si * |
| `TOTALEXPENSESVAT` | float |  | Toplam masraf KDV'si |
| `DEVIR` | smallint |  | Devir |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |
| `DELIVERYCODE` | varchar |  | Teslimat kodu |
| `EINVOICETYP` | smallint |  | e-Fatura türü |
| `EINVOICE` | smallint |  | e-Fatura işareti * |
| `PUBLICBNACCREF` | int |  | Kamu ödemesi banka hesabı referansı * |
| `ACCEPTEINVPUBLIC` | smallint |  | Kamu kurumu e-Fatura mükellefi * |
| `INSTEADOFDESP` | smallint |  | İrsaliye yerine geçer |
| `VATEXCEPTCODE` | varchar |  | KDV istisna kodu |
| `VATEXCEPTREASON` | varchar |  | KDV istisna nedeni |
| `ATAXEXCEPTCODE` | varchar |  | Ek vergi istisna kodu |
| `ATAXEXCEPTREASON` | varchar |  | Ek vergi istisna nedeni |
| `TAXFREECHX` | smallint |  | Vergisiz satış (Tax Free) işareti * |
| `ORGDATE` | datetime |  | İlk tarih * |
| `ACTRENTING` | smallint |  | Kiralama * |
| `ADDDISCOUNTSVAT` | float |  | Ek indirim KDV'si * |
| `NOTIFYCRDREF` | int |  | Bildirim yapılacak cari hesap referansı * |
| `PAYERID` | varchar |  | Ödeyici kurum kimliği * |
| `PAYERTYPE` | smallint |  | Ödeyici kurum türü * |
| `COMMITMENT` | smallint |  | Taahhüt * |
| `CMBEGDATE` | datetime |  | Sözleşme başlangıç tarihi * |
| `CMENDDATE` | datetime |  | Sözleşme bitiş tarihi * |
| `CMEXP` | varchar |  | Sözleşme açıklaması * |
| `CMTYPE` | smallint |  | Sözleşme türü * |
| `CMAMOUNT` | float |  | Sözleşme miktarı * |
| `CMTOTAL` | float |  | Sözleşme tutarı * |
| `CMSHIPPEDAMOUNT` | float |  | Sözleşmeden sevk edilen miktar * |
| `CMSHIPPEDTOTAL` | float |  | Sözleşmeden sevk edilen tutar * |
| `CMPAYMENTTOTAL` | float |  | Sözleşme ödeme toplamı * |
| `CMPRICE` | float |  | Sözleşme fiyatı * |
| `CMPAIDTOTAL` | float |  | Sözleşme ödenen tutar * |
| `CMCANDEDUCT` | smallint |  | Sözleşmede tevkifat uygulanabilir * |
| `CMDEDUCTPART1` | smallint |  | Sözleşme tevkifat oranı (pay/payda) 1 * |
| `CMDEDUCTPART2` | smallint |  | Sözleşme tevkifat oranı (pay/payda) 2 * |
| `CMVAT` | float |  | Sözleşme KDV oranı * |
| `CMDEVIRODEMEBAKIYE` | float |  | Sözleşme devir ödeme bakiyesi * |
| `PAYERMICRO` | smallint |  | Ödeyici mikro bilgisi * |
| `CONTACTREF` | int |  | İlgili Kişi referansı |
| `STFICHEREF` | int |  | Malzeme fişi referansı |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `SHIPINFOREF` | [`LG_XXX_SHIPINFO`](03-cari.md#lg_xxx_shipinfo) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `WFLOWCRDREF` | [`LG_XXX_WFTASK`](28-is-akisi-ve-onay.md#lg_xxx_wftask) | * |
| `LEASINGREF` | [`LG_XXX_LEASINGREG`](15-sabit-kiymet.md#lg_xxx_leasingreg) | * |
| `PUBLICBNACCREF` | [`LG_XXX_BANKACC`](10-banka.md#lg_xxx_bankacc) | * |
| `NOTIFYCRDREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |

**İndeksler:** `TRCODE` + `TYP` + `FICHENO`; `TRCODE` + `TYP` + `DATE_` + `TIME_`; `CLIENTREF` + `TRCODE` + `TYP` + `DATE_` + `TIME_`; `OFFERREF` + `REVISNR`; `OFFALTREF` + `REVISNR`


## LG_XXX_PURCHOFFERLN

Satınalma teklif/sözleşme satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `ORDFICHEREF` | int |  | Sipariş fişi referansı |
| `CLIENTREF` | int |  | Cari hesap referansı |
| `LINETYPE` | smallint |  | Satır Tipi |
| `PREVLINEREF` | int |  | Üst Malzeme Sınıfı Satır Referansı |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası |
| `DETLINE` | smallint |  | Detay Satırı |
| `LINENO_` | smallint |  | Satır numarası |
| `TRCODE` | smallint |  | Hareket türü |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `GLOBTRANS` | smallint |  | İndirim / Masraf ve Promosyon Satırları |
| `CALCTYPE` | smallint |  | Tutar Hesabı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `VATACCREF` | int |  | KDV muhasebe hesabı referansı |
| `VATCENTERREF` | int |  | KDV masraf merkezi referansı |
| `PRACCREF` | int |  | Promosyon hesabı referansı |
| `PRCENTERREF` | int |  | Promosyon masraf merkezi referansı |
| `PRVATACCREF` | int |  | Promosyon KDV'si muhasebe hesabı referansı |
| `PRVATCENREF` | int |  | Promosyon KDV'si masraf merkezi referansı |
| `PROMREF` | int |  | Promosyon kartı referansı |
| `SPECODE` | varchar |  | Özel Kod |
| `DELVRYCODE` | varchar |  | Teslimat Kodu |
| `AMOUNT` | float |  | Miktar/tutar |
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
| `LINEEXP` | varchar |  | Satır Açıklaması |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `UINFO1` | float |  | Birim çevrim katsayısı 1 |
| `UINFO2` | float |  | Birim çevrim katsayısı 2 |
| `UINFO3` … `UINFO8` | float |  | Boyut Katsayısı (6 alan) |
| `VATINC` | smallint |  | KDV dahil / hariç |
| `CLOSED` | smallint |  | Kapanmış Teklif |
| `DORESERVE` | smallint |  | Malzeme Rezerve Edilecek |
| `INUSE` | smallint |  | Kullanımda |
| `DUEDATE` | datetime |  | Vade |
| `PRCURR` | smallint |  | Fiyatlandırma dövizi türü |
| `PRPRICE` | float |  | Fiyat (Fiyatlandırma dövizi) |
| `REPORTRATE` | float |  | RD Kuru |
| `BILLEDITEM` | int |  | Faturalanacak Malzeme |
| `PAYDEFREF` | int |  | Ödeme Planı Referansı |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı |
| `CPSTFLAG` | smallint |  | Karma Koli Satırı |
| `SOURCEINDEX` | smallint |  | Ambar Numarası |
| `SOURCECOSTGRP` | smallint |  | Kaynak Ambar Maliyet Grubu |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `LINENET` | float |  | Net Satır Toplamı |
| `SALESMANREF` | int |  | Satış Temsilcisi Referansı |
| `STATUS` | smallint |  | Durum |
| `DREF` | int |  | Dağıtım Şablonu referansı |
| `TRGFLAG` | smallint |  | Trigger işareti |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `WFSTATUS` | int |  | İş akışı durumu |
| `NETDISCFLAG` | smallint |  | Net İndirim Satırı ve Tutar İşareti |
| `NETDISCPERC` | float |  | Net İndirim Oranı (%) |
| `NETDISCAMNT` | float |  | Net İndirim Tutarı |
| `CONDITIONREF` | int |  | Satınalma / Satış koşulları referansı |
| `DISTRESERVED` | float |  | Dağıtım rezerve miktarı |
| `ONVEHICLE` | float |  | Dağıtımda |
| `CAMPAIGNREFS1` … `CAMPAIGNREFS5` | int |  | Kampanya Kartı Referansı (5 alan) |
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
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `OFFERREF` | int |  | Teklif referansı |
| `ORDERPARAM` | smallint |  | Sipariş parametresi |
| `ITEMASGREF` | int |  | Malzeme ataması referansı |
| `EXIMAMOUNT` | float |  | Dış ticaret miktarı |
| `OFFTRANSREF` | int |  | Teklif satırı referansı |
| `ORDEREDAMOUNT` | float |  | Sipariş miktarı |
| `ORGLOGOID` | varchar |  | Kaynak veri merkezi kaydı |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `WITHPAYTRANS` | smallint |  | Ödemeli / Ödemesiz? |
| `PROJECTREF` | int |  | Proje Referansı |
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
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler (0: etkilemez, 1: etkiler) |
| `FCTYP` | smallint |  | Fiş türü * |
| `PURCHOFFNR` | smallint |  | Satınalma teklif numarası * |
| `DEMFICHEREF` | int |  | Talep fişi referansı |
| `DEMTRANSREF` | int |  | Talep satırı referansı |
| `ALTPROMFLAG` | smallint |  | Alternatif promosyon uygulandı |
| `VARIANTREF` | int |  | Varyant referansı |
| `REFLVATACCREF` | int |  | Yansıtılan KDV muhasebe hesabı referansı |
| `REFLVATOTHACCREF` | int |  | Yansıtılan KDV karşı muhasebe hesabı referansı |
| `PRIORITY` | smallint |  | Öncelik |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `BOMREF` | int |  | Ürün Reçetesi Referansı |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `ROUTINGREF` | int |  | Üretim rotası referansı |
| `OPERATIONREF` | int |  | Operasyon referansı |
| `WSREF` | int |  | İş İstasyonu referansı |
| `ADDTAXRATE` | float |  | Ek Vergi Oranı |
| `ADDTAXCONVFACT` | float |  | Ek Vergi Çevrim Katsayısı |
| `ADDTAXAMOUNT` | float |  | Ek Vergi Tutarı |
| `ADDTAXACCREF` | int |  | Ek Vergi Genel Muhasebe Hesabı Referansı |
| `ADDTAXCENTERREF` | int |  | Ek Vergi Masraf Merkezi Referansı |
| `ADDTAXAMNTISUPD` | smallint |  | Güncel Ek Vergi Tutarı |
| `ADDTAXDISCAMOUNT` | float |  | Ek Vergi İndirim Tutarı |
| `EXADDTAXRATE` | float |  | İstisna ek vergi oranı |
| `EXADDTAXCONVF` | float |  | İstisna ek vergi çevrim katsayısı |
| `EXADDTAXAMNT` | float |  | İstisna ek vergi tutarı |
| `EUVATSTATUS` | int |  | AB KDV durumu * |
| `ADDTAXVATMATRAH` | float |  | Ek vergi matrahı |
| `CAMPPAYDEFREF` | int |  | Kampanya ödeme planı referansı |
| `RPRICE` | float |  | RD birim fiyat * |
| `ORGDUEDATE` | datetime |  | İlk teslim tarihi * |
| `ORGAMOUNT` | float |  | İlk miktar * |
| `ORGPRICE` | float |  | İlk fiyat * |
| `SPECODE2` | varchar |  | Özel kod 2 |
| `RESERVEDATE` | datetime |  | Rezerve tarihi |
| `CANDEDUCT` | smallint |  | Tevkifat uygula |
| `UNDERDEDUCTLIMIT` | smallint |  | Tevkifat limitinin altında |
| `GLOBALID` | varchar |  | Global kimlik |
| `DEDUCTIONPART1` | smallint |  | Tevkifat oranının payı |
| `DEDUCTIONPART2` | smallint |  | Tevkifat oranının paydası |
| `PARENTLNREF` | int |  | Üst malzeme hareketi referansı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `DISTEXPVAT` | float |  | Dağıtılan masraf KDV'si * |
| `SHIPPEDAMNTSUGG` | float |  | Sevk edilen miktar (öneri) * |
| `RESERVEAMOUNT` | float |  | Rezerve miktarı |
| `DEDUCTCODE` | varchar |  | Tevkifat kodu |
| `BOMTYPE` | smallint |  | Reçete türü |
| `DEVIR` | smallint |  | Devir |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `VATEXCEPTCODE` | varchar |  | KDV istisna kodu |
| `VATEXCEPTREASON` | varchar |  | KDV istisna nedeni |
| `ATAXEXCEPTCODE` | varchar |  | Ek vergi istisna kodu |
| `ATAXEXCEPTREASON` | varchar |  | Ek vergi istisna nedeni |
| `CPACODE` | varchar |  | CPA kodu |
| `GTIPCODE` | varchar |  | GTIP Kodu |
| `PUBLICCOUNTRYREF` | int |  | Ülke referansı * |
| `DISTDISCVAT` | float |  | Dağıtılan indirim KDV'si * |
| `ITMDISC` | smallint |  | Malzeme indirimi * |
| `ADDTAXREF` | int |  | Ek Vergi Referansı |
| `ADDTAXEFFECTKDV` | smallint |  | Ek vergi KDV matrahını etkiler |
| `ADDTAXINLINENET` | smallint |  | Ek vergi satır netine dahil |
| `DRAFTSTOCKNAME` | varchar |  | Taslak malzeme adı |
| `DRAFTSTOCKNAME2` | varchar |  | Taslak malzeme adı 2 |
| `DRAFTSTOCKNAME3` | varchar |  | Taslak malzeme adı 3 |
| `PARENTSTOCKREF` | int |  | Üst malzeme referansı * |
| `PURCHOFFCAPTION` | varchar |  | Satınalma teklif başlığı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `ORDFICHEREF` | [`LG_XXX_XX_ORFICHE`](#lg_xxx_xx_orfiche) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `VATCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `PRCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `PRVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `PRVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `PAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `OFFTRANSREF` | [`LG_OFFTRNS`](27-crm.md#lg_offtrns) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `PRCLISTREF` | [`LG_XXX_PRCLIST`](06-satis-ve-fiyat.md#lg_xxx_prclist) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `REFLVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `REFLVATOTHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) | * |
| `ROUTINGREF` | [`LG_XXX_ROUTING`](16-uretim-tanimlari.md#lg_xxx_routing) | * |
| `OPERATIONREF` | [`LG_XXX_OPERTION`](16-uretim-tanimlari.md#lg_xxx_opertion) | * |
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | * |
| `ADDTAXACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `ADDTAXCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `CAMPPAYDEFREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
| `ADDTAXREF` | [`LG_XXX_ADDTAX`](25-vergi-ve-beyanname.md#lg_xxx_addtax) | * |

**İndeksler:** `ORDFICHEREF` + `PURCHOFFNR` + `LINENO_`; `ORDFICHEREF` + `PURCHOFFNR` + `PREVLINEREF` + `PREVLINENO`; `FCTYP` + `ORDFICHEREF` + `PURCHOFFNR` + `DEMTRANSREF`; `FCTYP` + `ORDFICHEREF` + `PURCHOFFNR` + `OFFTRANSREF`


## LG_XXX_OFFFCEXCH

Teklif toplamlarının ek döviz karşılıkları *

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


## LG_XXX_OFFLINEEXCH

Teklif satırı tutarlarının ek döviz karşılıkları *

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
