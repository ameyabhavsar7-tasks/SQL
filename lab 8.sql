use bankingdb;
select a.AccountID,a.AccountType,a.Balance,
t.TransactionID,t.TransactionDate,t.TransactionType,t.Amount
from accounts a 
inner join transactions t
on a.AccountID=t.AccountID; 

select * from Accounts a 
left join transactions t 
on a.AccountID=t.AccountID; 

select * from Accounts a
inner join Transactions t
on a.AccountID=t.AccountID
where t.TransactionType='Deposit'; 

select * from accounts a
inner join transactions t
on a.AccountID=t.AccountID
where a.Balance>3000
order by a.Balance desc;