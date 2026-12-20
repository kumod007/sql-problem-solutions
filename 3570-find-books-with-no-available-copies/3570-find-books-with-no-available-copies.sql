# Write your MySQL query statement below


with table_1 as (
select book_id,sum(return_date is null) as borrow_count from borrowing_records group by book_id)

select l.book_id,l.title,l.author,l.genre,l.publication_year,l.total_copies as current_borrowers
from library_books as l join table_1 as t on l.book_id=t.book_id 
where l.total_copies-t.borrow_count=0 order by current_borrowers desc,title;