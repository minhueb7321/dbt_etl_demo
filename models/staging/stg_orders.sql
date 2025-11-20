with source as (    -- id,user_id,order_date,status
    select 
        id::INT as order_id,
        user_id as user_id,
        order_date,
        extract(year from order_date) as year_orders,
        extract(month from order_date) as month_orders,
        extract(day from order_date) as day_orders,
        extract(quarter from order_date) as quarter_orders,
        status::VARCHAR(200) as status
    from 
        {{ source('landing', 'ordr') }}
)
select * from source