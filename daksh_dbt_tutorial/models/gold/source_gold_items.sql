with deduped_items as (

select *,
row_number() over (partition by id order by updatedate desc) as dedeuplication_id
from {{ source('source','items')}}
)

select id,name,category,updatedate from deduped_items where dedeuplication_id=1