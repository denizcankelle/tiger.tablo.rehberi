# Banka ve Kredi Modülü

[← Ana sayfa](../README.md) · 12 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_BNCARD`](#lg_xxx_bncard) | Banka kartları | 40 |
| [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | Banka hesapları | 49 |
| [`LG_XXX_XX_BNFICHE`](#lg_xxx_xx_bnfiche) | Banka fişlerinin başlık bilgileri | 64 |
| [`LG_XXX_XX_BNFLINE`](#lg_xxx_xx_bnfline) | Banka hareketleri | 139 |
| [`LG_XXX_XX_BNTOTFIL`](#lg_xxx_xx_bntotfil) | Banka hesaplarının aylık toplamları | 9 |
| [`LG_XXX_XX_GNTOTBN`](#lg_xxx_xx_gntotbn) | Banka hesabı genel toplamları | 7 |
| [`LG_XXX_BNCREDITCARD`](#lg_xxx_bncreditcard) | Banka kredi kartları (kredi tanımları) | 55 |
| [`LG_XXX_BNCREPAYTR`](#lg_xxx_bncrepaytr) | Banka kredisi geri ödeme hareketleri | 45 |
| [`LG_XXX_CREDITLETTERS`](#lg_xxx_creditletters) | Akreditifler | 72 |
| [`L_BANKCODE`](#l_bankcode) | Banka kodları | 11 |
| [`L_BNBRANCH`](#l_bnbranch) | Banka şubeleri | 9 |
| [`LG_XXX_BNCRROTINTRATE`](#lg_xxx_bncrrotintrate) | Banka kredisi değişken faiz oranları | 16 |

## LG_XXX_BNCARD

Banka kartları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ACTIVE` | smallint |  | Durum (0: Kullanımda, 1: Kullanım dışı) |
| `CODE` | varchar | 12 | Banka Kodu |
| `DEFINITION_` | varchar | 51 | Banka Adı |
| `BRANCH` | varchar | 21 | Banka Şubesi |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `BRANCHNO` | varchar | 17 | Şube Numarası |
| `ADDR1` | varchar | 51 | Adres Satırı 1 |
| `ADDR2` | varchar | 51 | İkinci adres satırı |
| `CITY` | varchar | 21 | Şehir |
| `COUNTRY` | varchar | 21 | Ülke |
| `POSTCODE` | varchar | 11 | Posta kodu |
| `TELNRS1` | varchar | 16 | Telefon Numarası 1 |
| `TELNRS2` | varchar | 16 | Telefon Numarası 2 |
| `FAXNR` | varchar | 16 | Faks Numarası |
| `INCHARGE` | varchar | 21 | İlgili |
| `EMAILADDR` | varchar | 31 | E-Posta Adresi |
| `WEBADDR` | varchar | 41 | WEB adresi |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `CNTRYCODE` | varchar | 13 | Ülke Kodu |
| `TOWN` | varchar | 21 | İlçe |
| `DISTRICT` | varchar | 21 | Semt |
| `CORRPACC` | varchar | 51 | Muhabir hesap |
| `VOEN` | varchar | 51 | VÖEN (Azerbaycan vergi numarası) |

Sistem alanları: `SITEID`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `RECSTATUS`, `GUID`

**İndeksler:** `CODE` (tekil); `DEFINITION_` + `LOGICALREF`


## LG_XXX_BANKACC

Banka hesapları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDTYPE` | smallint |  | Kart tipi (1: Ticari hesap, 2: Kredi hesabı, 3: Dövizli ticari, 4: Dövizli kredi) |
| `CODE` | varchar | 17 | Banka Hesap Kodu |
| `DEFINITION_` | varchar | 51 | Banka Hesabı Adı |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `BANKREF` | int |  | Banka Referansı |
| `CHECKMARGIN` | float |  | Çek Kredi Marjı |
| `NOTEMARGIN` | float |  | Senet kredi marjı |
| `CHECKLIMIT` | float |  | Çek Kredi Limiti |
| `NOTELIMIT` | float |  | Senet kredi limiti |
| `CUSTINTEREST` | float |  | Cari Hesap Faizi |
| `SKINTEREST` | float |  | Senet karşılığı kredi (Aylık) |
| `CKINTEREST` | float |  | Çek karşılığı kredi (Aylık) |
| `STOPAJPER` | float |  | Stopaj oranı |
| `FONPER` | float |  | Fon Oranı |
| `CURRENCY` | smallint |  | Hesap Para Birimi |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı |
| `ACTIVE` | smallint |  | Durum (0: Kullanımda, 1: Kullanım dışı) |
| `ACCOUNTNO` | varchar | 17 | Genel Muhasebe Hesabı Numarası |
| `TEXTINC` | smallint |  | Detay açıklama var (1: Evet, 0: Hayır) |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `KKUSAGE` | smallint |  | Kredi Kartı Hareketleri |
| `COLLATRLLIMIT` | float |  | Teminat limiti |
| `CURRATETYPE` | smallint |  | Kur türü |
| `IBAN` | varchar | 51 | IBAN numarası |
| `CUTOFFDAY` | smallint |  | Hesap kesim günü |
| `LASTPAYMENTDAY` | smallint |  | Son ödeme günü |
| `CREDITCARDLIMIT` | float |  | Kredi kartı limiti |
| `CREDITCARDNO` | varchar | 25 | Kredi kartı numarası |
| `POSTERMINALNUM` | varchar | 31 | POS terminal numarası |
| `BRANCH` | smallint |  | İşyeri numarası |
| `ISPRECIOUSMETAL` | smallint |  | Kıymetli maden hesabı |
| `POSTERMINALNUM2` | varchar | 31 | POS terminal numarası 2 |
| `CRDTCRDEXPDATE` | datetime |  | Kredi kartı son kullanma tarihi |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) |  |

**İndeksler:** `BANKREF` + `CARDTYPE` + `CODE`; `CARDTYPE` + `CODE`; `BANKREF` + `ACTIVE` + `CARDTYPE` + `CODE`; `CARDTYPE` + `CODE` + `ACCOUNTNO` + `ACTIVE` + `LOGICALREF`; `ACCOUNTNO` + `LOGICALREF`


## LG_XXX_XX_BNFICHE

Banka fişlerinin başlık bilgileri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DATE_` | datetime |  | Tarih |
| `FICHENO` | varchar | 9 | Fiş Numarası |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARMENT` | smallint |  | Bölüm |
| `TRCODE` | smallint |  | İşlem türü (1: Banka işlem fişi, 2: Virman Fişi, 3: Gelen havaleler, 4: Gönderilen havaleler) |
| `MODULENR` | smallint |  | Modül Numarası (6: Çek/Senet; 7: Banka; 10: Kasa) |
| `SOURCEFREF` | int |  | Bağlı fiş referansı |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi |
| `CANCELLED` | smallint |  | İptal Edilmiş |
| `SIGN` | smallint |  | Borç/Alacak İşareti |
| `DEBITTOT` | float |  | Borç Toplamı |
| `CREDITTOT` | float |  | Alacak Toplamı |
| `GENEXP1` | varchar | 51 | Açıklama |
| `GENEXP2` | varchar | 51 | Açıklama |
| `GENEXP3` | varchar | 51 | Açıklama |
| `GENEXP4` | varchar | 51 | Açıklama |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı |
| `GENEXCTYP` | smallint |  | Döviz Türü (Genel) |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) |
| `REPDEBIT` | float |  | Borç (RD) |
| `REPCREDIT` | float |  | Alacak (RD) |
| `TEXTINC` | smallint |  | Ayrıntılı Açıklama İçerir (1: Evet, 0: Hayır) |
| `CANCELLEDACC` | smallint |  | Muhasebeleştirme İşlemi İptal Edilmiş |
| `WFSTATUS` | int |  | Kullanımda Değil |
| `CRCARDWZD` | smallint |  | Kredi kartı sihirbazıyla oluşturuldu * |
| `BNACCOUNTREF` | int |  | Banka Hesapları Referansı |
| `TRANGRPNO` | varchar | 10 | Hareket grup numarası (fiş) |
| `PROJECTREF` | int |  | Proje Referansı |
| `GENEXP5` | varchar | 51 | Genel açıklama 5 |
| `GENEXP6` | varchar | 51 | Genel açıklama 6 |
| `COLLATROLLREF` | int |  | Teminat bordrosu referansı |
| `COLLATTRNREF` | int |  | Teminat hareketi referansı |
| `BNCRREF` | int |  | Banka kredisi referansı |
| `REFLECTED` | smallint |  | Yansıtıldı |
| `REFLACCFICHEREF` | int |  | Yansıtma muhasebe fişi referansı |
| `CANCELLEDREFLACC` | smallint |  | Yansıtma muhasebeleştirmesi iptal edildi |
| `APPROVE` | smallint |  | Onay durumu |
| `APPROVEDATE` | datetime |  | Onay tarihi |
| `COLLATCARDREF` | int |  | Teminat kartı referansı |
| `SALESMANREF` | int |  | Satış elemanı referansı |
| `LEASINGREF` | int |  | Leasing kaydı referansı |
| `OFFERREF` | int |  | Teklif referansı |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |
| `FTIME` | int |  | Fiş saati |
| `STATUS` | smallint |  | Durum |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `ORGLOGICREF`, `RECSTATUS`, `ORGLOGOID`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `BNACCOUNTREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) |  |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |
| `COLLATROLLREF` | [`LG_XXX_XX_COLLATRLROLL`](12-teminat.md#lg_xxx_xx_collatrlroll) | * |
| `COLLATTRNREF` | [`LG_XXX_XX_COLLATRLTRAN`](12-teminat.md#lg_xxx_xx_collatrltran) | * |
| `BNCRREF` | [`LG_XXX_BNCREDITCARD`](#lg_xxx_bncreditcard) | * |
| `REFLACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `COLLATCARDREF` | [`LG_XXX_XX_COLLATRLCARD`](12-teminat.md#lg_xxx_xx_collatrlcard) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `LEASINGREF` | [`LG_XXX_LEASINGREG`](15-sabit-kiymet.md#lg_xxx_leasingreg) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |

**İndeksler:** `TRCODE` + `FICHENO`; `DATE_` + `TRCODE` + `FICHENO`; `ACCFICHEREF`; `SITEID` + `ORGLOGICREF` + `LOGICALREF`


## LG_XXX_XX_BNFLINE

Banka hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BANKREF` | int |  | Banka Referansı |
| `BNACCREF` | int |  | Banka Hesabı Referansı |
| `CLIENTREF` | int |  | Cari Hesap referansı |
| `ACCOUNTREF` | int |  | Genel Muhasebe Hesabı referansı |
| `CENTERREF` | int |  | Masraf Merkezi referansı |
| `BNACCOUNTREF` | int |  | Banka Genel Muhasebe Hesabı Referansı |
| `BNCENTERREF` | int |  | Banka Masraf Merkezi Referansı |
| `VIRMANREF` | int |  | Virman satırı referansı |
| `SOURCEFREF` | int |  | Tanımlanmış satırda fiş referansı |
| `TRANSTYPE` | smallint |  | Hareket türü (Banka hesabı kart türü = 1,3:Ticari hesap; Banka hesabı kart türü = 2,4:Kredi hesabı) |
| `DATE_` | datetime |  | Tarih |
| `DEPARTMENT` | smallint |  | Bölüm |
| `BRANCH` | smallint |  | İşyeri |
| `SIGN` | smallint |  | Borç/Alacak İşareti |
| `TRCODE` | smallint |  | İşlem türü (1: banka İşlem 2: virman işlemi 3: gelen hava. 4: gönd.hava. 5: açılış işlemi) |
| `MODULENR` | smallint |  | Modül Numarası (6: Çek/Senet; 7: Banka; 10: Kasa) |
| `LINENR` | smallint |  | Satır Numarası |
| `SPECODE` | varchar | 11 | Özel Kod |
| `CYPHCODE` | varchar | 11 | Yetki Kodu |
| `TRANNO` | varchar | 9 | Hareket numarası |
| `DOCODE` | varchar | 9 | Belge Numarası |
| `LINEEXP` | varchar | 51 | Açıklama |
| `ACCOUNTED` | smallint |  | Muhasebeleştirildi |
| `TRCURR` | smallint |  | İD Türü |
| `AMOUNT` | float |  | Tutar |
| `TRRATE` | float |  | İşlem dövizi kuru |
| `TRNET` | float |  | İşlem dövizi tutarı |
| `REPORTRATE` | float |  | RD Kuru |
| `REPORTNET` | float |  | RD Tutarı |
| `EXTENREF` | int |  | Dosya Uzantısı Referansı |
| `ACCFICHEREF` | int |  | Genel Muhasebe Fişi Referansı |
| `PRINTCNT` | smallint |  | Basılmış Toplam Hesap |
| `CANCELLED` | smallint |  | İptal edilmiş (0: Hayır 1: Evet) |
| `CLBNBRANCHNO` | varchar | 17 | Cari Hesap Banka Numarası |
| `CLBNACCOUNTNO` | varchar | 17 | Cari Hesap Banka Hesap Numarası |
| `BNTRACKINGNO` | varchar | 21 | Banka İzleme Numarası |
| `TRNSTATE` | varchar |  | Hareket durumu |
| `TRADINGGRP` | varchar | 17 | Ticari İşlem Grubu |
| `LINEEXCTYP` | smallint |  | Döviz Türü (Satır) |
| `DISCFLAG` | smallint |  | İndirim Satırı (Evet / Hayır) |
| `DISCRATE` | float |  | İndirim Oranı |
| `VATRATE` | float |  | KDV oranı |
| `ARCLOSEAMOUNT` | float |  | Belirsiz |
| `DISCACCREF` | int |  | İndirim Genel Muhasebe Hesabı referansı |
| `DISCCENREF` | int |  | İndirim Masraf Merkezi referansı |
| `VATRACCREF` | int |  | KDV muhasebe hesabı referansı |
| `VATRCENREF` | int |  | KDV masraf merkezi referansı |
| `PAYMENTREF` | int |  | Ödeme Planı Referansı |
| `BANKPROCTYPE` | smallint |  | Banka Hareket Türü |
| `BANKPROCCODE` | smallint |  | Banka Hareket Kodu |
| `TRANSDUEDATE` | datetime |  | Hareket tarihi |
| `OPSTAT` | smallint |  | Hareket durumu |
| `INFIDX` | float |  | Enflasyon Endeksi |
| `EXIMFICHENO` | varchar | 31 | İthalat/İhracat Fiş Nr. |
| `BNTRANVATINC` | smallint |  | KDV dahil / hariç |
| `BNTRANVATRAT` | float |  | KDV oranı |
| `BNTRANVATACCREF` | int |  | KDV muhasebe hesabı referansı |
| `BNTRANVATCENREF` | int |  | KDV masraf merkezi referansı |
| `BNTRANVATTOT` | float |  | KDV tutarı |
| `CHEQINFO` | varchar | 121 | Çek Bilgisi |
| `EXIMINFOREF` | int |  | INVEXIMINFO referansı |
| `EXIMINFOPAR` | float |  | Eximbank kredisi paritesi |
| `EXCREREF` | int |  | İhracat Kredisi referansı |
| `CRCARDWZD` | smallint |  | Kredi kartı sihirbazıyla oluşturuldu * |
| `COMSTYPE` | smallint |  | Komisyon Türü (1:Puan Komisyonu; 2:Hizmet Komisyonu) |
| `PROVISIONREF` | int |  | Provizyon referansı * |
| `TRANGRPLINENO` | smallint |  | Hareket grup numarası (fiş satırı) |
| `PROJECTREF` | int |  | Proje Referansı |
| `TRANGRPDATE` | datetime |  | Hareket grup tarihi |
| `TRANGRPNO` | varchar | 10 | Hareket grup numarası (öndeğer) |
| `BANKREFNR` | varchar | 25 | Banka Referans Numarası |
| `CUSTOMDOCNR` | varchar | 17 | Gümrük belge numarası * |
| `AFFECTCOLLATRL` | smallint |  | Teminat riskini etkiler |
| `COLLATROLLREF` | int |  | Teminat bordrosu referansı |
| `COLLATTRNREF` | int |  | Teminat hareketi referansı |
| `COLLATCARDREF` | int |  | Teminat kartı referansı |
| `GRPFIRMTRANS` | smallint |  | Grup şirketleri arası işlem |
| `AFFECTRISK` | smallint |  | Riski etkiler |
| `BNCRREF` | int |  | Banka kredisi referansı |
| `CSTRANSREF` | int |  | Çek/senet hareketi referansı |
| `REFLECTED` | smallint |  | Yansıtıldı |
| `REFLACCFICHEREF` | int |  | Yansıtma muhasebe fişi referansı |
| `IBAN` | varchar | 51 | IBAN numarası |
| `BANKBRANCHS` | varchar | 25 | Banka şubesi |
| `BANKACCOUNTS` | varchar | 51 | Banka hesap numarası |
| `COSTACCOUNT` | varchar | 25 | Masraf muhasebe hesabı kodu |
| `COSTACCREF` | int |  | Masraf muhasebe hesabı referansı |
| `COSTTOT` | float |  | Masraf toplamı |
| `BSMVTOT` | float |  | BSMV tutarı |
| `BNBSMVACCREF` | int |  | BSMV muhasebe hesabı referansı |
| `BNBSMVCENREF` | int |  | BSMV masraf merkezi referansı |
| `REPCOSTTOT` | float |  | Masraf toplamı (raporlama dövizi) |
| `REPBSMVTOT` | float |  | BSMV toplamı (raporlama dövizi) |
| `TRCOSTTOT` | float |  | İşlem dövizi cinsinden masraf toplamı |
| `TRBSMVTOT` | float |  | İşlem dövizi cinsinden BSMV toplamı |
| `CLTRCURR` | smallint |  | Cari hesap işlem dövizi türü |
| `CLTRRATE` | float |  | Cari hesap işlem dövizi kuru |
| `CLTRNET` | float |  | Cari hesap işlem dövizi cinsinden net tutar |
| `SALESMANREF` | int |  | Satış elemanı referansı |
| `BNINTACCREF` | int |  | Faiz muhasebe hesabı referansı |
| `BNINTCENREF` | int |  | Faiz masraf merkezi referansı |
| `BNKKDFACCREF` | int |  | KKDF muhasebe hesabı referansı |
| `BNKKDFCENREF` | int |  | KKDF masraf merkezi referansı |
| `CLFLINEREF` | int |  | Cari hesap hareketi referansı |
| `CLFICHEREF` | int |  | Cari hesap fişi referansı |
| `CRELETTERREF` | int |  | Akreditif referansı |
| `OFFERREF` | int |  | Teklif referansı |
| `EMFLINEREF` | int |  | Muhasebe fişi satırı referansı |
| `DOCDATE` | datetime |  | Belge tarihi |
| `PRINTDATE` | datetime |  | Yazdırılma tarihi |
| `CUSTTITLE` | varchar | 201 | Unvan |
| `BNGPADDR` | varchar | 201 | Gider pusulası adresi |
| `BNGPPLATE` | varchar | 17 | Gider pusulası plaka numarası |
| `BNGPTAXACCREF` | int |  | Gider pusulası stopaj muhasebe hesabı referansı |
| `BNGPTAXCENREF` | int |  | Gider pusulası stopaj masraf merkezi referansı |
| `BNGPFUNDACCREF` | int |  | Gider pusulası fon payı muhasebe hesabı referansı |
| `BNGPFUNDCENREF` | int |  | Gider pusulası fon payı masraf merkezi referansı |
| `BNGPOPTYPE` | smallint |  | Gider pusulası malzeme/hizmet türü |
| `BNGPINCOMETAXRAT` | float |  | Gider pusulası stopaj oranı |
| `BNGPFUNDSHARERAT` | float |  | Gider pusulası fon payı oranı |
| `STATUS` | smallint |  | Durum |
| `TIME_` | int |  | Zaman |
| `SPECODE2` | varchar | 41 | Özel kod 2 |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `ORGLOGOID`, `GUID`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) |  |
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) |  |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) |  |
| `ACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `CENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `BNACCOUNTREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `BNCENTERREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `ACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) |  |
| `DISCACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `DISCCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `VATRACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) |  |
| `VATRCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) |  |
| `PAYMENTREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) |  |
| `VIRMANREF` | [`LG_XXX_XX_BNFLINE`](#lg_xxx_xx_bnfline) |  |
| `SOURCEFREF` | [`LG_XXX_XX_BNFICHE`](#lg_xxx_xx_bnfiche) | `MODULENR=7 AND TRCODE=BNFICHE.TRCODE` |
| `SOURCEFREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | `MODULENR=6 AND TRCODE=&quot;CSTRANS.TRCODE&quot; + 5` |
| `SOURCEFREF` | [`LG_XXX_XX_KSLINES`](09-kasa.md#lg_xxx_xx_kslines) | `MODULENR=10 AND TRCODE=1` |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) |  |
| `BNTRANVATACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNTRANVATCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `EXIMINFOREF` | [`LG_XXX_XX_INVEXIMINFO`](23-dis-ticaret.md#lg_xxx_xx_inveximinfo) | * |
| `COLLATROLLREF` | [`LG_XXX_XX_COLLATRLROLL`](12-teminat.md#lg_xxx_xx_collatrlroll) | * |
| `COLLATTRNREF` | [`LG_XXX_XX_COLLATRLTRAN`](12-teminat.md#lg_xxx_xx_collatrltran) | * |
| `COLLATCARDREF` | [`LG_XXX_XX_COLLATRLCARD`](12-teminat.md#lg_xxx_xx_collatrlcard) | * |
| `BNCRREF` | [`LG_XXX_BNCREDITCARD`](#lg_xxx_bncreditcard) | * |
| `CSTRANSREF` | [`LG_XXX_XX_CSTRANS`](08-cek-ve-senet.md#lg_xxx_xx_cstrans) | * |
| `REFLACCFICHEREF` | [`LG_XXX_XX_EMFICHE`](13-muhasebe.md#lg_xxx_xx_emfiche) | * |
| `COSTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNBSMVACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNBSMVCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `SALESMANREF` | [`LG_XXX_SLSMAN`](06-satis-ve-fiyat.md#lg_xxx_slsman) | * |
| `BNINTACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNINTCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `BNKKDFACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNKKDFCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `OFFERREF` | [`LG_OFFER`](27-crm.md#lg_offer) | * |
| `EMFLINEREF` | [`LG_XXX_XX_EMFLINE`](13-muhasebe.md#lg_xxx_xx_emfline) | * |
| `BNGPTAXACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNGPTAXCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |
| `BNGPFUNDACCREF` | [`LG_XXX_EMUHACC`](13-muhasebe.md#lg_xxx_emuhacc) | * |
| `BNGPFUNDCENREF` | [`LG_XXX_EMCENTER`](13-muhasebe.md#lg_xxx_emcenter) | * |

**İndeksler:** `TRCODE` + `TRANNO` + `LINENR`; `DATE_` + `TRCODE` + `TRANNO`; `BNACCREF` + `DATE_` + `MODULENR` + `TRCODE`; `MODULENR` + `SOURCEFREF`; `BANKREF` + `DATE_` + `MODULENR` + `TRCODE`; `ACCFICHEREF`; `SOURCEFREF` + `LINENR`; `BNTRACKINGNO` + `LOGICALREF`


## LG_XXX_XX_BNTOTFIL

Banka hesaplarının aylık toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Banka Hesabı referansı |
| `TOTTYP` | smallint |  | Banka Toplam Türü |
| `MONTH_` | smallint |  | Ay |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `YEAR_` | smallint |  | Yıl |
| `BRANCH` | smallint |  | İşyeri numarası |
| `DEPARTMENT` | smallint |  | Bölüm numarası |

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `CARDREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) |  |

**İndeksler:** `CARDREF` + `TOTTYP` + `MONTH_`


## LG_XXX_XX_GNTOTBN

Banka hesabı genel toplamları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CARDREF` | int |  | Banka Hesabı referansı |
| `TOTTYP` | smallint |  | Banka Toplam Türü |
| `DEBIT` | float |  | Borç |
| `CREDIT` | float |  | Alacak |
| `BRANCH` | smallint |  | İşyeri |
| `DEPARTMENT` | smallint |  | Bölüm |

**İndeksler:** `CARDREF` + `TOTTYP`


## LG_XXX_BNCREDITCARD

Banka kredi kartları (kredi tanımları)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `NAME_` | varchar |  | Adı |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `CRCARDTYPE` | smallint |  | Kredi kartı türü * |
| `CREDITTYPE` | smallint |  | Kredi Tipi |
| `CRCALCTYPE` | smallint |  | Kredi hesaplama türü * |
| `GKSNO` | varchar |  | Genel kredi sözleşmesi numarası * |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `TRCURR` | smallint |  | İD Türü |
| `TRTOTAL` | float |  | Alacak (İD) |
| `TRRATECR` | float |  | Kredi kuru * |
| `TRRATEACC` | float |  | Muhasebe kuru * |
| `REPORTRATE` | float |  | RD Kuru |
| `BNCRACCREF` | int |  | Kredi banka hesabı referansı * |
| `BNCRREF` | int |  | Banka kredisi referansı * |
| `BNACCREF` | int |  | Banka hesabı referansı |
| `BNREF` | int |  | Banka referansı |
| `REPAYPLANREF` | int |  | Geri Ödeme Planları Referansı |
| `INTRATE` | float |  | Faiz Oranı |
| `INTTOTAL` | float |  | Faiz tutarı |
| `BSMVRATE` | float |  | BSMV oranı |
| `BSMVTOTAL` | float |  | BSMV tutarı |
| `KKDFRATE` | float |  | KKDF oranı |
| `KKDFTOTAL` | float |  | KKDF tutarı |
| `COMMTOTAL` | float |  | Komisyon tutarı |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `BRANCH` | smallint |  | İşyeri |
| `DUEDATE` | smallint |  | Vade |
| `REVERSEPAYMENT` | smallint |  | Ters ödeme * |
| `PROJECTREF` | int |  | Proje Referansı |
| `CREATEBNFICHE` | smallint |  | Banka fişi oluştur * |
| `PAYBEGDATE` | datetime |  | Ödeme başlangıç tarihi |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `CRESTATUS` | smallint |  | Kredi durumu * |
| `PPIASDEBT` | smallint |  | Peşin ödenen faizi borç say * |
| `STRUCTDATE` | datetime |  | Yapılandırma tarihi * |
| `PERIODENDPAY` | smallint |  | Dönem sonu ödemeli * |
| `PARENTREF` | int |  | Üst kayıt referansı |
| `VALORCALC` | smallint |  | Valör hesaplaması * |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | * |
| `REPAYPLANREF` | [`LG_XXX_PAYPLANS`](11-odeme-ve-nakit-akisi.md#lg_xxx_payplans) | * |
| `PROJECTREF` | [`LG_XXX_PROJECT`](29-proje.md#lg_xxx_project) | * |

**İndeksler:** `CRCARDTYPE` + `CODE`; `CRCARDTYPE` + `NAME_`; `BEGDATE`; `ENDDATE`


## LG_XXX_BNCREPAYTR

Banka kredisi geri ödeme hareketleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CREDITREF` | int |  | Kredi referansı |
| `PERNR` | smallint |  | Dönem numarası * |
| `TRANSTYPE` | smallint |  | Hareket türü |
| `PARENTREF` | int |  | Üst kayıt referansı |
| `DUEDATE` | datetime |  | Vade |
| `OPRDATE` | datetime |  | İşlem tarihi |
| `LINENR` | smallint |  | Satır numarası |
| `TOTAL` | float |  | Toplam |
| `INTTOTAL` | float |  | Faiz tutarı |
| `BSMVTOTAL` | float |  | BSMV tutarı |
| `KKDFTOTAL` | float |  | KKDF tutarı |
| `BNFCHREF` | int |  | Banka Fişleri Referansı |
| `MODIFIED` | smallint |  | Değiştirilmiş |
| `BNACCREF` | int |  | Banka hesabı referansı |
| `TRRATECR` | float |  | Kredi kuru * |
| `TRRATEACC` | float |  | Muhasebe kuru * |
| `EARLYINTRATE` | float |  | Erken ödeme faizi |
| `EARLYINTTOT` | float |  | Erken ödeme faiz tutarı |
| `LATEINTRATE` | float |  | Gecikme faizi oranı |
| `LATEINTTOT` | float |  | Gecikme faizi tutarı |
| `ORGLOGICALREF` | int |  | Orijinal Kayıt referansı |
| `WFSTATUS` | int |  | İş akışı durumu |
| `LINEEXP` | varchar |  | Satır Açıklaması |
| `INTRATE` | float |  | Faiz Oranı |
| `BSMVRATE` | float |  | BSMV oranı |
| `FROMCREDITCLOSE` | smallint |  | Kredi kapamadan oluştu * |
| `TRANLINEEXP` | varchar |  | Hareket satır açıklaması |
| `TRANSPECODE` | varchar |  | Hareket özel kodu |
| `SINTRATE` | float |  | Standart faiz oranı * |
| `SBSMVRATE` | float |  | Standart BSMV oranı * |
| `STRUCTED` | smallint |  | Yapılandırıldı * |
| `BNCRPARENTREF` | int |  | Üst kredi referansı * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BNFCHREF` | [`LG_XXX_XX_BNFICHE`](#lg_xxx_xx_bnfiche) | * |
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | * |

**İndeksler:** `CREDITREF`; `DUEDATE`


## LG_XXX_CREDITLETTERS

Akreditifler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TYP` | smallint |  | Tür |
| `LETTERNR` | varchar |  | Akreditif numarası |
| `ISSUEDATE` | datetime |  | Düzenlenme tarihi |
| `DUEDATE` | datetime |  | Vade |
| `DOCDELIVERYDATE` | datetime |  | Belge teslim tarihi |
| `POLICYDUE` | datetime |  | Poliçe vadesi * |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `EXPLAIN` | varchar |  | Açıklama |
| `EXIMFICHEREF` | int |  | Dış ticaret fişi referansı * |
| `CURRENCYTYPE` | smallint |  | Döviz türü |
| `CURRENCYRATE` | float |  | Döviz kuru |
| `CURRTOTAL` | float |  | Döviz tutarı * |
| `REPORTRATE` | float |  | RD Kuru |
| `REPORTNET` | float |  | RD Tutarı |
| `TOTAL` | float |  | Toplam |
| `SENDLTDFLAG` | smallint |  | Gönderim sınırı işareti * |
| `TRANSFERFLAG` | smallint |  | Devredilebilir * |
| `RETURNFLAG` | smallint |  | İade işareti * |
| `CONFIRMFLAG` | smallint |  | Teyitli |
| `INSURANCERANGE` | smallint |  | Sigorta kapsamı * |
| `USAGETYPE` | smallint |  | Kullanım türü * |
| `BANKREF` | int |  | Banka Referansı |
| `BNACCREF` | int |  | Banka hesabı referansı |
| `REFERENCENR` | varchar |  | Referans numarası |
| `INFOBANKNAME` | varchar |  | İhbar bankası adı * |
| `INFOBANKADDR1` | varchar |  | İhbar bankası adresi 1 * |
| `INFOBANKADDR2` | varchar |  | İhbar bankası adresi 2 * |
| `CONFBANKNAME` | varchar |  | Teyit bankası adı |
| `CONFBANKADDR1` | varchar |  | Teyit bankası adresi 1 |
| `CONFBANKADDR2` | varchar |  | Teyit bankası adresi 2 |
| `PAYMENTTYPE` | smallint |  | Ödeme türü |
| `RAMSBANKNAME` | varchar |  | Rambursman bankası adı * |
| `RAMSBANKADDR1` | varchar |  | Rambursman bankası adresi 1 * |
| `RAMSBANKADDR2` | varchar |  | Rambursman bankası adresi 2 * |
| `EXPINFLAG` | smallint |  | Yurt içi masraf işareti * |
| `EXPOUTFLAG` | smallint |  | Yurt dışı masraf işareti * |
| `INFOBANKCOMMFLAG` | smallint |  | İhbar bankası komisyonu işareti * |
| `COMMASTBANK` | float |  | Amir banka komisyonu * |
| `COMINFOBANK` | float |  | İhbar bankası komisyonu * |
| `DELIVERYPLACE` | varchar |  | Teslim yeri |
| `DELIVERYDATE` | datetime |  | Teslim tarihi |
| `DELIVERYADDR` | varchar |  | Teslim adresi |
| `CREDITREF` | int |  | Kredi referansı * |
| `CREDITTOTAL` | float |  | Kredi tutarı * |
| `CREDITCRATE` | float |  | Kredi komisyon oranı * |
| `FRGTYPCOD` | varchar |  | Taşıma türü kodu |
| `STATUS` | smallint |  | Durum |
| `REVOLVING` | smallint |  | Rotatif (dönerli) akreditif |
| `BACKTOBACK` | smallint |  | Karşılıklı akreditif |
| `STANDBY` | smallint |  | Teminat akreditifi * |
| `REDCLAUSE` | smallint |  | Kırmızı şartlı akreditif |
| `GREENCLAUSE` | smallint |  | Yeşil şartlı akreditif |
| `TEXTINC` | smallint |  | Ayrıntılı açıklama var |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `INSTALLDATE` | datetime |  | Kurulum tarihi * |
| `LASTINSTALLDATE` | datetime |  | Son kurulum tarihi * |
| `CLIENTREF` | int |  | Cari hesap referansı |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) | * |
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | * |
| `CLIENTREF` | [`LG_XXX_CLCARD`](03-cari.md#lg_xxx_clcard) | * |

**İndeksler:** `TYP` + `LETTERNR`


## L_BANKCODE

Banka kodları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CNTRNR` | int |  | Ülke numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `EDICODE` | varchar |  | EDI kodu |
| `BICODE` | varchar |  | BIC/SWIFT kodu |
| `CORRPACC` | varchar |  | Muhabir hesap * |
| `VOEN` | varchar |  | Vergi numarası (Azerbaycan VÖEN) |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CNTRNR` + `CODE`; `NAME`


## L_BNBRANCH

Banka şubeleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `CNTRNR` | int |  | Ülke numarası |
| `BANKREF` | int |  | Banka Referansı |
| `EDICODE` | varchar |  | EDI kodu |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BANKREF` | [`LG_XXX_BNCARD`](#lg_xxx_bncard) | * |

**İndeksler:** `CNTRNR` + `BANKREF` + `CODE`; `NAME`


## LG_XXX_BNCRROTINTRATE

Banka kredisi değişken faiz oranları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası (birincil anahtar) |
| `BNREF` | int |  | Banka referansı |
| `BNACCREF` | int |  | Banka hesabı referansı |
| `CREDITREF` | int |  | Banka kredisi referansı |
| `DATE_` | datetime |  | Tarih |
| `RATE` | float |  | Oran |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İlişkiler**

| Alan | Bağlandığı tablo (`LOGICALREF`) | Koşul |
|---|---|---|
| `BNACCREF` | [`LG_XXX_BANKACC`](#lg_xxx_bankacc) | * |
