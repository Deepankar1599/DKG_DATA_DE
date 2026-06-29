with sales as
(
    select 
    sales_id,
    product_sk,
    customer_sk,
    {{multiply('unit_price','quantity')}} as calculated_gross_amount,
    gross_amount,
    payment_method
    from
    {{ref('bronze_sales')}}
),
product as
(
  select  
    product_sk,
    category
    from 
    {{ref('bronze_product')}}
),
customer as
(
    select
     customer_sk,
     gender
     from
     {{ ref('bronze_customers') }}
),
joined_query as (
select
sales.sales_id,
sales.gross_amount,
sales.payment_method,
product.category,
customer.gender
from
    sales
Join
    product on sales.product_sk=product.product_sk
Join
    customer on sales.customer_sk=customer.customer_sk
)

select 
category, gender,
round(sum(gross_amount),2) as total_sales
from
joined_query
group by 1,2
order by 3 desc