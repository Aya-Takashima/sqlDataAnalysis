-- クロス集計
-- 利益率平均を、カテゴリ×利益率ランクでクロス集計
with
tbl1 as(
	select
		to_char(s.order_date, 'YYYY-MM') as "年月",
		s.order_id,
		category,
		sales,
		quantity,
		discount,
		profit,
		sum(sales) as "合計売上",
		sum(quantity) as "合計数量",
		sum(discount) as "合計割引",
		sum(profit) as "合計利益",
		round(cast(sum(s.profit) / sum(s.sales) as numeric) * 100, 1) as "利益率"
	from samplesuperstore as s
	left join returns as r on s.order_id = r.order_id
	group by "年月",s.order_id,category,sales,quantity,discount,profit
),
tbl2 as (
	select
			category,
			"年月",
			avg(tbl1."利益率") as "利益率平均",
			case
				when tbl1."利益率" < 0 then 'F'
				when tbl1."利益率" >= 0 and tbl1."利益率" < 10 then 'E'
				when tbl1."利益率" >= 10 and tbl1."利益率" < 20 then 'D'
				when tbl1."利益率" >= 20 and tbl1."利益率" < 30 then 'C'
				when tbl1."利益率" >= 30 and tbl1."利益率" < 40 then 'B'
				when tbl1."利益率" >= 40 and tbl1."利益率" < 50 then 'A'
			else NULL
		end as "利益率ランク"
	from tbl1
	group by category,"年月","利益率ランク"
)
select
	category,
	tbl2."利益率ランク",
	round(tbl2."利益率平均", 1)
from tbl2
where tbl2."利益率ランク" is not null
group by category,"利益率ランク","利益率平均"
order by "利益率平均" desc
