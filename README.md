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

## 📈 Dashboard

<img width="1248" height="701" alt="AP Invoice Analytics - Overview" src="https://github.com/user-attachments/assets/72cc38f4-7805-4fd1-935e-df02f65469c5" />
<img width="1255" height="704" alt="AP Invoice Analytics - Vendors" src="https://github.com/user-attachments/assets/0a74a91d-f71f-4bba-bf2a-65e9a9e86b1b" />

The Power BI dashboard provides interactive insights into:

* Payment performance (on-time vs late)
* Average processing time
* Blocking trends and root causes
* Vendor performance analysis
* PO vs Non-PO comparison

---

## 💡 Key Insights

* **Blocking is a significant operational problem:** 19.7% of all invoices (983 out of 5,000) are blocked, directly contributing to a 38.7-day average processing time and a 28.3% late payment rate.
* **Duplicate invoices are the #1 root cause of blocking:** ~350 cases of duplicate invoices, followed by wrong coding (~240), together account for over 60% of all blocked invoices — both are fixable upstream data quality issues.
* **Non-PO invoices carry higher risk:** Non-PO invoices represent 36.6% of total volume but account for a disproportionate share of blocked invoices, suggesting weaker controls compared to PO-backed transactions.
* **Finance is the primary approval bottleneck:** The Finance department averages ~7.5 days for approval — 67% longer than Procurement (~4.5 days) — making it the key delay driver in the invoice lifecycle.
* **A small group of vendors drives outsized blocking:** Facility Support SRL and CloudNet Systems rank highest in blocked invoice count; Facility Support SRL's block rate is especially notable given its relatively low invoice volume.

---

## 🚀 Business Recommendations

* **Mandate PO-based invoicing** where possible to reduce the 36.6% Non-PO share and improve upstream controls.
* **Introduce duplicate invoice detection** at point of entry to address the leading cause of blocking (~350 cases).
* **Review Finance approval workflows** to close the 67% gap with Procurement and reduce the 38.7-day average processing time.
* **Engage top blocked vendors** (Facility Support SRL, CloudNet Systems) with targeted guidance on invoicing standards to reduce recurring errors.
* **Standardize invoice data formats** to reduce wrong coding and PO mismatch errors, which together represent the second and third largest blocking categories.

---

## 📁 Project Structure

```
ap-invoice-analysis/
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── python/
│   └── ap_invoices_data_cleaning.ipynb
│
├── sql/
│   └── ap_invoices.sql
│
├── powerbi/
│   └── ap_invoices_dashboard.pbix
│
└── assets/
    └── dashboard.png
```

---

## 📌 Project Goal

This project demonstrates how data analysis can be used to bridge the gap between operations and business decision-making in a finance environment.

It showcases skills in:

* Data cleaning and preparation
* SQL-based analysis
* Business insight generation
* Data visualization
* Structured problem-solving
