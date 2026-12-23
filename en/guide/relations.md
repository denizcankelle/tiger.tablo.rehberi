# Table Relationships

[← Home](../README.md) · [Türkçe](../../tiger/iliski-semasi.md)

The field on the arrow points to the `LOGICALREF` field of the other table. Tiger usually does not define these links as foreign keys in the database; you build the joins in your query. Company and period prefixes are left out.

## Accounts, materials, invoices and orders

```mermaid
erDiagram
    CLCARD ||--o{ INVOICE : "CLIENTREF"
    CLCARD ||--o{ STFICHE : "CLIENTREF"
    CLCARD ||--o{ ORFICHE : "CLIENTREF"
    CLCARD ||--o{ CLFLINE : "CLIENTREF"
    INVOICE ||--o{ STFICHE : "INVOICEREF"
    INVOICE ||--o{ STLINE : "INVOICEREF"
    STFICHE ||--o{ STLINE : "STFICHEREF"
    ORFICHE ||--o{ ORFLINE : "ORDFICHEREF"
    ORFLINE ||--o{ STLINE : "ORDTRANSREF"
    ITEMS ||--o{ STLINE : "STOCKREF"
    ITEMS ||--o{ ORFLINE : "STOCKREF"
    ITEMS ||--o{ STINVTOT : "STOCKREF"
    UNITSETF ||--o{ ITEMS : "UNITSETREF"
    UNITSETF ||--o{ UNITSETL : "UNITSETREF"
    ITEMS ||--o{ PRCLIST : "CARDREF"
```

## Payments, checks/notes, cash desk and bank

```mermaid
erDiagram
    CLCARD ||--o{ PAYTRANS : "CARDREF"
    PAYPLANS ||--o{ PAYLINES : "PAYPLANREF"
    CSROLL ||--o{ CSTRANS : "ROLLREF"
    CSCARD ||--o{ CSTRANS : "CSREF"
    KSCARD ||--o{ KSLINES : "CARDREF"
    BNCARD ||--o{ BANKACC : "BANKREF"
    BNFICHE ||--o{ BNFLINE : "SOURCEFREF"
    BANKACC ||--o{ BNFLINE : "BNACCREF"
```

## General ledger

```mermaid
erDiagram
    EMFICHE ||--o{ EMFLINE : "ACCFICHEREF"
    EMUHACC ||--o{ EMFLINE : "ACCOUNTREF"
    EMCENTER ||--o{ EMFLINE : "CENTERREF"
    EMFICHE ||--o{ INVOICE : "ACCFICHEREF"
```

## Join conditions

| Link | Condition |
|---|---|
| Invoice → line | `s.INVOICEREF = f.LOGICALREF` |
| Delivery note/slip → line | `s.STFICHEREF = i.LOGICALREF` |
| Order → line | `l.ORDFICHEREF = o.LOGICALREF` |
| Line → material | `i.LOGICALREF = s.STOCKREF AND s.LINETYPE IN (0, 1, 5, 6, 7, 9, 10)` |
| Line → service card | `h.LOGICALREF = s.STOCKREF AND s.LINETYPE = 4` |
| Account transaction → invoice | `f.LOGICALREF = h.SOURCEFREF AND h.MODULENR = 4` |
| Account transaction → account slip | `c.LOGICALREF = h.SOURCEFREF AND h.MODULENR = 5` |
| Payment transaction → invoice | `f.LOGICALREF = p.FICHEREF AND p.MODULENR = 4` |

Fields such as `SOURCEFREF` and `FICHEREF` point to different tables depending on `MODULENR` ([why it matters](common-mistakes.md)).
