create database bank;

use bank;

select * from`bank analytics project` ;

-- 1 Total Customers
SELECT COUNT(DISTINCT id) AS total_customers
FROM `bank analytics project`;

-- 2 Average loan amount
select round(avg(loan_amnt)) as Average_Loan_Amount FROM `bank analytics project`;

--  3 termwise loan amount

SELECT term,
       SUM(loan_amnt) AS total_amount
FROM `bank analytics project`
GROUP BY term
ORDER BY term;

-- 4  Average interest rate

SELECT concat(round(AVG(int_rate) * 100,2),'%') AS avg_interest_rate
FROM `bank analytics project` ;

-- Top 5 States by Loan Amount

SELECT addr_state,
       SUM(loan_amnt) AS total_amount
FROM  `bank analytics project`
GROUP BY addr_state
ORDER BY total_amount DESC
LIMIT 5;


-- 6 Total Loan Amount Disbursed (Total Volume)

SELECT 
    SUM(loan_amnt) AS Total_Loan_Value,
    AVG(loan_amnt) AS Average_Loan_Amount,
    COUNT(id) AS Total_Loan_Applications
FROM `bank analytics project`;



-- 7 Average Interest Rate by Grade (Risk Pricing)

SELECT 
    grade, 
    sub_grade, 
    ROUND(AVG(int_rate) * 100, 2) AS Avg_Interest_Rate_Percentage
FROM `bank analytics project`
GROUP BY grade, sub_grade
ORDER BY grade ASC;

-- 8 Loan Purpose Analytics (Market Demand)

SELECT 
    purpose, 
    COUNT(id) AS Number_of_Loans,
    SUM(loan_amnt) AS Total_Amount_Requested
FROM `bank analytics project`
GROUP BY purpose
ORDER BY Number_of_Loans DESC;

-- 9 Debt-to-Income (DTI) Analysis by Home Ownership

SELECT 
    home_ownership, 
    AVG(annual_inc) AS Avg_Annual_Income,
    AVG(dti) AS Avg_DTI
FROM `bank analytics project`
GROUP BY home_ownership
HAVING COUNT(id) > 1;

-- 10 Risk Assessment by Employment Stability

SELECT 
    emp_length, 
    COUNT(id) AS Total_Loans,
    ROUND(AVG(loan_amnt), 2) AS Avg_Loan_Amount,
    ROUND(
        SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) * 100.0 / COUNT(id), 
        2
    ) AS Default_Rate_Percentage
FROM `bank analytics project`
WHERE emp_length IS NOT NULL
GROUP BY emp_length
ORDER BY Default_Rate_Percentage DESC;