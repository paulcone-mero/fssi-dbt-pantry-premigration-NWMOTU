--HPI_PayPeriods

with stg_hpi_std as (
    select
        *
    from
        {{ ref('HPI_PayPeriods_Src') }}
),
stg_hpi_exec as (
    select
        *
    from
        {{ ref('HPI_PayPeriods_Exec_Src') }}
)

select
    *
from
    stg_hpi_std
union all
select 
    * 
from
    stg_hpi_exec
