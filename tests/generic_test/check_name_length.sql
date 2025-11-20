SELECT 
    *
FROM   
    {{ref('stg_customers')}}
where length(first_name) >= 5 and length(last_name) >= 1 and last_name in ('.')