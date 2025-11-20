{% set payment_methods = ['credit_card', 'gift_card', 'bank_transfer', 'coupon'] %}

with 
    orders as (
        select * from {{ ref("stg_orders") }}
    ),
    payments as (
        select * from {{ ref("stg_payments") }}
    ),
    orders_payments as (
        select 
            order_id,
            {% for payment_method in payment_methods -%}
            sum(case when payment_method = '{{ payment_method }}' then amount else 0 end) as {{ payment_method }}_amount,
            {% endfor -%}
            sum(amount) as total_amount
        from 
            payments
        group by 
            order_id
    ),
    final as (
        select 
            orders.order_id,
            orders.user_id as customer_id,
            orders.order_date,
            orders.status,
            {% for payment_method in payment_methods -%}
            orders_payments.{{ payment_method }}_amount,
            {% endfor -%}
            orders_payments.total_amount
        from 
            orders
        left join 
            orders_payments 
        on orders.order_id = orders_payments.order_id
    )
select * from final