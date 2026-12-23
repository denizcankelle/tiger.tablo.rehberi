# Common Mistakes

[← Home](../README.md) · [Türkçe](../../tiger/sik-yapilan-hatalar.md)

## 1. Counting canceled records

Canceled slips stay in the table. When you calculate totals, add the `CANCELLED = 0` condition to both the header and the line.

## 2. Not separating line types

Besides materials, `STLINE` and `ORFLINE` also hold discount, expense, promotion and service lines. Use `LINETYPE = 0` in material reports. On a service line `STOCKREF` points to a service card, not a material.

## 3. Leaving out the module number

`CLFLINE.SOURCEFREF` and `PAYTRANS.FICHEREF` point to a different table in each module. A join without a `MODULENR` condition returns unrelated records that happen to have the same number.

```sql
-- Correct: only account transactions that come from invoices
SELECT f.FICHENO, h.AMOUNT
FROM LG_001_01_CLFLINE h
JOIN LG_001_01_INVOICE f ON f.LOGICALREF = h.SOURCEFREF AND h.MODULENR = 4;
```

## 4. Adding the all-warehouses record again

In `STINVTOT`, `INVENNO = -1` is the total of all warehouses. If you sum without a warehouse condition, the stock comes out doubled.

## 5. Joining the invoice header to its lines and summing

When you join the header to the lines, `NETTOTAL` is repeated once per line.

```sql
-- Wrong: NETTOTAL is repeated on every line
SELECT SUM(f.NETTOTAL)
FROM LG_001_01_INVOICE f
JOIN LG_001_01_STLINE s ON s.INVOICEREF = f.LOGICALREF;

-- Correct
SELECT SUM(NETTOTAL)
FROM LG_001_01_INVOICE
WHERE TRCODE IN (7, 8, 9) AND CANCELLED = 0;
```

## 6. Not deducting returns

Returns are separate invoice types and their amounts are positive. For net sales, subtract returns (2, 3) from sales (`TRCODE` 7, 8, 9).

## 7. Ignoring the unit

`STLINE.AMOUNT` is in the unit selected on the line. To convert it to the main unit:

```sql
AMOUNT * UINFO2 / NULLIF(UINFO1, 0)
```

## 8. Forgetting the period

Tables that start with `LG_001_01_` hold only that period. In a report across years, add each period's table with `UNION ALL`. Take care not to count opening balance slips twice.

## 9. Missing the end date

Use a range that excludes the end, and write dates in the `'20260131'` format:

```sql
WHERE DATE_ >= '20260101' AND DATE_ < '20260201'
```

## 10. Writing directly to the database

When Tiger saves a slip, it also updates the total and link tables. Adding or changing records with SQL can corrupt the totals. Use Logo's own import tools to write data, and connect with a read-only user for queries.
