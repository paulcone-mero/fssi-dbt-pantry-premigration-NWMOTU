--ex Legal Entity

with stg_seeds_legalentity as (
    select
        *
    from
        {{ ref('LegalEntity') }}
)

SELECT
		LegalEntityCode as LegalEntityCode
	, LegalEntityName as LegalEntityName_US
	, LegalEntityName as LegalEntityName
	, LegalEntityName as LegalEntityName_GB
	, TradingName as LegalEntityDesc_US
	, LegalEntityName as TradingName
	, LegalEntityName as LegalEntityDesc_GB
	, Status
	, Currency
	, Country
		FROM stg_seeds_legalentity