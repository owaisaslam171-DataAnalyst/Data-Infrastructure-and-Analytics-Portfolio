# Corporate Data Cleaning & Schema Normalization Pipeline

## 📊 Project Objective
This project demonstrates the end-to-end transformation of a highly unstructured corporate sales dataset originally stored in a fragmented Excel workbook. The raw data contained duplicate rows, missing primary keys, inconsistent date formatting strings, and unmasked currency fields.

## 🛠️ Ingestion & Transformation Engineering Steps
1. **Schema Initialization:** Engineered a target PostgreSQL database schema with rigid column constraints and data-type safety boundaries.
2. **String Standardization:** Applied `TRIM()`, `LOWER()`, and positional parsing filters to normalize inconsistent user-input text strings.
3. **Data Type Correction:** Converted text-based timestamp fields into true system date formats using localized `TO_DATE()` masks.
4. **Currency Masking:** Stripped away localized formatting characters (`$`, commas) using string replacement arrays, casting raw text streams into true numeric dimensions (`::NUMERIC`) for aggregate analysis.
5. **Deduplication Matrix:** Cleared duplicate transactional records using CTE row-number partitioning models to protect storage integrity.

## 📁 Delivered Assets
*   **Cleaned Spreadsheet Deliverable:** Optimized, standardized `.xlsx` matrix ready for executive BI dashboard consumption.
*   **Production Query Script:** Fully annotated, production-grade `.sql` cleaning pipeline file.
