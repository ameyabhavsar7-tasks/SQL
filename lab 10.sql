use bankingdb;
create view High_Balance_Accounts AS
Select AccountID, AccountType ,Balance ,CustomerID from accounts where balance>30000; 

create or replace view High_Balance_Accounts as
select a.AccountID, a.accountType, a.Balance, a.CustomerID,
t.TransactionID,t.TransactionDate,T.TransactionType,t.Amount from Accounts a 
inner join Transactions t on a.accountID=t.AccountID where a.Balance>30000; 

select AccountID,AccountType,Balance,CustomerID,TransactionID,TransactionDate,TransactionType, Amount from High_Balance_Accounts order by balance DESC;