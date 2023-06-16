-- 29/04/2023 (AB) #8947 Add code H to valid work schedule selection
-- 17/06/2023 (AB) #9285 Replace RX- with RX_

-- For each employee, extract profiled hours for MARKET (exclude clocking records)
 {{
  config(
    post_hook=
            "
           
            -- For each employee, extract profiled hours for MARKET (exclude clocking records)

          
            DELETE  {{ this }} 
            FROM {{ this }} A INNER JOIN {{ ref('TL_ClockingRecords')}} B
            ON A.PG_EmpID = B.PG_EmpID_Clock AND B.BusUnit = '{{ var('busunit')}}' ;

            -- If Full time, profiled hours must be >= 30 hours. If not, set employee to PART time

            UPDATE {{ this }} SET  EmployeeStatusCode = 'PART' 
	        WHERE EmployeeStatusCode like '%FULL%' and  TotalProfiledHours < 30 ;

            -- If Part time, profiled hours must be < 30 hours. If not, set employee to FULL time

            UPDATE {{ this }} SET  EmployeeStatusCode = 'FULL' WHERE EmployeeStatusCode like '%PART%' and  TotalProfiledHours >= 30 ;

            -- Strip out the 'R-' FROM code if salaried (or      as per JIRA #8229)

            UPDATE {{ this }} set WScode = REPLACE(WSCode,'R_','') WHERE PayType = 'Salaried';

            -- Remove trailing zeroes FROM the code

                        
            UPDATE {{ this }} SET WScode = REPLACE(WSCODE,'.00','');
            UPDATE {{ this }} SET WScode = REPLACE(WSCODE,'.50','.5');  

            -- Update Employee with work schedule code for rotating rosters - Code RX (waged) Y (salaried) ***
            -- Assumption is that if an employee has a timeband override, then the ARE on a rotating roster. The match of hours work will not be checked against the profiled hours

            -- If waged, code prefix is RX instead of R
            UPDATE {{ this }}
                SET WScode = REPLACE (WScode, 'R', 'RX')
                    FROM  {{ source('staging','EmployeeTimebandOverride') }} A INNER JOIN {{ this }} B ON A.EmployeeCode = B.PG_EmpID
                        WHERE Frequency > '7' AND ReasonCode IS NULL AND B.PayType = 'Waged' AND (A.EffectEndDate IS NULL OR EffectEndDate >= cast('{{ var('DM_GoLive_Start')}}' as date));

            -- If salaried, code prefix is Y instead of no prefix
            UPDATE {{ this }}
                SET WScode = CONCAT('Y', WScode)
                    FROM  {{ source('staging','EmployeeTimebandOverride') }} A INNER JOIN {{ this }} B ON A.EmployeeCode = B.PG_EmpID
                        WHERE Frequency > '7' AND ReasonCode IS NULL AND B.PayType = 'Salaried' AND (A.EffectEndDate IS NULL OR EffectEndDate >= cast('{{ var('DM_GoLive_Start')}}' as date)) ;

            -- /**If zero profiled hours, WScode s/be D0-T0-0-0-0-0-0-0-0 (no prefix of R-)**/

            UPDATE {{ this }} SET WScode = 'D0-T0-0-0-0-0-0-0-0' WHERE WScode = 'R_D0-T0-0-0-0-0-0-0-0';

            -- Match to a rotating roster work schedule create Jira to get Rotating Work Schedules Created.

            UPDATE {{ this }} 
            SET SF_ExtCode = SF.WSExtCode 
                FROM {{ this }} WS INNER JOIN {{ ref('dm_SF_WorkSchedules') }} SF
                    on WS.WScode = WSdefault 
                        WHERE ( WSExtCode LIKE 'X%') ;

            -- Update Employee with work schedule code for - Waged Time - Code A, B, D, G, R, S, T, U, V, W, Y
            -- If salaried, map to F or P

            UPDATE {{ this }} 
            SET SF_ExtCode = SF.WSExtCode
                    FROM {{ this }} WS INNER JOIN {{ ref('dm_SF_WorkSchedules') }} SF
                    on WS.WScode = SF.WSdefault 
            WHERE EmployeeStatusCode NOT IN ('TEMPPART','CASUAL') 
            AND PayType = 'Waged' AND (WSExtCode LIKE 'R%' OR WSExtCode LIKE 'S%' OR WSExtCode LIKE 'T%'  
            OR WSExtCode LIKE 'V%'  OR WSExtCode LIKE 'Y%' OR WSExtCode LIKE 'U%' OR WSExtCode LIKE 'W%'
            OR WSExtCode LIKE 'A%' OR WSExtCode LIKE 'B%' OR WSExtCode LIKE 'D%' OR WSExtCode LIKE 'E%'
            OR WSExtCode LIKE 'G%' OR WSExtCode LIKE 'H%');

            -- Update Employee with work schedule code for - Salaried Full Time - Code F or P 

            UPDATE {{ this }} 
                SET SF_ExtCode = SF.WSExtCode
                        FROM {{ this }} WS INNER JOIN {{ ref('dm_SF_WorkSchedules') }} SF
                        on WS.WScode = SF.WSdefault 
                WHERE EmployeeStatusCode NOT IN ('TEMPPART','CASUAL') 
                AND PayType = 'Salaried' AND (WSExtCode LIKE 'F%' OR WSExtCode LIKE 'P%')	;

            -- Casual / Temporary Part Time

            UPDATE {{ this }} 
                SET SF_ExtCode = 'C001'
                WHERE EmployeeStatusCode IN ('TEMPPART','CASUAL') ;

            -- Reset NULL fields

            UPDATE {{ this }}  SET SF_ExtCode = '' WHERE SF_ExtCode IS NULL ;

            -- Generate Totals and extract data for the missing work schedules
            -- Update with business unit

            UPDATE  {{ this }} set BusUnitDesc = '{{ var('busunit')}}';

            -- #8354 update with mapped work schdeules - used to test migrations only

            UPDATE  {{ this }}
                SET SF_Extcode = B.SF_ExtCode
	            FROM {{ this }} A
                    INNER JOIN {{ source('masterdatamigration','TL_WorkSchedules') }} B 
                    ON A.WSCode = B.WSCode;
		     
            " 
)
}}

                SELECT 
                 '{{ var('busunit')}}' AS BusUnitDesc
                    ,EmployeeCode AS PG_EmpID
                    ,  CAST(
                      'R' + '_' + 'D' +
                      ISNULL(CAST(TotalNonZeroDays AS VARCHAR(20)),'')
                       +'-T'
                        +ISNULL(CAST(TotalProfiledHours AS VARCHAR(20)),'')
                        +'-'
                        +ISNULL(CAST(HoursMonday AS VARCHAR(20)),'')
                        +'-'
                        +ISNULL(CAST(HoursTuesday AS VARCHAR(20)),'')
                        +'-'
                        +ISNULL(CAST(HoursWednesday AS VARCHAR(20)),'')
                        +'-'
                        +ISNULL(CAST(HoursThursday AS VARCHAR(20)),'')
                        +'-'
                        +ISNULL(CAST( HoursFriday AS VARCHAR(20)),'')
                        +'-'
                        +ISNULL(CAST(HoursSaturday AS VARCHAR(20)),'')
                        +'-'
                         +ISNULL(CAST(HoursSunday AS VARCHAR(20)),'') AS VARCHAR(500))
                         AS WScode 
                     , HoursMonday AS HoursMon
                     , HoursTuesday AS HoursTue
                     , HoursWednesday AS HoursWed
                     , HoursThursday AS HoursThu
                     , HoursFriday AS HoursFri
                     , HoursSaturday AS HoursSat
                     , HoursSunday AS HoursSun
                     , TotalProfiledHours AS TotalProfiledHours
                     , TotalNonZeroDays AS TotNonZeroDays
                     , PayType, EmployeeStatusCode
                     , CAST('' AS VARCHAR(8)) AS SF_ExtCode 
                        FROM {{ source('staging','employee') }} WHERE TerminationDate IS NULL and StartDate <  cast('{{ var('DM_GoLive_Start')}}' as date);
            
