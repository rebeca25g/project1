# Accounts Payable Invoice Analysis

This project analyzes Accounts Payable (AP) invoice data to identify inefficiencies in the invoice lifecycle, including delays in payments, invoice blocking, and process bottlenecks.

The objective is to provide data-driven insights that help improve operational efficiency, reduce late payments, and optimize the AP process.

---

## 🎯 Business Problem

The finance team is experiencing delays in invoice processing and a high volume of blocked invoices. There is limited visibility into the root causes of these issues.

This project aims to answer:

**How can the company optimize invoice processing and reduce payment delays by identifying key inefficiencies in the Accounts Payable process?**

---

## 📊 Dataset

The dataset simulates real-world Accounts Payable transactions and includes:

* Vendor details (name, category, country)
* Invoice attributes (amount, currency, payment terms)
* Invoice type (PO vs Non-PO)
* Invoice lifecycle dates (invoice, posting, due, payment)
* Blocking status and reasons
* Processing and approval times

---

## 🛠️ Tools & Technologies

* **Python (Pandas)** → Data cleaning and transformation
* **SQL** → Data analysis and business queries
* **Power BI** → Data visualization and dashboard creation
* **GitHub** → Project structure and version control

---

## 🔍 Analysis Focus

The analysis focuses on identifying inefficiencies in the AP process:

* On-time vs late payments
* Invoice processing time
* Impact of invoice blocking
* PO vs Non-PO performance differences
* Vendor contribution to delays
* Root causes of invoice blocking

---

## 💡 Key Insights

* Non-PO invoices show a higher likelihood of being blocked compared to PO invoices → Non-PO invoices (36.6% of total volume) account for a disproportionate share of blocked invoices, suggesting weaker upstream controls compared to PO-backed transactions.
* Blocked invoices significantly increase overall processing time → 19.7% of all invoices (983 out of 5,000) are currently blocked, directly contributing to the 38.7-day average processing time and driving the 28.3% late payment rate.
* Late payments are strongly linked to approval delays and blocking events → The Finance department has the longest average approval time at ~7.5 days — 67% longer than Procurement — making it the primary bottleneck in the invoice lifecycle.
* A small number of vendors contribute disproportionately to late payments → Facility Support SRL and CloudNet Systems are the top two vendors by blocked invoice count, with Facility Support SRL also ranking lowest in invoice volume — indicating a high block-to-volume ratio.
* Certain blocking reasons (e.g., wrong coding, price mismatch) are recurring process issues → Duplicate invoices are the leading cause of blocking (~350 cases), followed by wrong coding (~240) — together accounting for over 60% of all blocked invoices and pointing to fixable upstream data quality issues.

---

## 📈 Dashboard

The Power BI dashboard provides interactive insights into:

* Payment performance (on-time vs late)
* Average processing time
* Blocking trends and root causes
* Vendor performance analysis
* PO vs Non-PO comparison

<img width="1248" height="701" alt="Screenshot 2026-05-12 at 14 52 36" src="https://github.com/user-attachments/assets/72cc38f4-7805-4fd1-935e-df02f65469c5" />
<img width="1255" height="704" alt="Screenshot 2026-05-12 at 14 53 03" src="https://github.com/user-attachments/assets/0a74a91d-f71f-4bba-bf2a-65e9a9e86b1b" />


---

## 📁 Project Structure

```
ap-invoice-analysis/
│
├── data/
│   ├── raw/
│   ├── cleaned/
│
├── python/
│   ├── data_cleaning.py
│
├── sql/
│   ├── analysis.sql
│
├── powerbi/
│   ├── dashboard.pbix
│
├── report/
│   ├── invoice_analysis_report.pdf
│
└── assets/
    ├── dashboard.png
```

---

## 🚀 Business Recommendations

Based on the analysis, the following actions are recommended:

* Increase the use of PO-based invoicing to reduce errors and improve control
* Improve coding accuracy for Non-PO invoices to reduce blocking rates
* Streamline approval workflows to minimize processing delays
* Identify and manage vendors contributing to repeated delays
* Standardize invoice data formats to improve data quality and automation potential

---

## 📌 Project Goal

This project demonstrates how data analysis can be used to bridge the gap between operations and business decision-making in a finance environment.

It showcases skills in:

* Data cleaning and preparation
* SQL-based analysis
* Business insight generation
* Data visualization
* Structured problem-solving

---
