with source as ( -- id,order_id,payment_method,amount
                -- 1,1,credit_card,1000
    SELECT  
        id::INT as payment_id ,
        order_id::INT as order_id ,
        payment_method ,
        amount::DECIMAL(10,2) as amount,
        NTILE(5) OVER( ORDER BY amount DESC) as amount_quartile
    FROM 
        {{ source('landing', 'pm') }}
)

SELECT * FROM source
