    -- Extract the job classifications from Pay Grobal Wap Codes
    {{
    config(
        post_hook=
                "
                -- set Flag to match found, where the job class name is the same as the name against the WAP code (excluding any which are FSSI codes)

                    UPDATE 
                        {{ this }} 
                        SET FLAG = 'Match Found' , SF_JobCode = B.SF_JobCode, MatchedOn = 'CodeDesc'
                    FROM 
                        {{ this }} A 
                    INNER JOIN 
                        {{ ref('JobClass_SF_List_excl_dupl') }} B
                    ON 
                        A.PositionDesc = B.JobName_Default      
                    WHERE 
                        a.MappedToDesc = '' 
                        AND 
                        A.SF_JobCode = ''  
                        AND 
                        B.BusUnit <> 'FSSI';

                -- Manually mapped codes in the translation table

                    UPDATE {{ this }} 
                        SET MappedToDesc = B.PositionDesc_New, MatchedOn = 'Manual', Flag = 'Mapped'
                    FROM 
                        {{ this }} A 
                    INNER JOIN 
                        {{ source('masterdatamigration','TL_Map_Positions') }} B 
                    ON 
                        A.PositionDesc = B.WAP_PositionDesc 
                    WHERE 
                        A.SF_JobCode = '';

                -- update with Job Class for those that were manually mapped

                    UPDATE {{ this }} SET SF_JobCode = B.SF_JobCode, MappedPosnCode = B.SF_JobCode
                    FROM {{ this}} A 
                    INNER JOIN 
                        {{ ref('JobClass_SF_List_excl_dupl') }} B 
                    ON 
                        A.MappedToDesc = B.JobName_Default
                    WHERE 
                        A.SF_JobCode = ''
                        OR 
                        MatchedOn = 'Manual' ;

                -- Those which are manually mapped and do not have an SF_JobCode means there is no match on name in production
                -- Reset MappedToDesc and MatchOn to ''

                    UPDATE {{ this }}
                    SET 
                        Flag = '',MappedToDesc = '', MatchedOn = ''
                    WHERE 
                        MatchedOn = 'Manual' 
                        AND 
                        SF_JobCode = '' ;
                " 
    )
    }}

    with stg_employee as (
        select
            *
        from
            {{ source('staging','employee') }}
    ),
        stg_position as (
        select
            *
        from
            {{ source('staging','position') }}
    )
            
    SELECT 
        distinct 
        cast(E.PositionCode as varchar(12)) as PositionCode
        ,cast(Description as varchar(56)) as PositionDesc
        ,cast('' as varchar(16)) as Flag
        ,cast('' as varchar(12)) as MappedPosnCode
        ,cast('' as varchar(8)) as SF_JobCode
        ,cast('' as varchar(56)) as MappedToDesc
        ,cast('' as varchar(8)) as MatchedOn
    FROM 
        stg_employee E 
    inner join 
        stg_position P
    ON 
        E.PositionCode = P.PositionCode 
    WHERE 
        terminationdate IS NULL 
        AND 
        P.Description not like 'z%' 
        AND 
        E.PositionCode <> 'HRSS.EMP' 
        AND 
        E.PositionCode <> 'HRSS.MAN'
