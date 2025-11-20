with source as (
    {# Normally we would select from table here, but we are using seeds to load our data in this project #}
    select 
        id::INT as customer_id ,
        first_name ,
        last_name ,
        concat(first_name, ' ', last_name) as full_name
    from 
        {{ source('landing', 'cust') }}
)
select  
    * from source