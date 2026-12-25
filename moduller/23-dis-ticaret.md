# Dış Ticaret Modülü

[← Ana sayfa](../README.md) · 26 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | İthalat/ihracat operasyon fişleri | 39 |
| [`LG_XXX_XX_INVEXIMLINES`](#lg_xxx_xx_inveximlines) | İthalat/ihracat fatura satırı bilgileri | 31 |
| [`LG_XXX_XX_EXIMWHFC`](#lg_xxx_xx_eximwhfc) | İthalat/ihracat ambar fişleri | 50 |
| [`LG_XXX_XX_EXIMWHTRANS`](#lg_xxx_xx_eximwhtrans) | İthalat/ihracat ambar hareketleri | 64 |
| [`LG_XXX_XX_EXIMDISTFC`](#lg_xxx_xx_eximdistfc) | İthalat dağıtım fişleri | 43 |
| [`LG_XXX_XX_EXIMDISTLN`](#lg_xxx_xx_eximdistln) | İthalat dağıtım satırları | 20 |
| [`LG_XXX_XX_EXIMDISTPEG`](#lg_xxx_xx_eximdistpeg) | İthalatta dağıtılan masrafların hareket bağlantıları | 28 |
| [`LG_XXX_XX_EXIMHISTORY`](#lg_xxx_xx_eximhistory) | İthalat/ihracat işlem geçmişi | 9 |
| [`LG_XXX_XX_IMPSRVREL`](#lg_xxx_xx_impsrvrel) | İthalat faturası ve hizmet bağlantıları | 4 |
| [`LG_XXX_EXIMBUSTYP`](#lg_xxx_eximbustyp) | Dış ticaret iş türleri | 3 |
| [`LG_XXX_EXPCREDITCRD`](#lg_xxx_expcreditcrd) | İhracat kredisi kartları | 32 |
| [`LG_XXX_EXPCREDITLN`](#lg_xxx_expcreditln) | İhracat kredisi satırları | 14 |
| [`LG_XXX_XX_DIIB`](#lg_xxx_xx_diib) | Dahilde işleme izin belgeleri (DİİB) | 28 |
| [`LG_XXX_XX_DIIBLINE`](#lg_xxx_xx_diibline) | DİİB satırları | 17 |
| [`LG_XXX_XX_DIIBBOMLINE`](#lg_xxx_xx_diibbomline) | DİİB reçete satırları | 10 |
| [`LG_XXX_XX_TMPACASGN`](#lg_xxx_xx_tmpacasgn) | DİİB satırı ve dış ticaret satırı kapama eşleşmeleri * | 10 |
| [`LG_XXX_GERMANYDEF`](#lg_xxx_germanydef) | Almanya'ya özel tanımlar | 12 |
| [`L_CUSTOM`](#l_custom) | Gümrükler | 8 |
| [`L_FREEZONE`](#l_freezone) | Serbest bölgeler | 8 |
| [`L_FRGTYPES`](#l_frgtypes) | Taşıma türleri * | 4 |
| [`L_REGIMETYP`](#l_regimetyp) | Gümrük rejimi türleri | 6 |
| [`L_GTIP_CODE`](#l_gtip_code) | GTİP kodları | 10 |
| [`L_GTIP_DEF`](#l_gtip_def) | GTİP kodu açıklamaları | 4 |
| [`L_CPA_CODE`](#l_cpa_code) | CPA (ürün sınıflandırma) kodları * | 5 |
| [`L_CPA_DEF`](#l_cpa_def) | CPA kodu açıklamaları * | 7 |
| [`L_CONSCODES`](#l_conscodes) | Konsolosluk kodları * | 7 |

## LG_XXX_XX_INVEXIMINFO

İthalat/ihracat operasyon fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `EXIMGRPTYPE` | smallint |  | 1: İthalat 2: İhracat |
| `EXIMFCTYPE` | smallint |  | 1: İthalat İşlem Fişi 2: İhracat İşlem Fişi 3: Serbest Bölgeye İhracat Fişi |
| `EXIMFILECODE` | varchar | 25 | Dosya Kodu |
| `EXIMFILENAME` | varchar | 51 | Dosya Adı |
| `INVOICEREF` | int |  | Fatura Referansı |
| `NOTIFYCLREF` | int |  | Cari Hesap |
| `CONSULTCLREF` | int |  | Cari Hesap |
| `FREIGHTCLREF` | int |  | Cari Hesap |
| `COUNTRYTYPE` | smallint |  | Varış/çıkış ülke tipi (1: AB üyesi, 2: AKÇT üyesi, 3: EFTA üyesi, 4: Pan-Avrupa menşe kümülasyonu, 5: Diğer) |
| `COUNTRYREF` | int |  | Ülke referansı |
| `FREEZONEREF` | int |  | Serbest bölge referansı |
| `PAYTYPEREF` | int |  | Ödeme türü referansı |
| `BRBANKREF` | int |  | Aracı banka referansı * |
| `CUSTOMREF` | int |  | Gümrük referansı |
| `CUSTDOCNO` | varchar | 25 | GÇB / GGB No |
| `CUSTDOCDATE` | datetime |  | GGB/GÇB Tarihi |
| `VEHICLENO` | varchar | 25 | Araç numarası |
| `RESULTDATE` | datetime |  | İntaç Tarihi |
| `SHPTYPREF` | int |  | Teslimat şekli referansı |
| `SHPAGNREF` | int |  | Taşıyıcı firma referansı |
| `CURRCREREF` | int |  | İhracat Kredisi referansı |
| `CURRCREPAR` | float |  | Döviz paritesi |
| `TOTFREIGHT` | float |  | Navlun |
| `TOTINSURANCE` | float |  | Sigorta |
| `EXPRACCREF` | int |  | Genel Muhasebe Hesapları |
| `EXPRCNTRREF` | int |  | Masraf Merkezi Referansı |
| `REGTYPREF` | int |  | Rejim türü referansı * |
| `BANKREFNR` | varchar | 25 | Banka Referans Numarası |
| `PCKCODESREF` | int |  | Kap cinsi referansı |
| `CAPEUNIT` | float |  | Kap adedi * |
| `FILELINENR` | smallint |  | Dosya satır numarası * |
| `EXPRAACCREF` | int |  | Masraf yansıtma hesabı referansı * |
| `EXPRACNTRREF` | int |  | Masraf yansıtma masraf merkezi referansı * |
| `RESULTDATE0` | datetime |  | Sonuç tarihi * |
| `CLOSEDDATE` | datetime |  | Kapanış tarihi |
| `FILEREFNR` | varchar |  | Dosya referans numarası * |
| `TRNSEXPDSTTYPE` | smallint |  | Nakliye masrafı dağıtım türü * |
| `GCBETGB` | smallint |  | GÇB/ETGB belge türü * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `EXPRCNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXPRACNTRREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `EXIMFILECODE`; `EXIMFILENAME`; `INVOICEREF`; `EXIMFILECODE` + `EXIMFCTYPE` + `FILELINENR`


## LG_XXX_XX_INVEXIMLINES

İthalat/ihracat fatura satırı bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `INVOICEREF` | int |  | Fatura Referansı |
| `STTRANSREF` | int |  | Malzeme Hareketleri referansı |
| `DIIBLINEREF` | int |  | DIIB Satırı referansı |
| `EXIMCREDITREF` | int |  | İhracat Kredisi referansı |
| `PRODCLREF` | int |  | Cari Hesap referansı |
| `CUSTOMREF` | int |  | Gümrük referansı |
| `CUSTDOCNO` | varchar | 25 | GGB Formu Numarası |
| `CUSTDOCDATE` | datetime |  | GGB Formu Tarihi |
| `EXIMCREPAR` | float |  | Eximbank Paritesi |
| `DIIBPAR` | float |  | DİİB Paritesi |
| `COUNTRYTYPE` | smallint |  | Varış/çıkış ülke tipi (1: AB üyesi, 2: AKÇT üyesi, 3: EFTA üyesi, 4: Pan-Avrupa menşe kümülasyonu, 5: Diğer) |
| `COUNTRYREF` | int |  | Ülke referansı |
| `PRESTATDOCNO` | varchar | 25 | Ön Statü Belge No |
| `FZONEOUTDOCNO` | varchar | 25 | Serbest Bölge Belge Kodu |
| `ORIGINCNTRREF` | int |  | Menşe ülke referansı |
| `CIFTOTAL` | float |  | CIF Tutar |
| `TMPALINEREF` | int |  | DIIB Satırı referansı |
| `TMPAPAR` | float |  | Geçici kabul paritesi |
| `TMPAREF` | int |  | Geçici kabul referansı * |
| `LINEFREIGHT` | float |  | Satır navlunu |
| `LINEINSURANCE` | float |  | Satır sigortası |
| `TAXRATE1` … `TAXRATE5` | float |  | Vergi oranı (5 alan) |
| `TRACKNR` | varchar |  | Paket/Koli No |
| `PCKCODESREF` | int |  | Kap cinsi referansı |
| `CAPEUNIT` | float |  | Kap adedi * |
| `GTIPCODE` | varchar |  | GTIP Kodu |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `TMPALINEREF` | [`LG_XXX_XX_DIIBLINE`](#lg_xxx_xx_diibline) |  |
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |

**İndeksler:** `INVOICEREF` + `STTRANSREF`; `STTRANSREF`


## LG_XXX_XX_EXIMWHFC

İthalat/ihracat ambar fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TRCODE` | smallint |  | 1: Malzeme Dolaşım Fişi 2: Millileştirme Fişi |
| `FICHENO` | varchar | 17 | Fiş numarası |
| `DATE_` | datetime |  | Fiş tarihi |
| `FTIME` | int |  | Saat |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `EXIMFILEREF` | int |  | INVEXIMINFO referansı |
| `EXIMPROCNR` | smallint |  | İşlem Sırası |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |
| `FACTORY` | smallint |  | Fabrika |
| `SOURCEINDEX` | smallint |  | Ambar |
| `GENEXCTYPE` | smallint |  | Döviz Türü Genel Toplamları |
| `LINEEXCTYPE` | smallint |  | Satır Toplamları Döviz Türü |
| `NETTOTAL` | float |  | Tutar |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `REPORTRATE` | float |  | RD Kuru |
| `ACCOUNTED` | smallint |  | 0: Muhasebeleştiriliyor 1: Muhasebeleşmiş |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişleri Referansı |
| `ACCOUNTEDCNT` | smallint |  | Muhasebeleştirme sayısı |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `EXPTOTAL` | float |  | Toplam masraf |
| `EXIMTOTAL` | float |  | Dış ticaret toplamı * |
| `APPROVE` | smallint |  | Kilit/onay bilgisi |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PROJECTREF` | int |  | Proje Referansı |
| `EISRVDSTTYP` | smallint |  | Hizmet dağıtım türü |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |
| `STATUS` | smallint |  | Durum |
| `FICIMPRATE` | float |  | Fiili ithalat kuru * |
| `FICIMPCURR` | smallint |  | Fiili ithalat dövizi * |
| `SHPAGNCOD` | varchar |  | Taşıyıcı Kodu |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXIMFILEREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

**İndeksler:** `TRCODE` + `FICHENO`; `TRCODE` + `DATE_` + `FTIME` + `FICHENO`; `EXIMFILEREF` + `EXIMPROCNR`


## LG_XXX_XX_EXIMWHTRANS

İthalat/ihracat ambar hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `EXIMWHFCREF` | int |  | İthalat / İhracat Ambar Fişi Referansı |
| `TRCODE` | smallint |  | Kullanımda Değil |
| `ITEMREF` | int |  | Malzeme Kartları Referansı |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `FACTORY` | smallint |  | Fabrika |
| `SOURCEINDEX` | smallint |  | Ambar |
| `DESTINDEX` | smallint |  | Hedef Ambar Numarası |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `AMOUNT` | float |  | Hareket Miktarı |
| `PRICE` | float |  | Birim fiyat |
| `TOTAL` | float |  | Toplam tutar |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İD Kuru |
| `REPORTRATE` | float |  | RD oranı |
| `SPECODE` | varchar | 11 | Hareket özel kodu |
| `LINEEXP` | varchar | 51 | Satır Açıklaması |
| `LINENO_` | smallint |  | Satır Numarası |
| `AVAMOUNT` | float |  | Kullanılabilir Miktar |
| `UINFO1` | float |  | Çevrim Katsayısı 1 |
| `UINFO2` | float |  | Çevrim Katsayısı 2 |
| `UINFO3` | float |  | Boyut Katsayısı3 |
| `UINFO4` | float |  | Boyut Katsayısı4 |
| `UINFO5` | float |  | Boyut Katsayısı5 |
| `UINFO6` | float |  | Boyut Katsayısı6 |
| `UINFO7` | float |  | Boyut Katsayısı7 |
| `UINFO8` | float |  | Boyut Katsayısı8 |
| `GROSSUINFO1` | float |  | Brüt Çevrim Katsayısı 1 |
| `GROSSUINFO2` | float |  | Brüt Çevrim Katsayısı 2 |
| `LINETYPE` | smallint |  | Satır türü (0: Malzeme; 1: Promosyon; 2: İndirim; 3: Masraf; 4: Hizmet; 5: Depozito; 6: Karma koli; 7: Karma koli satırı; 8: Sabit kıymet; 9: Ek malzeme; 10: Malzeme sınıfı; 11: Fason) |
| `PREVLINEREF` | int |  | İthalat / İhracat Ambar Hareketi Referansı |
| `PREVLINENO` | smallint |  | Üst Malzeme Sınıfı Satır Numarası |
| `DETLINE` | smallint |  | Malzeme Sınıfı Satır Ayrıntısı (1: Evet, 0: Hayır) |
| `PRCURR` | smallint |  | Fiyatlandırma dövizi türü |
| `PRRATE` | float |  | Fiyatlandırma dövizi kuru |
| `PRPRICE` | float |  | Fiyat (Fiyatlandırma dövizi) |
| `SRCACCREF` | int |  | Kaynak muhasebe hesabı referansı |
| `SRCCENTERREF` | int |  | Masraf Merkezi Referansı |
| `DSTACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `DSTCENTERREF` | int |  | Masraf Merkezi Referansı |
| `IMPPRICE` | float |  | İthalat fiyatı * |
| `UNITEXPENSE` | float |  | Birim masraf |
| `IMPCURR` | smallint |  | İthalat dövizi * |
| `IMPRATE` | float |  | İthalat kuru * |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `VARIANTREF` | int |  | Varyant referansı |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `ADJPRICEUFRS` | float |  | UFRS farkı |
| `ADJREPPRICEUFRS` | float |  | UFRS farkı (RD) |
| `SPECODE2` | varchar |  | Özel kod 2 |
| `PROJECTREF` | int |  | Proje Referansı |
| `EXIMFILEREF` | int |  | Dış ticaret operasyon fişi referansı |
| `EXIMPROCNR` | smallint |  | Dış ticaret işlem numarası |
| `ORIGINCNTRREF` | int |  | Menşe ülke referansı |
| `STATUS` | smallint |  | Durum |
| `SRCEXPACCREF` | int |  | Kaynak gider hesabı referansı * |
| `SRCEXPCENREF` | int |  | Kaynak masraf merkezi referansı * |
| `DSTEXPACCREF` | int |  | Hedef gider hesabı referansı * |
| `DSTEXPCENREF` | int |  | Hedef masraf merkezi referansı * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXIMWHFCREF` | [`LG_XXX_XX_EXIMWHFC`](#lg_xxx_xx_eximwhfc) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `SRCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `SRCCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `DSTCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `SRCEXPCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `DSTEXPCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `LOGICALREF` + `LINENO_`


## LG_XXX_XX_EXIMDISTFC

İthalat dağıtım fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar | 17 | Dağıtım Fişi Numarası |
| `DATE_` | datetime |  | Dağıtım Fişi Tarihi |
| `FTIME` | int |  | Dağıtım Fişi Saati |
| `DOCODE` | varchar | 9 | Dağıtım Fişi Belge Numarası |
| `SPECODE` | varchar | 11 | Dağıtım Fişi Özel Kodu |
| `CYPHCODE` | varchar | 11 | Dağıtım Fişi Yetki Kodu |
| `SOURCEINDEX` | smallint |  | Dağıtım Fişi Ambarı |
| `FACTORYNR` | smallint |  | Dağıtım Fişi Fabrika Numarası |
| `BRANCH` | smallint |  | Dağıtım Fişi İşyeri |
| `DEPARTMENT` | smallint |  | Dağıtım Fişi Bölümü |
| `EXIMINFOREF` | int |  | INVEXIMINFO referansı |
| `PROCESSNR` | smallint |  | İşlem Sırası |
| `ACCOUNTED` | smallint |  | 1: Muhasebeleştiriliyor 0: Muhasebeleştirilmemiş |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişleri Referansı |
| `ACCOUNTEDCNT` | smallint |  | Muhasebeleştirme sayısı |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `EISRVDSTTYP` | smallint |  | Hizmet dağıtım türü |
| `APPROVE` | smallint |  | Kilit/onay bilgisi |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |
| `GENEXP1` | varchar |  | Genel açıklama 1 |
| `GENEXP2` | varchar |  | Genel açıklama 2 |
| `GENEXP3` | varchar |  | Genel açıklama 3 |
| `GENEXP4` | varchar |  | Genel açıklama 4 |
| `GENEXP5` | varchar |  | Genel açıklama 5 |
| `GENEXP6` | varchar |  | Genel açıklama 6 |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |

**İndeksler:** `FICHENO`; `DATE_` + `FTIME` + `FICHENO`; `EXIMINFOREF` + `PROCESSNR`


## LG_XXX_XX_EXIMDISTLN

İthalat dağıtım satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SRVREF` | int |  | Hizmet Kartları referansı |
| `DATE_` | datetime |  | Fiş tarihi |
| `FTIME` | int |  | Fiş saati |
| `SOURCEINDEX` | smallint |  | Ambar |
| `EXIMINFOREF` | int |  | INVEXIMINFO referansı |
| `EXIMDISTFCREF` | int |  | EXIMDISTFC referansı |
| `PROCESSNR` | smallint |  | İşlem Sırası |
| `SRVTRANSREF` | int |  | Malzeme Hareketleri referansı |
| `LINENR` | smallint |  | Satır Numarası |
| `SRVDISTTYPE` | smallint |  | Dağıtım türü (1: malzeme değeri; 2: malzeme miktarı; 3: ağırlık; 4: hacim; 5: oran; 6: tutar) |
| `DISTTOTAL` | float |  | Dağılacak Toplam |
| `SRVACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `SRVCENTERREF` | int |  | Masraf Merkezi Referansı |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `FICHETYPE` | smallint |  | Fiş Türü |
| `DISTTOTALUFRS` | float |  | Dağıtılan toplam (UFRS) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |
| `SRVCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `SRVREF`; `SRVREF` + `DATE_` + `FTIME`; `EXIMDISTFCREF` + `LINENR`; `EXIMINFOREF` + `PROCESSNR`


## LG_XXX_XX_EXIMDISTPEG

İthalatta dağıtılan masrafların hareket bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `EXIMINFOREF` | int |  | INVEXIMINFO referansı |
| `EXIMDISTFCREF` | int |  | EXIMDISTFC referansı |
| `EXIMDISTLNREF` | int |  | EXIMDISTLN referansı |
| `PROCESSNR` | smallint |  | İşlem Sırası |
| `SRVTRANSREF` | int |  | Malzeme Hareketleri referansı |
| `STTRANSREF` | int |  | Malzeme Hareketleri referansı |
| `LINENR` | smallint |  | Satır Numarası |
| `ITEMREF` | int |  | Malzeme Kartları Referansı |
| `TOTALAMNT` | float |  | Miktar |
| `UNITPRICE` | float |  | Birim fiyat |
| `UNITRPPRICE` | float |  | Birim fiyat (RD) |
| `ADDEXPENSE` | float |  | Dağıtılan Masraf |
| `ADDRPEXPENSE` | float |  | Dağıtılan Masraf (RD) |
| `ISDISTRIBUTED` | smallint |  | 0: Maliyetler Dağıtılmayacak 1: Maliyetler Dağıtılacak |
| `DISTRATE` | float |  | Dağıtım Oranı |
| `DISTTOTAL` | float |  | Dağıtım Tutarı |
| `STACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `STCENTERREF` | int |  | Masraf Merkezi Referansı |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `IMPPRICE` | float |  | İthalat fiyatı * |
| `VARIANTREF` | int |  | Varyant referansı |
| `ADDEXPENSEUFRS` | float |  | Dağıtılan masraf (UFRS) |
| `ADDRPEXPENSEUFRS` | float |  | Dağıtılan masraf (UFRS, RD) |
| `DISTTOTALUFRS` | float |  | Dağıtılan toplam (UFRS) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |
| `STCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `EXIMDISTFCREF` + `EXIMDISTLNREF`; `EXIMDISTLNREF` + `LINENR`; `EXIMINFOREF`; `STTRANSREF`


## LG_XXX_XX_EXIMHISTORY

İthalat/ihracat işlem geçmişi

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `EXIMINFOREF` | int |  | INVEXIMINFO referansı |
| `SOURCETYPE` | smallint |  | 1: İthalat İşlem Fişi 2: Dolaşım Fişi 3: Millileştirme Fişi 4: Mal Alım Faturası 5: Dağıtım Fişi |
| `SOURCEREF` | int |  | Kaynak türü referansı |
| `PROCESSNR` | smallint |  | İşlem Sırası |
| `WFSTATUS` | int |  | Kullanımda Değil |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](#lg_xxx_xx_inveximinfo) | * |

**İndeksler:** `EXIMINFOREF` + `PROCESSNR`


## LG_XXX_XX_IMPSRVREL

İthalat faturası ve hizmet bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SRVCRDREF` | int |  | Hizmet Kartları referansı |
| `INVOICEREF` | int |  | Fatura Referansı |
| `DISTTYPE` | smallint |  | Dağıtım türü (1: malzeme değeri; 2: malzeme miktarı; 3: ağırlık; 4: hacim; 5: oran; 6: tutar) |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |


## LG_XXX_EXIMBUSTYP

Dış ticaret iş türleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | İthalat/İhracat İş Kodu |
| `DEFINITION_` | varchar | 51 | İthalat/İhracat İş Açıklaması |

**İndeksler:** `CODE`


## LG_XXX_EXPCREDITCRD

İhracat kredisi kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `NAME_` | varchar | 51 | Adı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `CREDITTYPE` | smallint |  | Kredi Tipi (1: Döviz Kredisi; 2: Eximbank Kredisi) |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `TRCURR` | smallint |  | İD Türü |
| `TRTOTAL` | float |  | Alacak (İD) |
| `TRRATE` | float |  | İD Kuru |
| `REPORTRATE` | float |  | Kur (Raporlama Dövizi) |
| `STATUS` | smallint |  | Durumu (1: Kapandı; 2: Yürürlükte) |
| `INTRATE` | float |  | Faiz Oranı |
| `INTTOTAL` | float |  | Faiz Tutarı |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `BANKACCREF` | int |  | Banka Hesapları Referansı |
| `BANKREF` | int |  | Banka referansı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](10-banka.md#lg_xxx_bncard) | * |

**İndeksler:** `CREDITTYPE` + `CODE`; `CREDITTYPE` + `NAME_`


## LG_XXX_EXPCREDITLN

İhracat kredisi satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `EXCREDITREF` | int |  | İhracat Kredisi referansı |
| `GTIPCODE` | varchar | 25 | GTIP Kodu |
| `UNITSETREF` | int |  | Birim Seti Referansı |
| `UOMREF` | int |  | Birim referansı |
| `AMOUNT` | float |  | Tutar |
| `TRCURR` | smallint |  | İD Türü |
| `TRTOTAL` | float |  | Alacak (İD) |
| `TRRATE` | float |  | İD Kuru |
| `REPORTRATE` | float |  | Kur (Raporlama Dövizi) |
| `LINENO_` | smallint |  | Satır Numarası |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `UNITSETREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |

**İndeksler:** `EXCREDITREF` + `LINENO_`


## LG_XXX_XX_DIIB

Dahilde işleme izin belgeleri (DİİB)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar | 17 | Fiş numarası |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `DOCODE` | varchar | 17 | Belge Numarası |
| `STATUS` | smallint |  | Durumu |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `TRCURR` | smallint |  | İD Türü |
| `CANCELLED` | smallint |  | Kullanımda Değil |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `FICHETYPE` | smallint |  | Fiş Türü (0=DIIB; 1= Geçici Kabul) |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `FICHENO`; `FICHENO` + `BEGDATE` + `ENDDATE`


## LG_XXX_XX_DIIBLINE

DİİB satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DIIBFICHEREF` | int |  | Dahilde İşleme İzin Belgesi referansı |
| `LINETYPE` | smallint |  | Satır türü (1: İthaline izin verilen malzeme; 2: İhracı taahüt edilen malzeme) |
| `LINENO_` | smallint |  | Satır Numarası |
| `GTIPCODE` | varchar | 25 | GTIP Kodu |
| `UOMREF` | int |  | Birim referansı |
| `USREF` | int |  | Birim Seti Referansı |
| `AMOUNT` | float |  | Tutar |
| `TRNET` | float |  | İşlem dövizi tutarı (1: CIF İhtar; 2: FOB Tutar) |
| `TRCURR` | smallint |  | İD Türü |
| `USAGEAMOUNT` | float |  | Miktar |
| `LINEEXP` | varchar | 31 | Satır Açıklaması |
| `SPECODE` | varchar | 11 | Özel Kod |
| `DIIBLINECODE` | varchar |  | DİİB satır kodu |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |
| `USREF` | [`LG_XXX_UNITSETF`](02-birim-ve-varyant.md#lg_xxx_unitsetf) | * |

**İndeksler:** `DIIBFICHEREF` + `LINETYPE` + `LINENO_`; `LINETYPE` + `GTIPCODE`


## LG_XXX_XX_DIIBBOMLINE

DİİB reçete satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DIIBFICHEREF` | int |  | Dahilde İşleme İzin Belgesi referansı |
| `EXPLINEREF` | int |  | DIIB Satırı referansı |
| `IMPLINEREF` | int |  | DIIB Satırı referansı |
| `LINENO_` | smallint |  | Satır Numarası |
| `AMOUNT` | float |  | Kullanım miktarı |
| `SCRAPPER` | float |  | Fire Faktörü |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `DIIBFICHEREF` + `EXPLINEREF` + `IMPLINEREF`; `DIIBFICHEREF` + `EXPLINEREF` + `LINENO_`


## LG_XXX_XX_TMPACASGN

DİİB satırı ve dış ticaret satırı kapama eşleşmeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DIIBLINEREF` | int |  | DIIB Satırı referansı |
| `INVEXIMLINEREF` | int |  | Dış ticaret fatura satırı referansı * |
| `CLSDAMOUNT` | float |  | Kapatılan miktar * |
| `CLSDUOMREF` | int |  | Kapatılan birim referansı * |
| `CLSDUSREF` | int |  | Kapatılan birim seti referansı * |
| `CLSDTOTAL` | float |  | Kapatılan tutar * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`


## LG_XXX_GERMANYDEF

Almanya'ya özel tanımlar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DEFTYPE` | smallint |  | Ticaret cinsi (1: Ticaret cinsi; 2: Verkehrszweign; 3: Verfahren (Export-Import)) |
| `DEFCODE` | varchar | 17 | Kod |
| `DEFEXP1` | varchar | 51 | Açıklama 1 |
| `DEFEXP2` | varchar | 51 | Açıklama 2 |
| `DEFEXP3` | varchar | 51 | Açıklama 3 |
| `DEFEXP4` | varchar | 51 | Açıklama 4 |
| `DEFEXP5` | varchar |  | Tanım açıklaması 5 |
| `DEFEXP6` | varchar |  | Tanım açıklaması 6 |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `DEFTYPE` + `DEFCODE`


## L_CUSTOM

Gümrükler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CNTRNR` | int |  | Ülke numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `EDICODE` | varchar |  | EDI kodu |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CNTRNR` + `CODE`; `NAME`


## L_FREEZONE

Serbest bölgeler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CNTRNR` | int |  | Ülke numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `EDICODE` | varchar |  | EDI kodu |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CNTRNR` + `CODE`; `NAME`


## L_FRGTYPES

Taşıma türleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `NAME2` | varchar |  | Açıklama 2 |

**İndeksler:** `CODE`


## L_REGIMETYP

Gümrük rejimi türleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `DEF` | varchar |  | Açıklama |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`


## L_GTIP_CODE

GTİP kodları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `LEVEL_` | smallint |  | Seviye |
| `CODEEMPTY` | smallint |  | Kod boş * |
| `SELECTABLE` | smallint |  | Seçilebilir |
| `TAXRATE1` … `TAXRATE5` | float |  | Vergi oranı (5 alan) |

**İndeksler:** `CODE`; `LEVEL_`


## L_GTIP_DEF

GTİP kodu açıklamaları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `GTIPREF` | int |  | GTİP kodu referansı * |
| `INDEX_` | int |  | Sıra * |
| `DESCRIPTION` | varchar |  | Açıklama |

**İndeksler:** `GTIPREF`; `GTIPREF` + `INDEX_`


## L_CPA_CODE

CPA (ürün sınıflandırma) kodları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `LEVEL_` | smallint |  | Seviye |
| `CODEEMPTY` | smallint |  | Kod boş * |
| `SELECTABLE` | smallint |  | Seçilebilir |

**İndeksler:** `CODE`; `LEVEL_`


## L_CPA_DEF

CPA kodu açıklamaları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CPAREF` | int |  | CPA kodu referansı * |
| `INDEX_` | int |  | Sıra * |
| `DESCRIPTION` | varchar |  | Açıklama |
| `SCOPE` | varchar |  | Kapsam * |
| `OUTOFSCOPE` | varchar |  | Kapsam dışı * |
| `ALSOSCOPE` | varchar |  | Ayrıca kapsadıkları * |

**İndeksler:** `CPAREF`; `CPAREF` + `INDEX_`


## L_CONSCODES

Konsolosluk kodları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDTYPE` | smallint |  | Kart Türü |
| `CODE` | varchar |  | Kod |
| `DEFINITION_` | varchar |  | Açıklama |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CARDTYPE` + `CODE`; `CARDTYPE` + `DEFINITION_`
