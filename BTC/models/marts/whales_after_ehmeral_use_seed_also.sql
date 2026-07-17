WITH WHALES as (

select
output_address,
sum(output_value) as total_sent,
count(*) as tx_count

from {{ ref('stg_ephemeral_model')}}

where output_value > 10

group by output_address
order by total_sent desc
),

LATEST_PRICE as (
	select
	CLOSE_PRICE_USD
	from {{ ref('btc_usd_max')}}
	where to_date(replace(EVENT_DATE,' UTC','')) = current_date()
)

select
w.output_address,
w.total_sent,
w.tx_count,
(p.CLOSE_PRICE_USD * w.total_sent) as total_sent_usd
from WHALES w
cross join LATEST_PRICE p