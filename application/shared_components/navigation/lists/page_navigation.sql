prompt --application/shared_components/navigation/lists/page_navigation
begin
--   Manifest
--     LIST: Page Navigation
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>19181096429014586
,p_default_application_id=>122
,p_default_id_offset=>0
,p_default_owner=>'WKSP_KOVLEARN'
);
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(38896381278182221)
,p_name=>'Page Navigation'
,p_list_status=>'PUBLIC'
,p_version_scn=>39463110126786
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(38896750711182222)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Map'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-map-marker'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp.component_end;
end;
/
