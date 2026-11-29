use bankingdb; 

select * from  transactions where amount>(select avg(Amount) from Transactions); 

select AccountID,AccountType,Balance,CustomerID from Accounts where Balance>(select avg(Balance) from Accounts ) order by Balance DESC; 

select AccountID,AccountType,Balance,CustomerID from Accounts where AccountID IN ( Select AccountID from Transactions where TransactionType="Deposit"); 

select AccountID,AccountType,Balance,CustomerID from Accounts where Balance = (select max(Balance) from Accounts);