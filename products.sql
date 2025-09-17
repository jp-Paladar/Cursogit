-- crp_dt_products
select 
	dp.pfk_id_company,  
	dp.pk_id_product, 
	dp.pk_ts_month,
	dp.des_product,
	dp.flg_inactive,
	dpp.amt_cogs, 
	dpp.fk_cod_prep_time,
	dpp.fk_cod_product_tag,
    current_timestamp AS td_updated_at
from playground.stg_portal__dt_product_mp dp
join playground.stg_portal_properties__dt_product_properties_mp dpp
on dp.pfk_id_company = dpp.pfk_id_company
and dp.pk_id_product = dpp.pfk_id_product
and dp.pk_ts_month = dpp.pk_ts_month
where dp.flg_deleted = 0


-- crp_portal_properties__ct_product_tag_dp
--crp_product_tag_dp
select 
t.pk_id_tag,  
t.pk_ts_month,
t.des_tag,
t.flg_deleted, 
t.flg_inactive,
current_timestamp AS td_updated_at
from playground.stg_portal_properties__ct_product_tag_dp t
where t.flg_deleted = 0
and  t.flg_inactive = 0 


-- crp_portal_properties__ct_prep_time_mp
select 
pt.pk_id_prep_time, 
pt.pk_ts_month, 
pt.des_prep_time, 
pt.flg_deleted, 
pt.flg_inactive
from playground.stg_portal_properties__ct_prep_time_mp pt
where pt.flg_deleted = 0
and  pt.flg_inactive = 0 
