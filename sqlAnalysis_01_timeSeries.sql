-- 時系列データ
select
	to_char(s.order_date, 'YYYY-MM') as "年月",
	s.order_id,
	category,
	sum(sales) as "合計売上",
	sum(quantity) as "合計数量",
	sum(discount) as "合計割引",
	sum(profit) as "合計利益"
from
	samplesuperstore as s
left join returns as r on s.order_id = r.order_id
group by
	s.order_id,年月,category
order by
	年月
;
