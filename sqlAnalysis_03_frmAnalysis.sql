-- RFM分析
-- 全期間のデータを使用し、Recency:最新購入日、Frequency:購入回数、Monetary:購入金額合計の3項目に1～5のランクを付与
with tbl1 as(
	select
		s.order_id,
		max(to_char(s.order_date, 'YYYYMMDD')) as recent_date,
		cast('20261231' as date) - cast(max(to_char(s.order_date, 'YYYYMMDD'))  as date) as recency,
		count(order_id) as frequency,
		sum(sales) as monetary
	from samplesuperstore as s
	group by s.order_id
)
select
	*,
	case
		when recency < 30 then 5
		when recency < 90 then 4
		when recency < 100 then 3
		when recency < 365 then 2
		else 1
	end as r_rank,
	case
		when frequency >= 12 then 5
		when frequency >= 10 then 4
		when frequency >= 5 then 3
		when frequency >= 2 then 2
		when frequency >= 1 then 1
		else NULL
	end as f_rank,
	case
		when monetary >= 30000 then 5
		when monetary >= 10000 then 4
		when monetary >= 5000 then 3
		when monetary >= 1000 then 2
		else 1
	end as m_rank
from tbl1
;
