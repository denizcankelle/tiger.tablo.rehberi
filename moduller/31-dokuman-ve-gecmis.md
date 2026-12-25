# Doküman, Geçmiş ve Tasarım Modülü

[← Ana sayfa](../README.md) · 32 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_XX_FOLDER`](#lg_xxx_xx_folder) | Fiş ve kayıtlara bağlı doküman katalogları | 3 |
| [`LG_XXX_XX_PERDOC`](#lg_xxx_xx_perdoc) | Dönem dokümanları (ör. malzeme resmi) | 6 |
| [`LG_XXX_FIRMDOC`](#lg_xxx_firmdoc) | Firma dokümanları | 6 |
| [`LG_FIRMDOC`](#lg_firmdoc) | Firmalar için ortak dokümanlar * | 6 |
| [`LG_XXX_RELATEDDOCS`](#lg_xxx_relateddocs) | Akreditife bağlı belgeler | 6 |
| [`LG_XXX_XX_FICHEOBJECT`](#lg_xxx_xx_ficheobject) | Fişe bağlı nesneler * | 5 |
| [`LG_XXX_XX_DOCPRINT`](#lg_xxx_xx_docprint) | Belge yazdırma kayıtları * | 18 |
| [`LG_XXX_XX_DOCSCHEMA`](#lg_xxx_xx_docschema) | Belge aktarım şemaları * | 13 |
| [`LG_XXX_XX_DOCSELLIST`](#lg_xxx_xx_docsellist) | Belge seçim listeleri * | 8 |
| [`LG_XXX_XX_LABELS`](#lg_xxx_xx_labels) | Kayıt etiketleri * | 17 |
| [`LG_HISTORY`](#lg_history) | Kayıt değişiklik geçmişi (ortak) | 12 |
| [`LG_XXX_HISTORY`](#lg_xxx_history) | Kayıt değişiklik geçmişi (firma bazında) | 12 |
| [`LG_XXX_XX_HISTORY`](#lg_xxx_xx_history) | Kayıt değişiklik geçmişi (dönem bazında) | 12 |
| [`LG_XXX_CHANGELOG`](#lg_xxx_changelog) | Kayıt değişiklik logları | 11 |
| [`LG_XXX_XX_DATAEXCHHISTORY`](#lg_xxx_xx_dataexchhistory) | Veri alışverişi geçmişi | 18 |
| [`LG_XXX_LOGREP`](#lg_xxx_logrep) | İzleme (log) kayıtları | 9 |
| [`LG_XXX_XX_PROCESSLOG`](#lg_xxx_xx_processlog) | İşlem logları * | 10 |
| [`LG_XXX_XX_EXTRAINFO`](#lg_xxx_xx_extrainfo) | Ek bilgi kayıtları * | 34 |
| [`LG_XXX_DEFNFLDSCARDV`](#lg_xxx_defnfldscardv) | Kartların tanımlı (ek) alan değerleri | 108 |
| [`LG_XXX_XX_DEFNFLDSTRANV`](#lg_xxx_xx_defnfldstranv) | Fişlerin tanımlı (ek) alan değerleri | 108 |
| [`L_DEFNFLDSD`](#l_defnfldsd) | Tanımlı (ek) alan tanımları | 13 |
| [`L_MANDFLDS`](#l_mandflds) | Zorunlu alan tanımları | 112 |
| [`LG_XXX_PRINTLIMITS`](#lg_xxx_printlimits) | Yazdırma sınırları * | 4 |
| [`LG_XXX_MSGTEMPLATE`](#lg_xxx_msgtemplate) | Mesaj şablonları | 5 |
| [`LG_XXX_NMMSGTEMPLATE`](#lg_xxx_nmmsgtemplate) | Bildirim mesajı şablonları * | 24 |
| [`LG_XXX_DISTLIST`](#lg_xxx_distlist) | Dağıtım (e-posta) listeleri * | 5 |
| [`LG_XXX_RECKEEPING`](#lg_xxx_reckeeping) | Kayıt saklama gereksinimleri (firma bazında) * | 31 |
| [`LG_XXX_XX_RECKEEPING`](#lg_xxx_xx_reckeeping) | Kayıt saklama gereksinimleri (dönem bazında) * | 31 |
| [`LG_XXX_DIVAMAIN`](#lg_xxx_divamain) | DİVA aktarım kayıtları (firma bazında) * | 4 |
| [`LG_XXX_XX_DIVATRANS`](#lg_xxx_xx_divatrans) | DİVA aktarım kayıtları (dönem bazında) * | 4 |
| [`L_LDOCFOLD`](#l_ldocfold) | Belge klasörleri * | 2 |
| [`L_LDOCITEM`](#l_ldocitem) | Klasörlerdeki belgeler * | 6 |

## LG_XXX_XX_FOLDER

Fiş ve kayıtlara bağlı doküman katalogları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `LINETYPE` | smallint |  | Satır Tipi |
| `FPATH` | varchar | 201 | Dosya yolu |

**İndeksler:** `LINETYPE`


## LG_XXX_XX_PERDOC

Dönem dokümanları (ör. malzeme resmi)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Fiziksel Adres |
| `INFOTYP` | smallint |  | İç kullanım |
| `INFOREF` | int |  | İç kullanım |
| `DOCTYP` | int |  | İç kullanım |
| `DOCNR` | int |  | İç kullanım |
| `LDATA` | image |  | İç kullanım |

**İndeksler:** `LREF` + `INFOTYP` + `INFOREF` + `DOCTYP` + `DOCNR`; `LREF`


## LG_XXX_FIRMDOC

Firma dokümanları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LREF` | int |  | Fiziksel adres |
| `INFOTYP` | smallint |  | İç kullanım |
| `INFOREF` | int |  | İç kullanım |
| `DOCTYP` | int |  | İç kullanım |
| `DOCNR` | int |  | İç kullanım |
| `LDATA` | image |  | İç kullanım |

**İndeksler:** `INFOTYP` + `INFOREF` + `DOCTYP` + `DOCNR` + `LREF`; `LREF`


## LG_FIRMDOC

Firmalar için ortak dokümanlar *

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


## LG_XXX_RELATEDDOCS

Akreditife bağlı belgeler

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOCCODE` | varchar |  | Belge kodu |
| `DOCDEF` | varchar |  | Belge açıklaması |
| `CRELETTERREF` | int |  | Akreditif referansı |
| `ORIGINALCNT` | smallint |  | Asıl nüsha sayısı * |
| `COPYCNT` | smallint |  | Kopya sayısı * |


## LG_XXX_XX_FICHEOBJECT

Fişe bağlı nesneler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FICHEREF` | int |  | Fiş referansı |
| `FICHETYPE` | smallint |  | Fiş Türü |
| `OBJECTTYPE` | smallint |  | Nesne türü |
| `LDATA` | image |  | İkili veri içeriği |


## LG_XXX_XX_DOCPRINT

Belge yazdırma kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOCTYPE` | smallint |  | Belge türü |
| `DOCREF` | int |  | Belge referansı |
| `STATUS` | smallint |  | Durum |
| `TERMCODE` | varchar |  | Terminal kodu * |
| `DESIGNTITLE` | varchar |  | Tasarım başlığı * |
| `PRINTERCODE` | varchar |  | Yazıcı kodu |
| `PRINTCNT` | smallint |  | Yazdırma sayısı |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `DOCTYPE` + `DOCREF`; `TERMCODE`


## LG_XXX_XX_DOCSCHEMA

Belge aktarım şemaları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `HEADERREF` | int |  | Başlık referansı |
| `DOCGROUP` | smallint |  | Belge grubu * |
| `XMLOPTYPE` | smallint |  | XML işlem türü * |
| `DOCTYPE` | smallint |  | Belge türü |
| `DOCTRCODE` | smallint |  | Belge hareket türü |
| `DOCPLUGID` | smallint |  | Belge eklenti kimliği * |
| `STRGHDOC` | smallint |  | Düz aktarım: belge * |
| `STRGHTR` | smallint |  | Düz aktarım: hareket * |
| `STRGHPLUGID` | smallint |  | Düz aktarım: eklenti kimliği * |
| `CROSSDOC` | smallint |  | Çapraz aktarım: belge * |
| `CROSSTR` | smallint |  | Çapraz aktarım: hareket * |
| `CROSSPLUGID` | smallint |  | Çapraz aktarım: eklenti kimliği * |

**İndeksler:** `XMLOPTYPE` + `DOCTYPE` + `DOCTRCODE`; `DOCGROUP`


## LG_XXX_XX_DOCSELLIST

Belge seçim listeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOCGROUP` | smallint |  | Belge grubu * |
| `XMLOPTYPE` | smallint |  | XML işlem türü * |
| `DOCTYPE` | smallint |  | Belge türü |
| `TRCODE` | smallint |  | Hareket türü |
| `SELDOC` | smallint |  | Seçilen belge * |
| `SELTR` | smallint |  | Seçilen hareket * |
| `CROSS_` | smallint |  | Çapraz aktarım * |

**İndeksler:** `DOCTYPE` + `TRCODE`


## LG_XXX_XX_LABELS

Kayıt etiketleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `LABELNAME` | varchar |  | Etiket adı |
| `LABELDEF` | varchar |  | Etiket açıklaması |
| `LINENR` | smallint |  | Satır numarası |
| `RECORDTYPE` | smallint |  | Kayıt türü |
| `RECORDREF` | int |  | Kayıt referansı |
| `USERTYPE` | smallint |  | Kullanıcı türü * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`


## LG_HISTORY

Kayıt değişiklik geçmişi (ortak)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TABLEID` | int |  | Tablo kimliği * |
| `DATAREF` | int |  | Kaydın referansı * |
| `MODIFIEDBY` | smallint |  | Değiştiren kullanıcı * |
| `MODIFIEDDATE` | datetime |  | Değiştirilme tarihi * |
| `MODIFIEDHOUR` | smallint |  | Değiştirilme saati * |
| `MODIFIEDMIN` | smallint |  | Değiştirilme dakikası * |
| `MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi * |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `MODIFTXT` | varchar |  | Değişiklik içeriği * |
| `DATAGUID` | varchar |  | Kaydın GUID değeri * |
| `STATUS` | smallint |  | Durum |

**İndeksler:** `TABLEID` + `DATAREF` + `LOGICALREF`; `MODIFIEDDATE` + `MODIFIEDHOUR` + `MODIFIEDMIN` + `MODIFIEDSEC`; `DATAGUID`


## LG_XXX_HISTORY

Kayıt değişiklik geçmişi (firma bazında)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TABLEID` | int |  | Tablo kimliği * |
| `DATAREF` | int |  | Kaydın referansı * |
| `MODIFIEDBY` | smallint |  | Değiştiren kullanıcı |
| `MODIFIEDDATE` | datetime |  | Değiştirilme tarihi |
| `MODIFIEDHOUR` | smallint |  | Değiştirilme saati |
| `MODIFIEDMIN` | smallint |  | Değiştirilme dakikası |
| `MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `MODIFTXT` | varchar |  | Değişiklik içeriği |
| `DATAGUID` | varchar |  | Kaydın GUID değeri * |
| `STATUS` | smallint |  | Durum |

**İndeksler:** `TABLEID` + `DATAREF` + `LOGICALREF`; `MODIFIEDDATE` + `MODIFIEDHOUR` + `MODIFIEDMIN` + `MODIFIEDSEC`; `DATAGUID`


## LG_XXX_XX_HISTORY

Kayıt değişiklik geçmişi (dönem bazında)

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TABLEID` | int |  | Tablo kimliği * |
| `DATAREF` | int |  | Kaydın referansı * |
| `MODIFIEDBY` | smallint |  | Değiştiren kullanıcı |
| `MODIFIEDDATE` | datetime |  | Değiştirilme tarihi |
| `MODIFIEDHOUR` | smallint |  | Değiştirilme saati |
| `MODIFIEDMIN` | smallint |  | Değiştirilme dakikası |
| `MODIFIEDSEC` | smallint |  | Değiştirilme saniyesi |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `MODIFTXT` | varchar |  | Değişiklik içeriği |
| `DATAGUID` | varchar |  | Kaydın GUID değeri * |
| `STATUS` | smallint |  | Durum |

**İndeksler:** `TABLEID` + `DATAREF` + `LOGICALREF`; `MODIFIEDDATE` + `MODIFIEDHOUR` + `MODIFIEDMIN` + `MODIFIEDSEC`; `DATAGUID`


## LG_XXX_CHANGELOG

Kayıt değişiklik logları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `RECORDREF` | int |  | Kayıt referansı |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `OPERATION` | smallint |  | İşlem * |
| `FORMID` | smallint |  | Form kimliği |
| `DESCRIPTION` | varchar |  | Açıklama |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `PERIOD` | smallint |  | Periyot |
| `MODULETYPE` | smallint |  | Modül türü |
| `LDATA` | image |  | İkili veri içeriği |

**İndeksler:** `DATE_`; `RECORDREF` + `MODULETYPE`


## LG_XXX_XX_DATAEXCHHISTORY

Veri alışverişi geçmişi

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `DOCTYPE` | smallint |  | Belge türü |
| `DOCREF` | int |  | Belge referansı |
| `LOGOID` | varchar |  | Logo ID |
| `SAVETYPE` | smallint |  | Kaydetme türü |
| `OPTYPE` | smallint |  | 0: Ekleme 1: Güncelleme 2: Silme |
| `TRANSID` | varchar |  | Özel ID |
| `TRANSTYPE` | smallint |  | Hareket türü |
| `CREATEDDATE` | datetime |  | Oluşturulma Tarihi |
| `CREATEDTIME` | int |  | Oluşturulma Zamanı |
| `DESCRIPTION` | varchar |  | Açıklama |
| `AUTOPACKREF` | int |  | Otomatik paket referansı * |
| `DOCMODDATE` | datetime |  | Doküman değiştirilme tarihi |
| `DOCMODHOUR` | smallint |  | Doküman değiştirilme saati |
| `DOCMODMIN` | smallint |  | Doküman değiştirilme dakikası |
| `DOCMODSEC` | smallint |  | Doküman değiştirilme saniyesi |
| `RECVPACKID` | varchar |  | Alınan paket kimliği * |
| `DOCDATE` | datetime |  | Belge tarihi |

**İndeksler:** `DOCTYPE` + `DOCREF`; `TRANSTYPE` + `DOCREF`


## LG_XXX_LOGREP

İzleme (log) kayıtları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `LOGTYPE` | smallint |  | İzleme Türü |
| `LINENR` | int |  | Satır Numarası |
| `LINETYPE` | smallint |  | Log satır türü (0: Açıklama; 1: Geçerli hareket; 2: Hatalı hareket) |
| `LINEEXP` | varchar | 121 | Satır Açıklaması |
| `MSGNUM1` | int |  | Mesaj Numarası 1 |
| `MSGNUM2` | int |  | Mesaj Numarası 2 |
| `SESSIONCODE` | varchar | 61 | Oturum kodu |
| `LINEEXPLAIN2` | varchar | 201 | Satır açıklaması 2 |

**İndeksler:** `LOGTYPE` + `LINENR`


## LG_XXX_XX_PROCESSLOG

İşlem logları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CURRENTDATE` | datetime |  | İşlem tarihi * |
| `CURRENTTIME` | int |  | İşlem saati * |
| `DATATYPE` | smallint |  | Veri türü |
| `GENEXP` | smallint |  | Genel açıklama * |
| `ACTION_` | smallint |  | İşlem * |
| `MAINDOC` | smallint |  | Ana belge * |
| `MAINREF` | int |  | Ana kayıt referansı * |
| `MESSSAGESTR` | varchar |  | Mesaj metni |
| `DETAILSTR` | varchar |  | Detay metni |


## LG_XXX_XX_EXTRAINFO

Ek bilgi kayıtları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `WSNR` | smallint |  | İş istasyonu/bilgisayar numarası * |
| `TYP` | smallint |  | Tür |
| `CODE` | varchar |  | Kod |
| `DESCRIPTION` | varchar |  | Açıklama |
| `USERNR` | smallint |  | Kullanıcı numarası |
| `USERNAME` | varchar |  | Kullanıcı adı |
| `DATE_` | datetime |  | Tarih |
| `TIME_` | int |  | Zaman |
| `VAR_INT1` … `VAR_INT10` | int |  | Tamsayı değişken * (10 alan) |
| `VAR_STR1` … `VAR_STR10` | varchar |  | Metin değişken * (10 alan) |
| `DAT_STR1` | varchar |  | Tarih değişkeni 1 * |
| `DAT_STR2` | varchar |  | Tarih değişkeni 2 * |
| `DAT_STR3` | varchar |  | Tarih değişkeni 3 * |
| `DAT_STR4` | varchar |  | Tarih değişkeni 4 * |
| `LDATA` | image |  | İkili veri içeriği |


## LG_XXX_DEFNFLDSCARDV

Kartların tanımlı (ek) alan değerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MODULENR` | smallint |  | Modül Numarası (4: Fatura; 5: Cari Hesap; 6: Malzeme) |
| `LEVEL_` | smallint |  | Seviye (0: Ana Kayıt; 1: Satır) |
| `PARENTREF` | int |  | Modül Numarası referansı |
| `OWNERREF` | int |  | Malzeme Hareketleri referansı |
| `TEXTFLDS1` | varchar | 51 | Kullanıcı tanımlı alan 1 (text) |
| `TEXTFLDS2` | varchar | 51 | Kullanıcı tanımlı alan 2 (text) |
| `TEXTFLDS3` | varchar | 51 | Kullanıcı tanımlı alan 3 (text) |
| `TEXTFLDS4` | varchar | 51 | Kullanıcı tanımlı alan 4 (text) |
| `TEXTFLDS5` | varchar | 51 | Kullanıcı tanımlı alan 5 (text) |
| `TEXTFLDS6` | varchar | 51 | Kullanıcı tanımlı alan 6 (text) |
| `TEXTFLDS7` | varchar | 51 | Kullanıcı tanımlı alan 7 (text) |
| `TEXTFLDS8` | varchar | 51 | Kullanıcı tanımlı alan 8 (text) |
| `TEXTFLDS9` | varchar | 51 | Kullanıcı tanımlı alan 9 (text) |
| `TEXTFLDS10` | varchar | 51 | Kullanıcı tanımlı alan 10 (text) |
| `TEXTFLDS11` | varchar | 51 | Kullanıcı tanımlı alan 11 (text) |
| `TEXTFLDS12` | varchar | 51 | Kullanıcı tanımlı alan 12 (text) |
| `TEXTFLDS13` | varchar | 51 | Kullanıcı tanımlı alan 13 (text) |
| `TEXTFLDS14` | varchar | 51 | Kullanıcı tanımlı alan 14 (text) |
| `TEXTFLDS15` | varchar | 51 | Kullanıcı tanımlı alan 15 (text) |
| `TEXTFLDS16` | varchar | 51 | Kullanıcı tanımlı alan 16 (text) |
| `TEXTFLDS17` | varchar | 51 | Kullanıcı tanımlı alan 17 (text) |
| `TEXTFLDS18` | varchar | 51 | Kullanıcı tanımlı alan 18 (text) |
| `TEXTFLDS19` | varchar | 51 | Kullanıcı tanımlı alan 19 (text) |
| `TEXTFLDS20` | varchar | 51 | Kullanıcı tanımlı alan 20 (text) |
| `TEXTFLDS21` | varchar | 51 | Kullanıcı tanımlı alan 21 (text) |
| `TEXTFLDS22` | varchar | 51 | Kullanıcı tanımlı alan 22 (text) |
| `TEXTFLDS23` | varchar | 51 | Kullanıcı tanımlı alan 23 (text) |
| `TEXTFLDS24` | varchar | 51 | Kullanıcı tanımlı alan 24 (text) |
| `TEXTFLDS25` | varchar | 51 | Kullanıcı tanımlı alan 25 (text) |
| `TEXTFLDS26` | varchar | 51 | Kullanıcı tanımlı alan 26 (text) |
| `TEXTFLDS27` | varchar | 51 | Kullanıcı tanımlı alan 27 (text) |
| `TEXTFLDS28` | varchar | 51 | Kullanıcı tanımlı alan 28 (text) |
| `TEXTFLDS29` | varchar | 51 | Kullanıcı tanımlı alan 29 (text) |
| `TEXTFLDS30` | varchar | 51 | Kullanıcı tanımlı alan 30 (text) |
| `TEXTFLDS31` | varchar | 51 | Kullanıcı tanımlı alan 31 (text) |
| `TEXTFLDS32` | varchar | 51 | Kullanıcı tanımlı alan 32 (text) |
| `TEXTFLDS33` … `TEXTFLDS43` | varchar | 51 | Kullanıcı tanımlı alan (11 alan) |
| `TEXTFLDS44` | varchar | 51 | Kullanıcı tanımlı alan 44 (text) |
| `TEXTFLDS45` | varchar | 51 | Kullanıcı tanımlı alan 45 (text) |
| `TEXTFLDS46` | varchar | 51 | Kullanıcı tanımlı alan 46 (text) |
| `TEXTFLDS47` | varchar | 51 | Kullanıcı tanımlı alan 47 (text) |
| `TEXTFLDS48` | varchar | 51 | Kullanıcı tanımlı alan 48 (text) |
| `TEXTFLDS49` | varchar | 51 | Kullanıcı tanımlı alan 49 (text) |
| `TEXTFLDS50` | varchar | 51 | Kullanıcı tanımlı alan 50 (text) |
| `NUMFLDS1` … `NUMFLDS50` | float |  | Kullanıcı tanımlı alan (numerik) (50 alan) |

Sistem alanları: `RECSTATUS`, `SITEID`, `ORGLOGICREF`

**İndeksler:** `MODULENR` + `LEVEL_` + `PARENTREF` + `OWNERREF`


## LG_XXX_XX_DEFNFLDSTRANV

Fişlerin tanımlı (ek) alan değerleri

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MODULENR` | smallint |  | Modül Numarası (4: Fatura; 5: Cari Hesap; 6: Malzeme) |
| `LEVEL_` | smallint |  | Seviye |
| `PARENTREF` | int |  | Modül Numarası referansı |
| `OWNERREF` | int |  | Malzeme Hareketi referansı |
| `TEXTFLDS1` … `TEXTFLDS50` | varchar | 51 | Kullanıcı tanımlı alan (text) (50 alan) |
| `NUMFLDS1` … `NUMFLDS50` | float |  | Kullanıcı tanımlı alan (numerik) (50 alan) |

Sistem alanları: `RECSTATUS`, `SITEID`, `ORGLOGICREF`

**İndeksler:** `MODULENR` + `LEVEL_` + `PARENTREF` + `OWNERREF`


## L_DEFNFLDSD

Tanımlı (ek) alan tanımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MODULENR` | smallint |  | Modül numarası |
| `LEVEL_` | smallint |  | Seviye |
| `NR` | smallint |  | Numara |
| `TYP` | smallint |  | Tür |
| `CAPTION` | varchar |  | Başlık |
| `FIRMSTRG1` … `FIRMSTRG5` | varchar |  | Firma listesi * (5 alan) |
| `FIRMSTRCAP` | varchar |  | Firma listesi başlığı * |
| `LINEINFO` | varchar |  | Satır bilgisi * |

**İndeksler:** `MODULENR` + `LEVEL_` + `NR`


## L_MANDFLDS

Zorunlu alan tanımları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MODULENR` | smallint |  | Modül numarası |
| `LEVEL_` | smallint |  | Seviye |
| `NR` | smallint |  | Numara |
| `CAPTION` | varchar |  | Başlık |
| `MANDATORY` | smallint |  | Zorunlu * |
| `DOCTYPE1` … `DOCTYPE25` | smallint |  | Belge türü (25 alan) |
| `TRNTYPE1` … `TRNTYPE25` | smallint |  | Hareket türü * (25 alan) |
| `FIRMNR` | smallint |  | Firma Numarası |
| `FRMSTRG1` … `FRMSTRG5` | varchar |  | Firma listesi * (5 alan) |
| `FRMSTRCAP` | varchar |  | Firma listesi başlığı * |
| `LINEINFO` | varchar |  | Satır bilgisi * |
| `MANDMINLEN` | smallint |  | Asgari uzunluk * |
| `MANDMAXLEN` | smallint |  | Azami uzunluk * |
| `MANDVALUETYPE` | smallint |  | Değer türü * |
| `EINVOICETYPE1` … `EINVOICETYPE10` | smallint |  | e-Fatura türü (10 alan) |
| `EDESPATCHTYPE1` … `EDESPATCHTYPE10` | smallint |  | e-İrsaliye türü (10 alan) |
| `ITEMTYPE1` … `ITEMTYPE25` | smallint |  | Malzeme türü * (25 alan) |

**İndeksler:** `MODULENR`; `MODULENR` + `LEVEL_` + `NR`


## LG_XXX_PRINTLIMITS

Yazdırma sınırları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `FORMID` | int |  | Form kimliği |
| `PRNLIMIT` | smallint |  | Yazdırma sınırı |
| `TYP` | smallint |  | Tür |


## LG_XXX_MSGTEMPLATE

Mesaj şablonları

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `MSGTYPE` | smallint |  | Mesaj türü |
| `CODE` | varchar |  | Kod |
| `NAME` | varchar |  | Ad/açıklama |
| `MSGTEXT` | varchar |  | Mesaj metni |

**İndeksler:** `MSGTYPE` + `CODE`


## LG_XXX_NMMSGTEMPLATE

Bildirim mesajı şablonları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `CODE` | varchar |  | Kod |
| `DEFINITION_` | varchar |  | Açıklama |
| `ACTIVE` | smallint |  | Kullanım durumu (0: kullanımda, 1: kullanım dışı) |
| `SPECODE` | varchar |  | Özel Kod |
| `CYPHCODE` | varchar |  | Yetki Kodu |
| `MODULE_` | smallint |  | Modül |
| `PROCTYPE` | smallint |  | İşlem türü |
| `SUBJECT` | varchar |  | Konu |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) |
| `LDATA` | image |  | İkili veri içeriği |

Sistem alanları: `SITEID`, `RECSTATUS`, `ORGLOGICREF`, `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`

**İndeksler:** `CODE`; `DEFINITION_`; `ACTIVE` + `CODE`; `ACTIVE` + `DEFINITION_`


## LG_XXX_DISTLIST

Dağıtım (e-posta) listeleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `TSUSERNR` | smallint |  | Kullanıcı numarası * |
| `TSNAME` | varchar |  | Ad * |
| `TSLOGOADR` | varchar |  | Logo adresi * |
| `TSMAILADR` | varchar |  | E-posta adresi * |


## LG_XXX_RECKEEPING

Kayıt saklama gereksinimleri (firma bazında) *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `PURCHCREXML` | smallint |  | Satınalma kaydı: XML oluştur * |
| `PURCHCREEXCEL` | smallint |  | Satınalma kaydı: Excel oluştur * |
| `PURCHCREXPRL` | smallint |  | Satınalma kaydı: XPRL oluştur * |
| `SALESCREXML` | smallint |  | Satış kaydı: XML oluştur * |
| `SALESCREEXCEL` | smallint |  | Satış kaydı: Excel oluştur * |
| `SALESCREXPRL` | smallint |  | Satış kaydı: XPRL oluştur * |
| `IMPORTCREXML` | smallint |  | İthalat kaydı: XML oluştur * |
| `IMPORTCREEXCEL` | smallint |  | İthalat kaydı: Excel oluştur * |
| `IMPORTCREXPRL` | smallint |  | İthalat kaydı: XPRL oluştur * |
| `EXPORTCREXML` | smallint |  | İhracat kaydı: XML oluştur * |
| `EXPORTCREEXCEL` | smallint |  | İhracat kaydı: Excel oluştur * |
| `EXPORTCREXPRL` | smallint |  | İhracat kaydı: XPRL oluştur * |
| `PRODUCECREXML` | smallint |  | Üretim kaydı: XML oluştur * |
| `PRODUCECREEXCEL` | smallint |  | Üretim kaydı: Excel oluştur * |
| `PRODUCECREXPRL` | smallint |  | Üretim kaydı: XPRL oluştur * |
| `STOCKCREXML` | smallint |  | Stok kaydı: XML oluştur * |
| `STOCKCREEXCEL` | smallint |  | Stok kaydı: Excel oluştur * |
| `STOCKCREXPRL` | smallint |  | Stok kaydı: XPRL oluştur * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`


## LG_XXX_XX_RECKEEPING

Kayıt saklama gereksinimleri (dönem bazında) *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `BEGDATE` | datetime |  | Başlangıç tarihi |
| `ENDDATE` | datetime |  | Bitiş Tarihi |
| `PURCHCREXML` | smallint |  | Satınalma kaydı: XML oluştur * |
| `PURCHCREEXCEL` | smallint |  | Satınalma kaydı: Excel oluştur * |
| `PURCHCREXPRL` | smallint |  | Satınalma kaydı: XPRL oluştur * |
| `SALESCREXML` | smallint |  | Satış kaydı: XML oluştur * |
| `SALESCREEXCEL` | smallint |  | Satış kaydı: Excel oluştur * |
| `SALESCREXPRL` | smallint |  | Satış kaydı: XPRL oluştur * |
| `IMPORTCREXML` | smallint |  | İthalat kaydı: XML oluştur * |
| `IMPORTCREEXCEL` | smallint |  | İthalat kaydı: Excel oluştur * |
| `IMPORTCREXPRL` | smallint |  | İthalat kaydı: XPRL oluştur * |
| `EXPORTCREXML` | smallint |  | İhracat kaydı: XML oluştur * |
| `EXPORTCREEXCEL` | smallint |  | İhracat kaydı: Excel oluştur * |
| `EXPORTCREXPRL` | smallint |  | İhracat kaydı: XPRL oluştur * |
| `PRODUCECREXML` | smallint |  | Üretim kaydı: XML oluştur * |
| `PRODUCECREEXCEL` | smallint |  | Üretim kaydı: Excel oluştur * |
| `PRODUCECREXPRL` | smallint |  | Üretim kaydı: XPRL oluştur * |
| `STOCKCREXML` | smallint |  | Stok kaydı: XML oluştur * |
| `STOCKCREEXCEL` | smallint |  | Stok kaydı: Excel oluştur * |
| `STOCKCREXPRL` | smallint |  | Stok kaydı: XPRL oluştur * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`


## LG_XXX_DIVAMAIN

DİVA aktarım kayıtları (firma bazında) *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ENTITYTPYE` | smallint |  | Kayıt türü * |
| `EXPORTDATETIME` | varchar |  | Dışa aktarma zamanı * |
| `IMPORTDATETIME` | varchar |  | İçe aktarma zamanı * |


## LG_XXX_XX_DIVATRANS

DİVA aktarım kayıtları (dönem bazında) *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası |
| `ENTITYTPYE` | smallint |  | Kayıt türü * |
| `EXPORTDATETIME` | varchar |  | Dışa aktarma zamanı * |
| `IMPORTDATETIME` | varchar |  | İçe aktarma zamanı * |


## L_LDOCFOLD

Belge klasörleri *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası (birincil anahtar) |
| `FOLDERNAME` | varchar | 101 | Klasör adı |


## L_LDOCITEM

Klasörlerdeki belgeler *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası (birincil anahtar) |
| `FOLDERID` | int |  | Klasör numarası |
| `DOCUMENTNAME` | varchar | 101 | Belge adı |
| `DOCUMENTDESC` | varchar | 101 | Belge açıklaması |
| `DOCUMENTTYPE` | varchar | 21 | Belge türü |
| `LDATA` | image |  | İkili veri içeriği |
