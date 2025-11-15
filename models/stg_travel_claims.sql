with source_data as (select * from {{ source('raw_data', 'raw_travel_insurance') }}),
     final_staging as (select case
                                  when claim = 'Yes' then true
                                  when claim = 'No' then false
                                  else null
                                  end                             as claim,
                              TRY_TO_DECIMAL(NET_SALES)           as net_sales_amount,
                              TRY_TO_NUMBER(DURATION)             as trip_duration_days,
                              TRY_TO_NUMBER(AGE)                  as traveler_age,
                              AGENCY                              AS agency_name,
                              AGENCY_TYPE                         AS agency_type,
                              DISTRIBUTION_CHANNEL                AS distribution_channel,
                              PRODUCT_NAME                        AS product_name,
                              DESTINATION                         AS destination_country,
                              TRY_TO_DECIMAL(COMMISSION_IN_VALUE) AS commission_value,
                              GENDER                              AS traveler_gender
                       from source_data)

SELECT *
FROM final_staging