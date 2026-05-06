select * from ap_invoices


--Q1: What percentage of invoices are paid on time?
SELECT 
    on_time_payment,
    COUNT(*) AS invoice_count,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM ap_invoices
GROUP BY on_time_payment
ORDER BY on_time_payment;


--Q2: What are the main reason invoices get blocked?
SELECT 
    blocking_reason,
    COUNT(*) AS blocked_count
FROM ap_invoices
WHERE blocking_reason IS NOT NULL
GROUP BY blocking_reason
ORDER BY blocked_count DESC;


-- Q3: How does blocking impact processing time and payment delays?
SELECT 
    CASE 
        WHEN blocking_reason IS NOT NULL THEN 'Blocked'
        ELSE 'Not Blocked'
    END AS block_status,
    COUNT(*) AS total_invoices,
    AVG(processing_time_days) AS avg_processing_time,
    AVG(days_late) AS avg_days_late
FROM ap_invoices
GROUP BY 
    CASE 
        WHEN blocking_reason IS NOT NULL THEN 'Blocked'
        ELSE 'Not Blocked'
    END
ORDER BY block_status;

-- “Blocked invoices cannot be evaluated for processing efficiency because they lack completion 
-- data, but they represent X% of total invoices, indicating process disruption.”

--Q4: Do PO invoices perform better than non-PO invoices?
SELECT 
    invoice_type,
    COUNT(*) AS total_invoices
FROM ap_invoices
GROUP BY invoice_type
ORDER BY invoice_type;

SELECT 
    invoice_type,
    AVG(days_late) AS avg_days_late
FROM ap_invoices
GROUP BY invoice_type
ORDER BY invoice_type;

SELECT 
    invoice_type,
    on_time_payment,
    COUNT(*) AS invoice_count,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY invoice_type),
        2
    ) AS pct_within_type
FROM ap_invoices
WHERE on_time_payment IS NOT NULL
GROUP BY invoice_type, on_time_payment
ORDER BY invoice_type, on_time_payment;

-- Q5: Are non-PO invoices more likely to be blocked?
SELECT 
    invoice_type,
    COUNT(*) AS total_invoices,
    COUNT(blocking_reason) AS blocked_invoices,
    ROUND(100.0 * COUNT(blocking_reason) / COUNT(*), 2) AS blocked_rate_pct
FROM ap_invoices
GROUP BY invoice_type
ORDER BY invoice_type;

-- Q6: Where do the biggest delays occur: approval or processing?
SELECT 
    AVG(approval_time_days) AS avg_approval_time,
    AVG(processing_time_days) AS avg_processing_time
FROM ap_invoices;


-- Q7: What is the average time to process an invoice?
SELECT 
    AVG(processing_time_days) AS avg_processing_time_days
FROM ap_invoices;


-- Q8: Which supplier has the most blocked invoices?
SELECT 
    vendor_id,
    vendor_name,
    COUNT(*) AS blocked_invoice_count
FROM ap_invoices
WHERE blocking_reason IS NOT NULL
GROUP BY vendor_id, vendor_name
ORDER BY blocked_invoice_count DESC


-- Q9: Which supplier has the least blocked invoices? 
SELECT 
    vendor_id,
    vendor_name,
    COUNT(*) AS blocked_invoice_count
FROM ap_invoices
WHERE blocking_reason IS NOT NULL
GROUP BY vendor_id, vendor_name
ORDER BY blocked_invoice_count ASC
LIMIT 1;