# Maliyet ve Genel Gider Modülü

[← Ana sayfa](../README.md) · 28 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_PRDCOST`](#lg_xxx_xx_prdcost) | Maliyet dönemi kapama kayıtları | 21 |
| [`LG_XXX_XX_STLINECOST`](#lg_xxx_xx_stlinecost) | Malzeme hareketlerinin maliyet bileşenleri | 32 |
| [`LG_XXX_STDCOST`](#lg_xxx_stdcost) | Kaynakların standart maliyetleri | 22 |
| [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) | Standart maliyet dönemleri | 9 |
| [`LG_XXX_STDUNITCOST`](#lg_xxx_stdunitcost) | Standart birim maliyetler | 15 |
| [`LG_XXX_STDBOMCOST`](#lg_xxx_stdbomcost) | Standart reçete maliyetleri | 78 |
| [`LG_XXX_DISPLINECOST`](#lg_xxx_displinecost) | İş emri maliyetleri | 37 |
| [`LG_XXX_XX_COSTDISTFC`](#lg_xxx_xx_costdistfc) | Maliyet dağıtım fişleri | 32 |
| [`LG_XXX_XX_COSTDISTLN`](#lg_xxx_xx_costdistln) | Maliyet dağıtım satırları | 19 |
| [`LG_XXX_XX_COSTDISTPEG`](#lg_xxx_xx_costdistpeg) | Dağıtılan maliyetlerin hareket bağlantıları | 35 |
| [`LG_XXX_UCOSTCONTROL`](#lg_xxx_ucostcontrol) | Maliyet kontrol tanımları * | 9 |
| [`LG_XXX_OVERHEADS`](#lg_xxx_overheads) | Genel gider kartları | 33 |
| [`LG_XXX_OVRHDACCREF`](#lg_xxx_ovrhdaccref) | Genel gider ve muhasebe hesabı bağlantıları | 4 |
| [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) | Genel gider yerleri | 30 |
| [`LG_XXX_OVRHDCENTERLN`](#lg_xxx_ovrhdcenterln) | Genel gider yeri satırları | 15 |
| [`LG_XXX_OVHDTRANS`](#lg_xxx_ovhdtrans) | Standart genel gider hareketleri | 16 |
| [`LG_XXX_OVHCDISTRATE`](#lg_xxx_ovhcdistrate) | Hizmet kartı dağıtım oranları | 5 |
| [`LG_XXX_ACTOVRHDDIST`](#lg_xxx_actovrhddist) | Gerçekleşen genel gider yüklemeleri | 16 |
| [`LG_XXX_ACTIVITYAMNT`](#lg_xxx_activityamnt) | Aktivite miktarları | 6 |
| [`LG_XXX_WSOVHCASGN`](#lg_xxx_wsovhcasgn) | İş istasyonu ve genel gider yeri bağlantıları | 4 |
| [`LG_XXX_REFLECT`](#lg_xxx_reflect) | Yansıtma tanımları | 24 |
| [`LG_XXX_REFLECTTRANS`](#lg_xxx_reflecttrans) | Yansıtma hareketleri | 30 |
| [`LG_XXX_XX_REFLECTASGN`](#lg_xxx_xx_reflectasgn) | Yansıtma ve muhasebe fişi bağlantıları | 8 |
| [`LG_XXX_AVGCURRS`](#lg_xxx_avgcurrs) | Dönemlik ortalama kurlar | 4 |
| [`LG_XXX_FAANNCOST`](#lg_xxx_faanncost) | Sabit kıymetlerin yıllık maliyetleri | 6 |
| [`LG_XXX_XX_STLNINFCOEF`](#lg_xxx_xx_stlninfcoef) | Malzeme hareketlerinin enflasyon düzeltme katsayıları | 19 |
| [`LG_XXX_ROFMMAIN`](#lg_xxx_rofmmain) | Reel olmayan finansman maliyeti (ROFM) başlıkları * | 14 |
| [`LG_XXX_ROFMSUB`](#lg_xxx_rofmsub) | Reel olmayan finansman maliyeti (ROFM) satırları * | 8 |

## LG_XXX_XX_PRDCOST

Maliyet dönemi kapama kayıtları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRDENDDATE` | datetime |  | Periyot kapanış tarihi |
| `PRDENDTIME` | int |  | Periyot kapanış tarihi |
| `PRDCOSTTYPE` | smallint |  | Maliyet Türü |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `LINENR` | smallint |  | Satır Numarası |
| `INVENCOSTTYPE` | smallint |  | Kaynak Tipi |
| `INVENCOSTGRPNR` | smallint |  | Ambar maliyet grubu |
| `INVENCOSTWSREF` | int |  | İş İstasyonu referansı |
| `STTRANSREF` | int |  | Malzeme Hareketi referansı |
| `TOTAMNT` | float |  | Toplam miktar |
| `TOTVAL` | float |  | Toplam değer |
| `TOTCURR` | float |  | RD değeri |
| `TOTDIFFVAL` | float |  | Fiyat farkı miktarı |
| `TOTDIFFCURR` | float |  | RD fiyat farkı tutarı |
| `MAINUNITREF` | int |  | Ana Birim referansı |
| `TOTATAXVAL` | float |  | Ek Vergi Toplamı |
| `TOTATAXCURR` | float |  | Ek Vergi Toplamı (Raporlama Dövizi) |
| `TOTINF` | float |  | Toplam enflasyon değeri |
| `TOTDIFFINF` | float |  | Toplam fiyat farkı endeks değeri |
| `VARIANTREF` | int |  | Varyant referansı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `INVENCOSTWSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) |  |
| `MAINUNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |


## LG_XXX_XX_STLINECOST

Malzeme hareketlerinin maliyet bileşenleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `STTRANSREF` | int |  | Malzeme Hareketi referansı |
| `ROLLUPMATERIALCOST` | float |  | Kümülatif malzeme maliyeti * |
| `ROLLUPWSCOST` | float |  | Kümülatif iş istasyonu maliyeti * |
| `ROLLUPLABORCOST` | float |  | Kümülatif işçilik maliyeti * |
| `ROLLUPOVERHCOST` | float |  | Kümülatif genel gider maliyeti * |
| `ROLLUPTOTALCOST` | float |  | Kümülatif toplam maliyet * |
| `ROLLUPMATERIALRPCOST` | float |  | Kümülatif malzeme maliyeti (RD) * |
| `ROLLUPWSRPCOST` | float |  | Kümülatif iş istasyonu maliyeti (RD) * |
| `ROLLUPLABORRPCOST` | float |  | Kümülatif işçilik maliyeti (RD) * |
| `ROLLUPOVERHRPCOST` | float |  | Kümülatif genel gider maliyeti (RD) * |
| `ROLLUPTOTALRPCOST` | float |  | Kümülatif toplam maliyet (RD) * |
| `ROLLUPOVERHCOSTG1` … `ROLLUPOVERHCOSTG10` | float |  | Kümülatif genel gider maliyeti, grup * (10 alan) |
| `ROLLUPOVERHRPCOSTG1` … `ROLLUPOVERHRPCOSTG10` | float |  | Kümülatif genel gider maliyeti, grup (RD) * (10 alan) |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) | * |

**İndeksler:** `STTRANSREF`


## LG_XXX_STDCOST

Kaynakların standart maliyetleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `RESTYPE` | smallint |  | Kaynak Tipi (1: Çalışan; 8: İş istasyonu) |
| `RESREF` | int |  | Kaynak referansı (çalışan veya iş istasyonu) |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `UNITREF` | int |  | Birim referansı |
| `HOURLYSTDCOST` | float |  | Saatlik Standart Maliyet |
| `HOURLYSTDRPCOST` | float |  | Saatlik Standart Maliyet (RD) |
| `APPROVED` | smallint |  | Onay Bilgisi |
| `ACTIVE` | smallint |  | Kullanım durumu |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `UNITREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) |  |
| `RESREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | `RESTYPE = 8` |
| `RESREF` | [`LG_XXX_EMPLOYEE`](16-uretim-tanimlari.md#lg_xxx_employee) | `RESTYPE = 1` |

**İndeksler:** `RESTYPE` + `RESREF`


## LG_XXX_STDCOSTPERIOD

Standart maliyet dönemleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `NAME` | varchar | 51 | Açıklama |
| `BEGDATE` | datetime |  | Başlangıç Tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `APPROVED` | smallint |  | Onay Bilgisi |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`; `NAME`; `BEGDATE`; `ENDDATE`


## LG_XXX_STDUNITCOST

Standart birim maliyetler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDTYPE` | smallint |  | Kart Türü |
| `CARDREF` | int |  | Kart Referansı |
| `PERIODREF` | int |  | Periyot referansı |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `UNITCOST` | float |  | Birim maliyeti |
| `REPUNITCOST` | float |  | RD birim maliyeti |
| `TRUNITCOST` | float |  | İD birim maliyeti |
| `TRCURR` | smallint |  | İD Türü |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `REPORTRATE` | float |  | RD Kuru |
| `LINENO_` | int |  | Satır Numarası |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | `CARDTYPE = 1` |
| `CARDREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) | `CARDTYPE = 2` |
| `CARDREF` | [`LG_XXX_EMPLOYEE`](16-uretim-tanimlari.md#lg_xxx_employee) | `CARDTYPE = 3` |
| `PERIODREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |

**İndeksler:** `CARDTYPE` + `CARDREF` + `PERIODREF` + `FACTORYNR`; `PERIODREF`


## LG_XXX_STDBOMCOST

Standart reçete maliyetleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FACTORYNR` | smallint |  | Fabrika Numarası |
| `PERIODREF` | int |  | Periyot referansı |
| `STOCKREF` | int |  | Malzeme Kartı Referansı |
| `BOMREF` | int |  | Ürün Reçetesi Referansı |
| `BOMREVREF` | int |  | Ürün Reçetesi Revizyonu Referansı |
| `REPORTRATE` | float |  | RD Kuru |
| `CRTYPE` | smallint |  | Kullanımda Değil |
| `TRCURRDATE` | float |  | Kullanımda Değil |
| `STDMTRCOSTLOCAL` | float |  | Standart malzeme maliyeti (yerel para birimi) |
| `STDMTRCOSTTRCURR` | float |  | Standart malzeme maliyeti (İD) |
| `STDMTRCOSTREPCURR` | float |  | Standart malzeme maliyeti (RD) |
| `STDLBRCOSTLOCAL` | float |  | Standart çalışan maliyeti (yerel para birimi) |
| `STDLBRCOSTTRCURR` | float |  | Standart çalışan maliyeti (İD) |
| `STDLBRCOSTREPCURR` | float |  | Standart çalışan maliyeti (RD) |
| `STDWSCOSTLOCAL` | float |  | Standart iş istasyonu maliyeti (yerel para birimi) |
| `STDWSCOSTTRCURR` | float |  | Standart iş istasyonu maliyeti (İD) |
| `STDWSCOSTREPCURR` | float |  | Standart iş istasyonu maliyeti (RD) |
| `STDOVHDCOSTLOCAL` | float |  | Standart genel gider maliyeti (yerel para birimi) |
| `STDOVHDCOSTTRCURR` | float |  | Standart genel gider maliyeti (İD) |
| `STDOVHDCOSTREPCURR` | float |  | Standart genel gider maliyeti (RD) |
| `OVHDCOSTFORMULA` | varchar | 121 | Genel gider maliyet formülü |
| `OVHDCOSTREPFORMULA` | varchar | 121 | Genel gider maliyet formülü (RD) |
| `STDUNITCOSTLOCAL` | float |  | Standart birim maliyeti (yerel para birimi) |
| `STDUNITCOSTTRCURR` | float |  | Standart birim maliyeti (İD) |
| `STDUNITCOSTREPCURR` | float |  | Standart birim maliyeti (RD) |
| `VARIANTREF` | int |  | Varyant referansı |
| `STDOVHDCOSTLOCAL2` … `STDOVHDCOSTLOCAL10` | float |  | Standart genel gider (yerel para) (9 alan) |
| `STDOVHDCOSTTRCURR2` … `STDOVHDCOSTTRCURR10` | float |  | Standart genel gider (işlem dövizi) (9 alan) |
| `STDOVHDCOSTREPCURR2` … `STDOVHDCOSTREPCURR10` | float |  | Standart genel gider (RD) (9 alan) |
| `OVHDCOSTFORMULA2` … `OVHDCOSTFORMULA10` | varchar |  | Genel gider maliyet formülü (9 alan) |
| `OVHDCOSTREPFORMULA2` … `OVHDCOSTREPFORMULA10` | varchar |  | Genel gider maliyet formülü (RD) (9 alan) |
| `BOMTYPE` | smallint |  | Reçete türü |
| `AMOUNT` | float |  | Miktar/tutar |
| `UOMREF` | int |  | Birim referansı |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PERIODREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |
| `STOCKREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) |  |
| `BOMREF` | [`LG_XXX_BOMASTER`](16-uretim-tanimlari.md#lg_xxx_bomaster) |  |
| `BOMREVREF` | [`LG_XXX_BOMREVSN`](16-uretim-tanimlari.md#lg_xxx_bomrevsn) |  |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |
| `UOMREF` | [`LG_XXX_UNITSETL`](02-birim-ve-varyant.md#lg_xxx_unitsetl) | * |

**İndeksler:** `PERIODREF`; `FACTORYNR`; `BOMREF`; `BOMREVREF`; `PERIODREF` + `STOCKREF` + `VARIANTREF`; `STOCKREF` + `VARIANTREF` + `PERIODREF` + `FACTORYNR` + `BOMREF` + `BOMREVREF` + `BOMTYPE`


## LG_XXX_DISPLINECOST

İş emri maliyetleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `DISPLINEREF` | int |  | İş emri referansı |
| `PRDREF` | int |  | Dönem referansı * |
| `COSTTYPE` | smallint |  | Maliyet türü * |
| `MATERIALCOST` | float |  | Malzeme maliyeti |
| `EQUIPTCOST` | float |  | Ekipman maliyeti |
| `WSCOST` | float |  | İş istasyonu maliyeti |
| `LABORCOST` | float |  | İşçilik maliyeti |
| `OVERHCOST` | float |  | Genel gider maliyeti |
| `TOTALCOST` | float |  | Toplam maliyet |
| `MATERIALRPCOST` | float |  | Malzeme maliyeti (RD) |
| `EQUIPTRPCOST` | float |  | Ekipman maliyeti (RD) |
| `WSRPCOST` | float |  | İş istasyonu maliyeti (RD) |
| `LABORRPCOST` | float |  | İşçilik maliyeti (RD) |
| `OVERHRPCOST` | float |  | Genel gider maliyeti (RD) |
| `TOTALRPCOST` | float |  | Toplam maliyet (RD) |
| `OVERHCOSTG1` … `OVERHCOSTG10` | float |  | Genel gider maliyeti, grup (10 alan) |
| `OVERHRPCOSTG1` … `OVERHRPCOSTG10` | float |  | Genel gider maliyeti, grup (RD) (10 alan) |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) | * |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) | * |

**İndeksler:** `DISPLINEREF` + `PRDREF`; `DISPLINEREF` + `PRDREF` + `COSTTYPE`; `DISPLINEREF` + `COSTTYPE`; `PRODORDREF` + `DISPLINEREF` + `PRDREF` + `COSTTYPE`


## LG_XXX_XX_COSTDISTFC

Maliyet dağıtım fişleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHENO` | varchar |  | Fiş Numarası |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `DOCODE` | varchar |  | Belge Numarası |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı |
| `ACCOUNTEDCNT` | smallint |  | Muhasebeleştirme sayısı |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `WFSTATUS` | int |  | İş akışı durumu |
| `APPROVE` | smallint |  | Kilit/onay bilgisi |
| `APPROVEDATE` | datetime |  | Kilit/onay tarihi |
| `TRCODE` | smallint |  | Hareket türü |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PARENTFCTYPE` | smallint |  | Üst fiş türü |
| `PARENTFCREF` | int |  | Üst fiş referansı |
| `PROJECTREF` | int |  | Proje Referansı |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

**İndeksler:** `FICHENO` + `TRCODE`; `DATE_` + `FTIME` + `FICHENO` + `TRCODE`; `ACCOUNTED` + `ACCFICHEREF`


## LG_XXX_XX_COSTDISTLN

Maliyet dağıtım satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `SRVREF` | int |  | Hizmet Kartları referansı |
| `DATE_` | datetime |  | Tarih |
| `FTIME` | int |  | Saat |
| `COSTDISTFCREF` | int |  | Maliyet dağıtım fişi referansı |
| `SRVFICHEREF` | int |  | Hizmet fişi referansı * |
| `SRVTRANSREF` | int |  | Malzeme Hareketleri referansı |
| `LINENR` | smallint |  | Satır numarası |
| `SRVDISTTYPE` | smallint |  | Dağıtım türü (1: malzeme değeri, 2: malzeme miktarı, 3: ağırlık) |
| `DISTTOTAL` | float |  | Dağılacak Toplam |
| `SRVACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `SRVCENTERREF` | int |  | Masraf Merkezi Referansı |
| `WFSTATUS` | int |  | İş akışı durumu |
| `TRCODE` | smallint |  | Hareket türü |
| `DISTTOTALUFRS` | float |  | Dağıtılan toplam (UFRS) |
| `FICHETYPE` | smallint |  | Fiş Türü |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `SRVCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `SRVREF`; `SRVREF` + `DATE_` + `FTIME`; `COSTDISTFCREF` + `LINENR`


## LG_XXX_XX_COSTDISTPEG

Dağıtılan maliyetlerin hareket bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `COSTDISTFCREF` | int |  | Maliyet dağıtım fişi referansı |
| `COSTDISTLNREF` | int |  | Maliyet dağıtım satırı referansı |
| `SRVFICHEREF` | int |  | Hizmet fişi referansı * |
| `SRVTRANSREF` | int |  | Malzeme Hareketleri referansı |
| `INVOICEREF` | int |  | Fatura Referansı |
| `STFICHEREF` | int |  | Malzeme fişi referansı |
| `STTRANSREF` | int |  | Malzeme Hareketi referansı |
| `PARENTSTTRREF` | int |  | Üst malzeme hareketi referansı * |
| `EXIMWHFCREF` | int |  | İthalat / İhracat Ambar Fişi Referansı |
| `EXIMWHLNREF` | int |  | İthalat / İhracat Ambar Hareketi Referansı |
| `LINENR` | smallint |  | Satır numarası |
| `ITEMREF` | int |  | Malzeme Kartı Referansı |
| `TOTALAMNT` | float |  | Miktar |
| `UNITPRICE` | float |  | Birim fiyat |
| `UNITRPPRICE` | float |  | Birim fiyat (RD) |
| `ADDEXPENSE` | float |  | Dağıtılan Masraf |
| `ADDRPEXPENSE` | float |  | Dağıtılan Masraf (RD) |
| `ISDISTRIBUTED` | smallint |  | 0: Maliyetler Dağıtılmayacak 1: Maliyetler Dağıtılacak |
| `DISTRATE` | float |  | Dağıtım Oranı |
| `DISTTOTAL` | float |  | Dağılacak Toplam |
| `STACCREF` | int |  | Genel Muhasebe Hesapları Referansı |
| `STCENTERREF` | int |  | Masraf Merkezi Referansı |
| `WFSTATUS` | int |  | İş akışı durumu |
| `RECVSTTRANSREF` | int |  | Dağıtımı alan malzeme hareketi referansı * |
| `VARIANTREF` | int |  | Varyant referansı |
| `TRCODE` | smallint |  | Hareket türü |
| `ADDEXPENSEUFRS` | float |  | Dağıtılan masraf (UFRS) |
| `ADDRPEXPENSEUFRS` | float |  | Dağıtılan masraf (UFRS, RD) |
| `DISTTOTALUFRS` | float |  | Dağıtılan toplam (UFRS) |
| `PRDCOSTTRREF` | int |  | Üretim maliyeti hareketi referansı * |
| `TRANTYPE` | smallint |  | Tür |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `INVOICEREF` | [`LG_XXX_XX_INVOICE`](04-fatura.md#lg_xxx_xx_invoice) | * |
| `STFICHEREF` | [`LG_XXX_XX_STFICHE`](01-malzeme.md#lg_xxx_xx_stfiche) | * |
| `STTRANSREF` | [`LG_XXX_XX_STLINE`](01-malzeme.md#lg_xxx_xx_stline) | * |
| `EXIMWHFCREF` | [`LG_XXX_XX_EXIMWHFC`](23-dis-ticaret.md#lg_xxx_xx_eximwhfc) | * |
| `EXIMWHLNREF` | [`LG_XXX_XX_EXIMWHTRANS`](23-dis-ticaret.md#lg_xxx_xx_eximwhtrans) | * |
| `ITEMREF` | [`LG_XXX_ITEMS`](01-malzeme.md#lg_xxx_items) | * |
| `STCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `VARIANTREF` | [`LG_XXX_VARIANT`](02-birim-ve-varyant.md#lg_xxx_variant) | * |

**İndeksler:** `COSTDISTFCREF` + `COSTDISTLNREF`; `COSTDISTLNREF` + `LINENR`; `COSTDISTFCREF`; `STTRANSREF`


## LG_XXX_UCOSTCONTROL

Maliyet kontrol tanımları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CONTROLTYPE` | smallint |  | Kontrol türü * |
| `PRIORITY` | smallint |  | Öncelik |
| `METHODNAME` | varchar |  | Yöntem adı * |
| `CATEGORYNAME` | varchar |  | Kategori adı |
| `SUCCESSTYPE` | smallint |  | Başarı durumu * |
| `ACTIONTYPE` | smallint |  | Hareket |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) |
| `LDATA` | image |  | İkili veri içeriği |


## LG_XXX_OVERHEADS

Genel gider kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `DEFINITION` | varchar | 51 | Açıklama |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `UNITCODE` | varchar | 11 | Birim kodu |
| `ACTIVE` | smallint |  | Kullanım durumu |
| `ACTIVITY` | smallint |  | Genel Gider Türü Aktivitesi |
| `REFLECTACCREF` | int |  | Yansıtılan Genel Muhasebe Hesabı referansı |
| `BUDGETDIFACCREF` | int |  | Bütçe Farkları Genel Muhasebe Hesabı Referansı |
| `CPCTYDIFACCREF` | int |  | Kapasite Farkı Muhasebe Hesabı Referansı |
| `PRDCTVDIFACCREF` | int |  | Verimlilik Farkı Muhasebe Hesabı referansı |
| `REFLECTCENTER` | int |  | Yansıtma masraf merkezi referansı |
| `BUDGETCENTER` | int |  | Bütçe Farkları Masraf Merkezi Referansı |
| `CPCTYCENTER` | int |  | Kapasite Farkı Masraf Merkezi Referansı |
| `PRDCTVCENTER` | int |  | Verimlilik Farkı Masraf Merkezi referansı |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `GRPCODENR` | smallint |  | Grup kodu numarası * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `REFLECTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `BUDGETDIFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CPCTYDIFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PRDCTVDIFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `REFLECTCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `BUDGETCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `CPCTYCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PRDCTVCENTER` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |

**İndeksler:** `CODE`; `DEFINITION`; `ACTIVE` + `CODE`; `ACTIVE` + `DEFINITION`


## LG_XXX_OVRHDACCREF

Genel gider ve muhasebe hesabı bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Genel gider referansı |
| `ACCOUNTREF` | int |  | Genel gider - Genel muhasebe hesabı referansı |
| `TYP` | smallint |  | Tür |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |

**İndeksler:** `CARDREF`; `ACCOUNTREF` + `TYP`


## LG_XXX_OVRHDCENTER

Genel gider yerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 25 | Kod |
| `DEFINITION` | varchar | 51 | Açıklama |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `EXPCENTERREF` | int |  | Masraf Merkezi Hesap Referansı |
| `CENTERTYPE` | smallint |  | Genel gider malzeme türü |
| `CPCTYDRIVER` | smallint |  | Kapasite Birimi |
| `ACTIVE` | smallint |  | Kullanım durumu |
| `DISTRATE` | float |  | Hizmet dağıtım oranı |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `PRINTCNT` | smallint |  | Basılmış Olanların Sayısı |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `PRINTDATE` | datetime |  | Yazdırma tarihi |
| `EXPCENTERSPECODE` | varchar |  | Masraf merkezi özel kodu |
| `EXPBRANCH` | smallint |  | Masraf işyeri * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXPCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |

**İndeksler:** `CODE`; `DEFINITION`; `ACTIVE` + `CODE`; `ACTIVE` + `DEFINITION`


## LG_XXX_OVRHDCENTERLN

Genel gider yeri satırları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `OVRHDCENTERREF` | int |  | Genel gider - Malzeme referansı |
| `COSTPRDREF` | int |  | Maliyet Periyodu referansı |
| `OVERHEADREF` | int |  | Genel gider (çıkış) kart referansı |
| `CAPACITY` | float |  | Kapasite |
| `TOTAL` | float |  | Toplam |
| `REPORTRATE` | float |  | RD Kuru |
| `ACTIVITYAMOUNT` | float |  | Aktivite Kapasitesi |
| `OVHDSTDUNITCOST` | float |  | Genel gider standart birim maliyeti |
| `PRDLINENR` | smallint |  | Periyot satır numarası |
| `LINENR` | smallint |  | Satır Numarası |
| `LINETYPE` | smallint |  | Satır Tipi (0: Direct, 1: Indirect) |
| `INDIRECTREF` | int |  | Üst satır referansı |
| `DISTRATEREF` | int |  | Hizmet dağıtım referansı |
| `RDTOTAL` | float |  | Raporlama dövizi - Toplam |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `OVRHDCENTERREF` | [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) |  |
| `COSTPRDREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |
| `OVERHEADREF` | [`LG_XXX_OVERHEADS`](#lg_xxx_overheads) |  |
| `INDIRECTREF` | [`LG_XXX_OVRHDCENTERLN`](#lg_xxx_ovrhdcenterln) |  |
| `DISTRATEREF` | [`LG_XXX_OVHCDISTRATE`](#lg_xxx_ovhcdistrate) |  |

**İndeksler:** `OVRHDCENTERREF` + `COSTPRDREF` + `OVERHEADREF`; `INDIRECTREF` + `DISTRATEREF`


## LG_XXX_OVHDTRANS

Standart genel gider hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `WORKORDREF` | int |  | İş emirleri referansı |
| `OVHDCLNREF` | int |  | Genel gider - Malzeme satırı referansı |
| `OPACTIVITYREF` | int |  | Operasyon İhtiyaçları Etkinliği referansı |
| `ACCOUNTED` | smallint |  | Muhasebeleşmiş |
| `ACTIVITY` | smallint |  | Aktivite |
| `TRANTYPE` | smallint |  | Tür |
| `TRANBEGDATE` | datetime |  | Hareket başlangıç tarihi |
| `TRANENDDATE` | datetime |  | Hareket bitiş tarihi |
| `AMOUNT` | float |  | Tutar |
| `UNITCOST` | float |  | Birim maliyeti |
| `TOTAL` | float |  | Toplam |
| `RDTOTAL` | float |  | Raporlama dövizi - Toplam |
| `CREATEDBYACT` | smallint |  | Oluşturan |
| `TYP` | smallint |  | Tür |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) |  |
| `WORKORDREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `OVHDCLNREF` | [`LG_XXX_OVRHDCENTERLN`](#lg_xxx_ovrhdcenterln) |  |
| `OPACTIVITYREF` | [`LG_XXX_OPREQACTIVITY`](16-uretim-tanimlari.md#lg_xxx_opreqactivity) |  |

**İndeksler:** `OVHDCLNREF`; `PRODORDREF` + `TRANTYPE`; `WORKORDREF` + `TRANTYPE`


## LG_XXX_OVHCDISTRATE

Hizmet kartı dağıtım oranları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Genel gider merkezi referansı |
| `COSTPRDREF` | int |  | Maliyet Periyodu referansı |
| `CENTERREF` | int |  | Payın dağıtıldığı genel gider merkezi referansı |
| `DISTRATE` | float |  | Dağıtım oranı |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) |  |
| `CENTERREF` | [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) |  |
| `COSTPRDREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |

**İndeksler:** `CARDREF` + `COSTPRDREF`


## LG_XXX_ACTOVRHDDIST

Gerçekleşen genel gider yüklemeleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `EXPCENTERREF` | int |  | Masraf Merkezi referansı |
| `ACCOUNTREF` | int |  | Genel Muh. Hes. referansı |
| `OVHDCLNREF` | int |  | Genel gider - Malzeme satırı referansı |
| `LINETYPE` | smallint |  | Satır Tipi (0: Direct, 1: Indirect) |
| `PARENTREF` | int |  | Üst satır referansı |
| `TOTAL` | float |  | Toplam |
| `RDTOTAL` | float |  | Raporlama dövizi - Toplam |
| `REALCAPACITY` | float |  | Gerçek Kapasite |
| `ACTUNITCOST` | float |  | Gerçekleşen Birim Maliyeti |
| `POSTEDPRDREF` | int |  | Yükleme Periyodu referansı |
| `LOADRATE` | float |  | Yükleme Oranı |
| `ACCOUNTED` | smallint |  | Muhasebeleşmiş |
| `TYP` | smallint |  | Tür |
| `EXPCENTERSPECODE` | varchar |  | Masraf merkezi özel kodu |
| `EXPBRANCH` | smallint |  | Masraf işyeri * |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXPCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `OVHDCLNREF` | [`LG_XXX_OVRHDCENTERLN`](#lg_xxx_ovrhdcenterln) |  |
| `POSTEDPRDREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |
| `PARENTREF` | [`LG_XXX_ACTOVRHDDIST`](#lg_xxx_actovrhddist) |  |

**İndeksler:** `OVHDCLNREF` + `ACCOUNTREF`; `PARENTREF`


## LG_XXX_ACTIVITYAMNT

Aktivite miktarları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `PRODORDREF` | int |  | Üretim Emri Referansı |
| `DISPLINEREF` | int |  | İş emri referansı |
| `OVHDTRREF` | int |  | Standart genel gider referansı |
| `DATE_` | datetime |  | Tarih |
| `AMOUNT` | float |  | Tutar |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PRODORDREF` | [`LG_XXX_PRODORD`](17-uretim-islemleri.md#lg_xxx_prodord) |  |
| `DISPLINEREF` | [`LG_XXX_DISPLINE`](17-uretim-islemleri.md#lg_xxx_displine) |  |
| `OVHDTRREF` | [`LG_XXX_OVHDTRANS`](#lg_xxx_ovhdtrans) |  |


## LG_XXX_WSOVHCASGN

İş istasyonu ve genel gider yeri bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `WSREF` | int |  | İş İstasyonu referansı |
| `OVHDCENTERREF` | int |  | Masraf Merkezi referansı |
| `HASACTIVITYRIGHT` | smallint |  | Etkinlik doğru mu? (Evet / Hayır) |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `WSREF` | [`LG_XXX_WORKSTAT`](16-uretim-tanimlari.md#lg_xxx_workstat) |  |
| `OVHDCENTERREF` | [`LG_XXX_OVRHDCENTER`](#lg_xxx_ovrhdcenter) |  |

**İndeksler:** `OVHDCENTERREF`; `WSREF`


## LG_XXX_REFLECT

Yansıtma tanımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar | 9 | Yansıtma kodu |
| `DEFINITION` | varchar | 51 | Yansıtma açıklaması |
| `EXPACCREF` | int |  | Periyot kar/zarar hesabı referansı |
| `EXPACCCODE` | varchar | 25 | Periyot kar/zarar hesabı kodu |
| `BEGDATE` | datetime |  | Başlangıç Tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `MODULENO` | smallint |  | Modül Numarası |
| `BFIRSTFICHE` | smallint |  | Oluşturulan İlk Fiş |
| `BSECONDFICHE` | smallint |  | Oluşturulan İkinci Fiş |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `EXPACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |

**İndeksler:** `CODE`


## LG_XXX_REFLECTTRANS

Yansıtma hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHEREF` | int |  | Yansıtma referansı |
| `LINENR` | smallint |  | Satır Numarası |
| `PERLINENR` | smallint |  | Üst satır num. |
| `LINEREF` | int |  | Üst satır referansı |
| `EXBEGACCREF` | int |  | Başlangıç gider hesabı referansı * |
| `EXBEGACCCODE` | varchar | 25 | Başlangıç gider hesabı kodu * |
| `EXENDACCREF` | int |  | Bitiş gider hesabı referansı * |
| `EXENDACCCODE` | varchar | 25 | Bitiş gider hesabı kodu * |
| `EXRATIO` | float |  | Çıkış hesabı oranı |
| `YHACCREF` | int |  | Çıkış yansıtma hesabı referansı |
| `YHACCCODE` | varchar | 25 | Çıkış yansıtma hesabı kodu |
| `YHRATIO` | float |  | Çıkış yansıtma hesabı oranı |
| `INACCREF` | int |  | Yansıtma Hesabı referansı |
| `INACCCODE` | varchar | 25 | Yansıtma Hesabı Kodu |
| `INRATIO` | float |  | Yansıtma Hesabı Oranı |
| `PROJECTREF` | int |  | Proje Referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FICHEREF` | [`LG_XXX_REFLECT`](#lg_xxx_reflect) |  |
| `LINEREF` | [`LG_XXX_REFLECTTRANS`](#lg_xxx_reflecttrans) |  |
| `EXBEGACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `EXENDACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `YHACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `INACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `FICHEREF`; `LINEREF`


## LG_XXX_XX_REFLECTASGN

Yansıtma ve muhasebe fişi bağlantıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `REFLECTREF` | int |  | Yansıtma referansı |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı |
| `FICHETYPE` | smallint |  | Fiş Türü (1: Yansıtma1; 2: Yansıtma2; 3: Gider Kapatma Fişi; 4: Gelir Kapatma Fişi) |
| `BRANCH` | smallint |  | İşyeri |
| `BEGDATE` | datetime |  | Başlangıç Tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `DEPARTMENT` | smallint |  | Bölüm |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |

**İndeksler:** `ACCFICHEREF` + `FICHETYPE`


## LG_XXX_AVGCURRS

Dönemlik ortalama kurlar

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CURRTYPE` | smallint |  | Döviz Türü |
| `PERIODREF` | int |  | Periyot referansı |
| `AVGCURRVAL` | float |  | Ortalama Döviz Değeri |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `PERIODREF` | [`LG_XXX_STDCOSTPERIOD`](#lg_xxx_stdcostperiod) |  |

**İndeksler:** `CURRTYPE` + `PERIODREF`


## LG_XXX_FAANNCOST

Sabit kıymetlerin yıllık maliyetleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FREGREF` | int |  | Sabit Kıymet Kayıtları referansı |
| `DT` | datetime |  | Tarih |
| `ANNVAL` | float |  | Yıllık Maliyet |
| `ROFMVAL` | float |  | ROFM |
| `TABLETY` | smallint |  | Tablo türü (0: Normal; 1: Alternatif) |

**İndeksler:** `FREGREF` + `DT`


## LG_XXX_XX_STLNINFCOEF

Malzeme hareketlerinin enflasyon düzeltme katsayıları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHEREF` | int |  | Kullanımda Değil |
| `INVREF` | int |  | Kullanımda Değil |
| `LINEREF` | int |  | Kullanımda Değil |
| `FICHEDATE` | datetime |  | Kullanımda Değil |
| `COEFARR0` … `COEFARR13` | float |  | Kullanımda Değil (14 alan) |

**İndeksler:** `FICHEREF` + `LINEREF`


## LG_XXX_ROFMMAIN

Reel olmayan finansman maliyeti (ROFM) başlıkları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `YEAR_` | smallint |  | Yıl |
| `MONTH_` | smallint |  | Ay |
| `GENEXP` | varchar |  | Genel açıklama |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`


## LG_XXX_ROFMSUB

Reel olmayan finansman maliyeti (ROFM) satırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ROFMMAINREF` | int |  | ROFM başlığı referansı * |
| `LINENO_` | smallint |  | Satır numarası |
| `DATE_` | datetime |  | Tarih |
| `FAREGREF` | int |  | Sabit Kıymet Kaydı referansı |
| `ROFMVAL` | float |  | ROFM |
| `ANNVAL` | float |  | Yıllık Maliyet |
| `INFIDX` | float |  | Enflasyon Endeksi |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `FAREGREF` | [`LG_XXX_FAREGIST`](15-sabit-kiymet.md#lg_xxx_faregist) | * |
