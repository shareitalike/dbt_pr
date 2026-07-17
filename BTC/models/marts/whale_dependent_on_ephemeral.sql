select
output_address,
sum(output_value) as total_sent,
count(*) as tx_count

from {{ ref('stg_ephemeral_model')}}

where output_value > 10

group by output_address
order by total_sent desc