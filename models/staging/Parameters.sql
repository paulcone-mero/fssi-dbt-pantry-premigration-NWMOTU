SELECT 
    '{{ var('DM_PayFreqWeekly')}}' as DM_PayFreq
    , '{{ var('PG_DATABASEName')}}' as PG_DATABASEName
    , '{{ var('DM_DATABASEName')}}' as DM_DATABASEName
    , '{{ var('DM_MasterDBName')}}' as DM_MasterDBName
	, '{{ var('DM_Period0_Start')}}' as DM_Period0_Start
    , '{{ var('DM_Period0_End')}}' as DM_Period0_End
    , '{{ var('DM_Period0_Event_Reason')}}' as DM_Period0_Event_Reason
	, '{{ var('DM_GoLive_Start')}}' as DM_GoLive_Start
    , '{{ var('DM_GoLive_End')}}' as DM_GoLive_End
    , '{{ var('DM_GoLive_Event_Reason')}}' as DM_GoLive_Event_Reason
	, '{{ var('DM_PG_StoreID')}}' as DM_PG_StoreID
    , '{{ var('busunit')}}' as DM_PG_StoreNo

