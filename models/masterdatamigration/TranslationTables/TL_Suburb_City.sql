

{{
  config(
    post_hook=
            "

DELETE  {{ this }} ;
------------------------------------------------------------------------------ 

INSERT INTO  {{ this }} ( List_Type, List_Name)
	VALUES
		('City','Addington')
	  , ('City','Amberley')
	  , ('City','Ashburton')
	  , ('City','Christchurch')
	  , ('City','Kaiapoi')
	  , ('City','Prebbleton')
	  , ('City','Rolleston')
	  , ('City','Tai Tapu')
	  , ('City','Ashley')
	  , ('City','Balcairn')
	  , ('City','Clarkville')
	  , ('City','Cust')
	  , ('City','Eyrewell')
	  , ('City','Fernside')
	  , ('City','Leithfield')
	  , ('City','Ohoka')
	  , ('City','Oxford')
	  , ('City','Pegasus')
	  , ('City','Pines Beach')
	  , ('City','Rangiora')
	  , ('City','Sefton')
	  , ('City','Sheffield')
	  , ('City','Waikuku Beach')
	  , ('City','Woodend')
	  , ('City','Hororata')
	  , ('City','Methven')
	  , ('City','Rakaia')
	  ;

INSERT INTO  {{ this }} ( List_Type, List_Name)
	VALUES
	  ('Suburb','Addington')
	, ('Suburb','Aidanfield')
	, ('Suburb','Aranui')
	, ('Suburb','Avonhead')
	, ('Suburb','Avonside')
	, ('Suburb','Belfast')
	, ('Suburb','Bishopdale')
	, ('Suburb','Bromley')
	, ('Suburb','Bryndwr')
	, ('Suburb','Burnside')
	, ('Suburb','Burwood')
	, ('Suburb','Cashmere')
	, ('Suburb','Charing Cross')
	, ('Suburb','Christchurch Central')
	, ('Suburb','Cracroft')
	, ('Suburb','Edgeware')
	, ('Suburb','Fendalton')
	, ('Suburb','Halswell')
	, ('Suburb','Harewood')
	, ('Suburb','Hei Hei')
	, ('Suburb','Hillsborough')
	, ('Suburb','Hoon Hay')
	, ('Suburb','Hornby')
	, ('Suburb','Ilam')
	, ('Suburb','Linwood')
	, ('Suburb','Mairehau')
	, ('Suburb','Marshland')
	, ('Suburb','Merivale')
	, ('Suburb','New Brighton')
	, ('Suburb','Northcote')
	, ('Suburb','Northwood')
	, ('Suburb','Parklands')
	, ('Suburb','Phillipstown')
	, ('Suburb','Redwood')
	, ('Suburb','Riccarton')
	, ('Suburb','Richmond')
	, ('Suburb','Russley')
	, ('Suburb','Shirley')
	, ('Suburb','Sockburn')
	, ('Suburb','Somerfield')
	, ('Suburb','Spreydon')
	, ('Suburb','St Albans')
	, ('Suburb','Sydenham')
	, ('Suburb','Upper Riccarton')
	, ('Suburb','Waltham')
	, ('Suburb','Westmorland')
	, ('Suburb','Wigram')
	, ('Suburb','Woolston')
	, ('Suburb','Yaldhurst')	  
	, ('Suburb','Dallington')
	, ('Suburb','Heathcote Valley')
	, ('Suburb','Huntsbury')
	, ('Suburb','North New Brighton')
	, ('Suburb','Papanui')
	, ('Suburb','Queenspark')
	, ('Suburb','Southshore')
	, ('Suburb','Spencerville')
	, ('Suburb','Sumner')
	, ('Suburb','Waimairi Beach')
	, ('Suburb','Wainoni')
	, ('Suburb','Ashley Forest Village')
	, ('Suburb','Burnt Hill')
	, ('Suburb','Casebrook')
	, ('Suburb','Kainga')
	, ('Suburb','Loburn')
	, ('Suburb','North Loburn')
	, ('Suburb','Nothwood')
	, ('Suburb','Ravenswood')
	, ('Suburb','Swannanoa')
	, ('Suburb','Waipara')
	, ('Suburb','West Eyreton')
	, ('Suburb','Allenton')
	, ('Suburb','Coldstream')
	, ('Suburb','Elgin')
	, ('Suburb','Hampstead')
	, ('Suburb','Huntington')
	, ('Suburb','Netherby')
	, ('Suburb','Newlands')
	, ('Suburb','Pendarves')
	, ('Suburb','Tinwald')
	, ('Suburb','Avondale')
	, ('Suburb','Beckenham')
	, ('Suburb','Bottle Lake')
	, ('Suburb','Ouruhia')
	, ('Suburb','Regents Park')
	, ('Suburb','Silverstream')
	, ('Suburb','South New Brighton')
	, ('Suburb','Strowan');


            " 
)
}}

with stg_tl_suburb_city as (
        select
            *
        from
            {{ source('masterdatamigration','TL_Suburb_City') }}
    )

    select
        *
    from
        stg_tl_suburb_city