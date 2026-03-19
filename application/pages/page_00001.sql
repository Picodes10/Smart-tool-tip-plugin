prompt --application/pages/page_00001
begin
--   Manifest
--     PAGE: 00001
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>19181096429014586
,p_default_application_id=>122
,p_default_id_offset=>0
,p_default_owner=>'WKSP_KOVLEARN'
);
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Plugin'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(33431712212780224)
,p_plug_name=>'Test'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>10
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(38892731331182104)
,p_plug_name=>'Plugin'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2674017834225413037
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(33431894890780225)
,p_name=>'P1_TEST'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(33431712212780224)
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'PLUGIN_SMART.TOOLTIP.PLUGIN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', 'Hover',
  'attribute_02', 'Top',
  'attribute_03', '#bb7272',
  'attribute_04', '#1c1414',
  'attribute_05', ' <strong>Salary Information</strong><br>Includes base pay + allowances',
  'attribute_06', 'Y',
  'attribute_07', '0',
  'attribute_08', '5000',
  'attribute_09', 'FADE',
  'attribute_10', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(33432285220780229)
,p_name=>'P1_NEW'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(33431712212780224)
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'PLUGIN_SMART.TOOLTIP.PLUGIN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', 'Click',
  'attribute_02', 'Right',
  'attribute_03', '#333333',
  'attribute_04', '#ffffff',
  'attribute_05', 'ABC',
  'attribute_06', 'Y',
  'attribute_07', '0',
  'attribute_08', '5000',
  'attribute_09', 'FADE',
  'attribute_10', 'Y')).to_clob
);
wwv_flow_imp.component_end;
end;
/
