# Write your MySQL query statement below


-- Method 1: Using Case Statements with like opeartor
-- select sample_id,dna_sequence,species,
--     case when dna_sequence like "ATG%" then 1 else 0 end as has_start,
--     case when right(dna_sequence,3) in ("TAA","TAG","TGA") then 1 else 0 end as has_stop,
--     case when dna_sequence like "%ATAT%" then 1 else 0 end as has_atat,
--     case when dna_sequence like "%GGG%" then 1 else 0 end as has_ggg
-- from samples;



-- Method 2: Using Case Statements with regexp
select sample_id,dna_sequence,species,
    case when dna_sequence regexp "^ATG" then 1 else 0 end as has_start,
    case when dna_sequence regexp "(TAA|TAG|TGA)$" then 1 else 0 end as has_stop,
    case when dna_sequence regexp "(ATAT)+" then 1 else 0 end as has_atat,
    case when dna_sequence regexp "G{3}" then 1 else 0 end as has_ggg
from samples order by sample_id;
