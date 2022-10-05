-- Check for annual leave start date on a public holiday-- 
-- Corrected Dates When Checking is Leave Starts on a Public Holiday 
-- Check future dated leave matches employee work profile
-- Check sub type code can be mapped
-- Create record for each employee for leave taken in advance
-- fetch records leave end date is after go live date
{{
  config(
    post_hook=
            
            "
            --TypeOfUnits should only be Days or Hours
            UPDATE {{ this }} SET Quantity_Hours = PG_Quantity WHERE TypeOfUnits = 'Hours';

            -- TypeOfUnits should only be Days or Hours
            UPDATE {{ this }} SET Quantity_Days = PG_Quantity WHERE TypeOfUnits = 'Days';

            UPDATE {{ this }} SET Quantity_Hours = PG_Quantity * (B.TotalProfiledHours / B.TotalNonZeroDays)
		    FROM {{ this }} A INNER JOIN {{ source('staging','employee') }} B	ON A.LegacyEmpID = B.EmployeeCode where A.TypeOfUnits = 'Days';                
            
            --Convert PG Allowance code to SF SubType
            UPDATE {{ this }} SET SF_SubType = B.SF_SubType 
            FROM {{ this }} A INNER JOIN  {{ source('masterdatamigration','TL_AbsenceCodes') }} B ON A.PG_AllowanceCode = B.PG_AllowanceCode
            
            --Flag the days of the week that the employee works
            UPDATE {{ this }} SET HoursMonday = B.HoursMonday, HoursTuesday = B.HoursTuesday, HoursWednesday = B.HoursWednesday, HoursThursday = B.HoursThursday
		    , HoursFriday = B.HoursFriday, HoursSaturday = B.HoursSaturday, HoursSunday = B.HoursSunday
	        FROM {{ this }} A INNER JOIN  {{ source('staging','employee') }} B ON A.LegacyEmpId = B.EmployeeCode ;

            --If Start date is a Monday, check employee works Monday
            UPDATE {{ this }} SET MatchOnProfile = 'Y';

            --Flag the days of the week that the employee works
            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Start date MON does not match employee profile'
                WHERE DateName(dw,PG_LeaveStartDate) = 'Monday' and HoursMonday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Start date TUE, does not match employee profile'
                WHERE DateName(dw,PG_LeaveStartDate) = 'Tuesday' and HoursTuesday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Start date WED, does not match employee profile'
                WHERE DateName(dw,PG_LeaveStartDate) = 'Wednesday' and HoursWednesday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Start date THU, does not match employee profile'
                WHERE DateName(dw,PG_LeaveStartDate) = 'Thursday' and HoursThursday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Start date FRI, does not match employee profile'
                WHERE DateName(dw,PG_LeaveStartDate) = 'Friday' and HoursFriday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Start date SAT, does not match employee profile'
                WHERE DateName(dw,PG_LeaveStartDate) = 'Saturday' and HoursSaturday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Start date SUN, does not match employee profile'
                WHERE DateName(dw,PG_LeaveStartDate) = 'Sunday' and HoursSunday = 0;

            --Set flag if end day does not align with employee profile
            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_EndDate = 'End date MON, does not match employee profile'
                WHERE DateName(dw,PG_LeaveEndDate) = 'Monday' and HoursMonday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_EndDate = 'End date TUE, does not match employee profile'
                WHERE DateName(dw,PG_LeaveEndDate) = 'Tuesday' and HoursTuesday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_EndDate = 'End date WED, does not match employee profile'
                WHERE DateName(dw,PG_LeaveEndDate) = 'Wednesday' and HoursWednesday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_EndDate = 'End date THU, does not match employee profile'
                WHERE DateName(dw,PG_LeaveEndDate) = 'Thursday' and HoursThursday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_EndDate = 'End date FRI, does not match employee profile'
                WHERE DateName(dw,PG_LeaveEndDate) = 'Friday' and HoursFriday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_EndDate = 'End date SAT, does not match employee profile'
                WHERE DateName(dw,PG_LeaveEndDate) = 'Saturday' and HoursSaturday = 0;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_EndDate = 'End date SUN, does not match employee profile'
                WHERE DateName(dw,PG_LeaveEndDate) = 'Sunday' and HoursSunday = 0;

            --Leave request cannot be more than the profiled hours
            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Leave hours more than profiled hours'
                where MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate AND DateName(dw,PG_LeaveStartDate) = 'Monday' 
                AND Quantity_Hours > HoursMonday;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Leave hours more than profiled hours'
		        --FROM {{ this }}
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate AND DateName(dw,PG_LeaveStartDate) = 'Tuesday' 
                AND Quantity_Hours > HoursTuesday;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Leave hours more than profiled hours'
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate AND DateName(dw,PG_LeaveStartDate) = 'Wednesday' 
                AND Quantity_Hours > HoursWednesday;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Leave hours more than profiled hours'
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate AND DateName(dw,PG_LeaveStartDate) = 'Thursday' 
                AND Quantity_Hours > HoursThursday;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Leave hours more than profiled hours'
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate AND DateName(dw,PG_LeaveStartDate) = 'Friday' 
                AND Quantity_Hours > HoursFriday;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Leave hours more than profiled hours'
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate AND DateName(dw,PG_LeaveStartDate) = 'Saturday' 
                AND Quantity_Hours > HoursSaturday;

            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Leave hours more than profiled hours'
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate AND DateName(dw,PG_LeaveStartDate) = 'Sunday' 
                AND Quantity_Hours > HoursSunday;

            --Leave spans more than one day
            --Sum the hours for the span of days  
            --check this list below
            --Monday
            UPDATE {{ this }} SET HoursProfileLeave = HoursMonday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Monday'  AND DateName(dw,PG_LeaveEndDate) = 'Monday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursMonday + HoursTuesday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Monday'  AND DateName(dw,PG_LeaveEndDate) = 'Tuesday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursMonday + HoursTuesday + HoursWednesday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Monday'  AND DateName(dw,PG_LeaveEndDate) = 'Wednesday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursMonday + HoursTuesday + HoursWednesday + HoursThursday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Monday'  AND DateName(dw,PG_LeaveEndDate) = 'Thursday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursMonday + HoursTuesday + HoursWednesday + HoursThursday + HoursFriday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Monday'  AND DateName(dw,PG_LeaveEndDate) = 'Friday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursMonday + HoursTuesday + HoursWednesday + HoursThursday + HoursFriday + HoursSaturday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Monday'  AND DateName(dw,PG_LeaveEndDate) = 'Saturday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursMonday + HoursTuesday + HoursWednesday + HoursThursday + HoursFriday + HoursSaturday + HoursSunday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Monday'  AND DateName(dw,PG_LeaveEndDate) = 'Sunday' ;

            -- Tuesday

            UPDATE {{ this }} SET HoursProfileLeave = HoursTuesday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Tuesday'  AND DateName(dw,PG_LeaveEndDate) = 'Tuesday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursTuesday + HoursWednesday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Tuesday'  AND DateName(dw,PG_LeaveEndDate) = 'Wednesday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursTuesday + HoursWednesday + HoursThursday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Tuesday'  AND DateName(dw,PG_LeaveEndDate) = 'Thursday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursTuesday + HoursWednesday + HoursThursday + HoursFriday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Tuesday'  AND DateName(dw,PG_LeaveEndDate) = 'Friday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursTuesday + HoursWednesday + HoursThursday + HoursFriday + HoursSaturday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Tuesday'  AND DateName(dw,PG_LeaveEndDate) = 'Saturday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursTuesday + HoursWednesday + HoursThursday + HoursFriday + HoursSaturday + HoursSunday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Tuesday'  AND DateName(dw,PG_LeaveEndDate) = 'Sunday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursTuesday + HoursWednesday + HoursThursday + HoursFriday + HoursSaturday + HoursSunday + HoursMonday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Tuesday'  AND DateName(dw,PG_LeaveEndDate) = 'Monday' ;

            -- Wednesday

            UPDATE {{ this }} SET HoursProfileLeave = HoursWednesday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Wednesday'  AND DateName(dw,PG_LeaveEndDate) = 'Wednesday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursWednesday + HoursThursday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Wednesday'  AND DateName(dw,PG_LeaveEndDate) = 'Thursday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursWednesday + HoursThursday + HoursFriday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Wednesday'  AND DateName(dw,PG_LeaveEndDate) = 'Friday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursWednesday + HoursThursday + HoursFriday + HoursSaturday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Wednesday'  AND DateName(dw,PG_LeaveEndDate) = 'Saturday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursWednesday + HoursThursday + HoursFriday + HoursSaturday + HoursSunday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Wednesday'  AND DateName(dw,PG_LeaveEndDate) = 'Sunday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursWednesday + HoursThursday + HoursFriday + HoursSaturday + HoursSunday + HoursMonday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Wednesday'  AND DateName(dw,PG_LeaveEndDate) = 'Monday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursWednesday + HoursThursday + HoursFriday + HoursSaturday + HoursSunday + HoursMonday + HoursTuesday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Wednesday'  AND DateName(dw,PG_LeaveEndDate) = 'Tuesday' ;

            -- Thursday

            UPDATE {{ this }} SET HoursProfileLeave = HoursThursday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Thursday'  AND DateName(dw,PG_LeaveEndDate) = 'Thursday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursThursday + HoursFriday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Thursday'  AND DateName(dw,PG_LeaveEndDate) = 'Friday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursThursday + HoursFriday +  HoursSaturday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Thursday'  AND DateName(dw,PG_LeaveEndDate) = 'Saturday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursThursday + HoursFriday +  HoursSaturday + HoursSunday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Thursday'  AND DateName(dw,PG_LeaveEndDate) = 'Sunday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursThursday + HoursFriday +  HoursSaturday + HoursSunday + HoursMonday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Thursday'  AND DateName(dw,PG_LeaveEndDate) = 'Monday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursThursday + HoursFriday +  HoursSaturday + HoursSunday + HoursMonday + HoursTuesday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Thursday'  AND DateName(dw,PG_LeaveEndDate) = 'Tuesday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursThursday + HoursFriday +  HoursSaturday + HoursSunday + HoursMonday + HoursTuesday + HoursWednesday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Thursday'  AND DateName(dw,PG_LeaveEndDate) = 'Wednesday' ;
                        
            -- Friday

            UPDATE {{ this }} SET HoursProfileLeave = HoursFriday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Friday'  AND DateName(dw,PG_LeaveEndDate) = 'Friday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursFriday + HoursSaturday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Friday'  AND DateName(dw,PG_LeaveEndDate) = 'Saturday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursFriday + HoursSaturday  + HoursSunday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Friday'  AND DateName(dw,PG_LeaveEndDate) = 'Sunday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursFriday + HoursSaturday  + HoursSunday + HoursMonday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Friday'  AND DateName(dw,PG_LeaveEndDate) = 'Monday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursFriday + HoursSaturday  + HoursSunday + HoursMonday + HoursTuesday 
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Friday'  AND DateName(dw,PG_LeaveEndDate) = 'Tuesday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursFriday + HoursSaturday  + HoursSunday + HoursMonday + HoursTuesday + HoursWednesday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Friday'  AND DateName(dw,PG_LeaveEndDate) = 'Wednesday' ;
                        
            UPDATE {{ this }} SET HoursProfileLeave = HoursFriday + HoursSaturday  + HoursSunday + HoursMonday + HoursTuesday + HoursWednesday + HoursThursday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Friday'  AND DateName(dw,PG_LeaveEndDate) = 'Thursday' ;

            -- Saturday

            UPDATE {{ this }} SET HoursProfileLeave = HoursSaturday  + HoursSunday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate = PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Saturday'  AND DateName(dw,PG_LeaveEndDate) = 'Saturday' ;

            UPDATE {{ this }} SET HoursProfileLeave = HoursSaturday  + HoursSunday
                WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
                AND DateName(dw,PG_LeaveStartDate) = 'Saturday'  AND DateName(dw,PG_LeaveEndDate) = 'Sunday' ;

            -- Set error where the leave hours are more than the profiled hours
            UPDATE {{ this }} SET MatchOnProfile = 'N' , ErrorMsg_StartDate = 'Leave hours more than profiled hours'
		        WHERE MatchOnProfile = 'Y'	AND PG_LeaveStartDate <> PG_LeaveEndDate 
			    AND Quantity_Hours > HoursProfileLeave;

            -- Update null values

            UPDATE {{ this }} set Quantity_Days = '0' WHERE Quantity_Days IS NULL;
            UPDATE {{ this }} set Quantity_Hours = '0' WHERE Quantity_Hours IS NULL;
            UPDATE {{ this }} set ErrorMsg_StartDate = '' WHERE ErrorMsg_StartDate IS NULL;
            UPDATE {{ this }} set ErrorMsg_EndDate = '' WHERE ErrorMsg_EndDate IS NULL;
            UPDATE {{ this }} set PayFreq = '' WHERE PayFreq IS NULL;
            UPDATE {{ this }} set HoursProfileLeave = '0' WHERE HoursProfileLeave IS NULL;

            -- Check for annual leave start date on a public holiday
            -- UPDATE  {{ this }} SET ErrorMsg_StartDate = 'Start date is a public holiday'
            --     WHERE ErrorMsg_StartDate = '' 
            --     AND CONVERT(VARCHAR, PG_LeaveStartDate, 103) 
            --     in ('15/04/2022', '18/04/2022',	'25/04/2022',
            --         '06/06/2022', '24/06/2022',
            --         '24/10/2022', 
            --         '25/12/2022', '26/12/2022', '27/12/2022'
            --         );
            -- replaced with below query
                UPDATE  {{ this }} SET ErrorMsg_StartDate = 'Start date is a public holiday'
                    FROM 
                        {{ this }} A
                    INNER JOIN 
                        {{ ref('TL_NZHolidays') }} H
                    ON 
                        CONVERT(VARCHAR,A.PG_LeaveStartDate, 103) = CONVERT(VARCHAR, H.DayId, 103) 
                    WHERE 
                        ErrorMsg_StartDate = '' 
                    and 
                        h.Stat_Holiday_Flag = 'Y';


            -- Note When we get to Other Regions this will need to change. Below is for 9C Canterbury.
                -- UPDATE  {{ this }} SET ErrorMsg_StartDate = 'Start date is a regional holiday'
                --     WHERE ErrorMsg_StartDate = '' 
                --     AND CONVERT(VARCHAR, PG_LeaveStartDate, 103) 
                --     in ('11/11/2022');
                
                    UPDATE  {{ this }}
                        SET ErrorMsg_StartDate = 'Start date is a regional holiday'
                    FROM 
                    {{ this }} A
                    INNER JOIN 
                    {{ ref('TL_NZHolidays') }} H
                    ON 
                    CONVERT(VARCHAR,A.PG_LeaveStartDate, 103) = CONVERT(VARCHAR, H.DayId, 103) 
                    INNER JOIN
                    (
                    SELECT DISTINCT R.DefaultValue,R.ExternalCode FROM {{ ref('BusinessUnit') }} B 
                    INNER JOIN
                    {{ ref('HolidayCalender') }} R
                    ON
                    B.REGION = R.ExternalCode
                    WHERE
                    BusinessUnitCode = '{{ var('busunit')}}'
                    ) REG
                    ON
                    (
                    REG.DefaultValue = isnull(H.Regional_Holiday_Obs, '')
                    OR 
                    REG.DefaultValue = isnull(H.Regional_Holiday_Obs_2, '')
                    )
                    WHERE 
                    ErrorMsg_StartDate = '' 
                    AND 
                    Regional_Holiday_Flag= 'Y'
            "
            

  )
}}

with stg_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),
    
    stg_emp_leave_request as (
    select
        *
    from
        {{ source('staging','EmplLeaveRequest') }}
),
    
    stg_dm_parameters as (
    select 
        * 
    from 
        {{ source('finaldatamigration','dm_Parameters') }} 
),

    final as (

    SELECT 
        cast(B.EmployeeCode as varchar(8)) as LegacyEmpID
        , cast(B.ReasonCode as varchar(12)) as PG_AllowanceCode
        , cast(B.UnitsRequested as numeric(11,2)) as PG_Quantity
        , cast(B.StartDate as datetime) as PG_LeaveStartDate
        , cast(B.EndDate as datetime) as PG_LeaveEndDate
        , cast(B.TypeOfUnits as varchar(12)) as TypeOfUnits
        , cast(null as numeric(11,2)) as Quantity_Hours 
        , cast(null as numeric(11,2)) as Quantity_Days 
        , cast(null as varchar(2)) as PayFreq 
        , cast(null as numeric(11,2)) as HoursMonday 
        , cast(null as numeric(11,2)) as HoursTuesday
        , cast(null as numeric(11,2)) as HoursWednesday
        , cast(null as numeric(11,2)) as HoursThursday
        , cast(null as numeric(11,2)) as HoursFriday
        , cast(null as numeric(11,2)) as HoursSaturday
        , cast(null as numeric(11,2)) as HoursSunday
        , cast(null as numeric(11,2)) as HoursProfileLeave
        , cast(null as varchar(1)) as MatchOnProfile
        , cast(null as varchar(4)) as SF_SubType
        , cast(null as varchar(56)) as ErrorMsg_StartDate
        , cast(null as varchar(56)) as ErrorMsg_EndDate
    FROM 
        stg_employee A	
    INNER JOIN 
        stg_emp_leave_request B 
    ON 
        A.EmployeeCode = B.EmployeeCode
    WHERE 
        TerminationDate IS NULL 
        AND 
        EmployeeStatusCode <> 'CASUAL' 
        AND 
        B.UnitsRequested <> 0
        -- AND A.PayPeriodCode = '1' -- Monthly 
        AND
        Convert(varchar, B.EndDate,112) >= (select distinct DM_GoLive_Start from stg_dm_parameters)
        
)

    select
        *
    from
        final 
    
