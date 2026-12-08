-- 1. 查看前 10 条发票记录，确认发票编号、日期、账单国家和金额。
SELECT
    InvoiceId,
    InvoiceDate,
    BillingCountry,
    Total
FROM Invoice
ORDER BY InvoiceId
LIMIT 10;

-- 2. 按月份汇总订单数、销售额和客单价，用于绘制月度销售趋势图。
SELECT
    strftime('%Y-%m', InvoiceDate) AS month,
    COUNT(*) AS orders,
    ROUND(SUM(Total), 2) AS revenue,
    ROUND(AVG(Total), 2) AS avg_order_value
FROM Invoice
GROUP BY strftime('%Y-%m', InvoiceDate)
ORDER BY month;

-- 3. 按月份和账单国家汇总 2024 年 4 月及 5 月的订单数和销售额，用于在 Excel 中计算两月差额。
SELECT
    strftime('%Y-%m', InvoiceDate) AS month,
    BillingCountry AS country,
    COUNT(*) AS orders,
    ROUND(SUM(Total), 2) AS revenue
FROM Invoice
WHERE strftime('%Y-%m', InvoiceDate) IN ('2024-04', '2024-05')
GROUP BY strftime('%Y-%m', InvoiceDate), BillingCountry
ORDER BY month, country;
