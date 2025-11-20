with 
    customers as (
    SELECT * FROM {{ ref("stg_customers") }}
),
    orders as (
    SELECT * FROM {{ ref("stg_orders") }}
),
    payments as (
    SELECT * FROM {{ ref("stg_payments") }}
),
    customer_orders AS (
        SELECT 
            user_id as customer_id, 
            min(order_date) min_orderdate,
            max(order_date) max_orderdate,
            count(order_id) as number_of_orders
        FROM    
            orders 
        GROUP BY 
            user_id
),
    customer_payments AS (
        SELECT 
            orders.user_id as customer_id,
            SUM(payments.amount) as total_amount
        FROM    
            orders 
        LEFT JOIN 
            payments ON orders.order_id = payments.order_id
        GROUP BY 
            orders.user_id
),
    customer_analytics AS (
        SELECT 
            customers.customer_id,
            customers.first_name,
            customers.last_name,
            customers.full_name,
            customer_orders.min_orderdate,
            customer_orders.max_orderdate,
            customer_orders.number_of_orders,
            customer_payments.total_amount as customer_lifetime_value
        FROM 
            customers
        LEFT JOIN 
            customer_orders ON customers.customer_id = customer_orders.customer_id
        LEFT JOIN 
            customer_payments ON customers.customer_id = customer_payments.customer_id
)
    SELECT * FROM customer_analytics