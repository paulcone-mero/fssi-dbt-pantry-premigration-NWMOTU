--Division


{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE ParentBusinessUnit = '{{ var('busunit')}}';

            INSERT {{ this }}
            (ColB,DivisionCode, DivisionName_US, DivisionName, DivisionName_GB, Status, HeadOfDivn, ParentDivision, ParentBusinessUnit, ColK)
                VALUES ('1/01/1900','50000048', 'PnS Riccarton', 'PnS Riccarton','PnS Riccarton','A', '', '', '{{ var('busunit')}}','Gregory Boock') ;
                        
            UPDATE {{ this }} SET ParentDivision = '' WHERE ParentDivision IS NULL;
            " 
)
}}

with stg_division as (
    select
        *
    from
        {{ source('masterdatamigration','Division') }}
)

select
    ColB
    ,DivisionCode
    , DivisionName_US
    , DivisionName
    , DivisionName_GB
    , Status
    , HeadOfDivn
    , ParentDivision
    , ParentBusinessUnit
    , ColK
from
    stg_division