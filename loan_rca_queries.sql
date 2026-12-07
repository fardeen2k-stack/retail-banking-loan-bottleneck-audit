-- Retail Banking Loan TAT & Bottleneck Audit (SQL Root Cause Analysis)

-- Query 1
SELECT 
    COUNT(*) AS Total_Applications,
    ROUND(AVG(Total_TAT_Hrs), 2) AS Avg_Total_TAT_Hrs,
    ROUND(100.0 * SUM(SLA_Breached) / COUNT(*), 2) AS SLA_Breach_Rate_Pct,
    ROUND(SUM(CASE WHEN Application_Status = 'Dropped by Customer' THEN Loan_Amount_AED ELSE 0 END) / 1000000.0, 2) AS Lost_Loan_Volume_AED_M
FROM loan_applications;

-- Query 2
SELECT 
    Loan_Type,
    COUNT(*) AS Applications,
    ROUND(AVG(KYC_Verification_Hrs), 1) AS Avg_KYC_Hrs,
    ROUND(AVG(Underwriting_Hrs), 1) AS Avg_Underwriting_Hrs,
    ROUND(AVG(Legal_Valuation_Hrs), 1) AS Avg_Legal_Hrs,
    ROUND(AVG(Disbursement_Hrs), 1) AS Avg_Disbursement_Hrs,
    ROUND(100.0 * SUM(SLA_Breached) / COUNT(*), 2) AS SLA_Breach_Pct
FROM loan_applications
GROUP BY Loan_Type
ORDER BY Avg_Legal_Hrs DESC;

-- Query 3
SELECT 
    Channel,
    Employment_Type,
    COUNT(*) AS Total_Apps,
    ROUND(100.0 * SUM(SLA_Breached) / COUNT(*), 1) AS SLA_Breach_Pct,
    ROUND(AVG(Total_TAT_Hrs), 1) AS Avg_TAT_Hrs
FROM loan_applications
GROUP BY Channel, Employment_Type
ORDER BY SLA_Breach_Pct DESC;

-- Query 4
SELECT 
    Doc_Rework_Count,
    COUNT(*) AS Applications,
    ROUND(AVG(Total_TAT_Hrs), 1) AS Avg_TAT_Hrs,
    ROUND(100.0 * SUM(SLA_Breached) / COUNT(*), 1) AS SLA_Breach_Pct,
    ROUND(100.0 * SUM(CASE WHEN Application_Status = 'Dropped by Customer' THEN 1 ELSE 0 END) / COUNT(*), 1) AS Drop_Off_Rate_Pct
FROM loan_applications
GROUP BY Doc_Rework_Count
ORDER BY Doc_Rework_Count ASC;

