use bankingdb;
select loanID,customerID,LoanAmount,RANK() OVER(order by LoanAmount DESC) as LoanRank from loans; 

select loanID,customerID,LoanAmount,dense_rank() over(order by LoanAmount Desc) as DenseRank from Loans;

select loanID,customerID,LoanAmount,ROW_NUMBER() over(order by LoanAmount DESC) as RowNumber from Loans;

select loanID,customerID,LoanAmount,ROW_NUMBER() over(Partition by customerID order by LoanAmount DESC) AS RowNum from Loans;

select LoanID,customerID,LoanAmount,sum(LoanAmount) over(order by LoanAmount desc) as RunningTotal from Loans;

select LoanID,customerID,LoanAmount,LAG(LoanAmount) over(order by LoanAmount DESC) as PreviousLoanAmount from loans; 

select LoanID,customerID,LoanAmount,LEAD(LoanAmount) over(order by LoanAmount DESC) as NextLoanAmount from Loans;