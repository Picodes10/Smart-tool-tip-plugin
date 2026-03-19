prompt --application/shared_components/plugins/item_type/smart_tooltip_plugin
begin
--   Manifest
--     PLUGIN: SMART.TOOLTIP.PLUGIN
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>19181096429014586
,p_default_application_id=>122
,p_default_id_offset=>0
,p_default_owner=>'WKSP_KOVLEARN'
);
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(39130721251690664)
,p_plugin_type=>'ITEM TYPE'
,p_name=>'SMART.TOOLTIP.PLUGIN'
,p_display_name=>'Smart Tooltip Plugin'
,p_supported_component_types=>'APEX_APPLICATION_PAGE_ITEMS:APEX_APPL_PAGE_IG_COLUMNS'
,p_image_prefix => nvl(wwv_flow_application_install.get_static_plugin_file_prefix('ITEM TYPE','SMART.TOOLTIP.PLUGIN'),'')
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'PROCEDURE render_smart_tooltip (',
'  p_item   IN            apex_plugin.t_item,',
'  p_plugin IN            apex_plugin.t_plugin,',
'  p_param  IN            apex_plugin.t_item_render_param,',
'  p_result IN OUT NOCOPY apex_plugin.t_item_render_result',
')',
'IS',
'  l_trigger   VARCHAR2(20)   := NVL(LOWER(p_item.attribute_01), ''hover'');',
'  l_position  VARCHAR2(20)   := NVL(LOWER(p_item.attribute_02), ''top'');',
'  l_bg        VARCHAR2(20)   := NVL(p_item.attribute_03, ''#333333'');',
'  l_fg        VARCHAR2(20)   := NVL(p_item.attribute_04, ''#ffffff'');',
'  l_content   VARCHAR2(4000) := NVL(p_item.attribute_05, ''Tooltip text here'');',
'  l_anim      VARCHAR2(10)   := NVL(LOWER(p_item.attribute_09), ''fade'');',
'  l_autoclose NUMBER         := NVL(TO_NUMBER(p_item.attribute_08), 0);',
'  l_trigger_attr VARCHAR2(10);',
'  l_id        VARCHAR2(200)  := p_item.id;',
'  l_label     VARCHAR2(4000);',
'',
'BEGIN',
'',
'  l_label := CASE WHEN p_param.value IS NOT NULL',
'                  THEN apex_escape.html(p_param.value)',
'                  ELSE ''&#9432;''',
'             END;',
'',
'  l_trigger_attr := CASE WHEN l_trigger = ''click'' THEN ''click'' ELSE ''hover'' END;',
'',
'  ----------------------------------------------------------------',
'  -- STEP 1: CSS (injected once, guarded by element id check)',
'  ----------------------------------------------------------------',
'  htp.p(''<script>'');',
'  htp.p(''(function(){'');',
'  htp.p(''  if(document.getElementById("_stt_css")){return;}'');',
'  htp.p(''  var s=document.createElement("style");'');',
'  htp.p(''  s.id="_stt_css";'');',
'  htp.p(''  s.innerHTML='');',
'  htp.p(''    ".stt-trigger{cursor:pointer;display:inline-block;vertical-align:middle;font-size:16px;}"'');',
'  htp.p(''   +".stt-trigger:focus{outline:2px solid #0066cc;outline-offset:2px;}"'');',
'  htp.p(''   +"#_stt_box{position:fixed;display:none;padding:10px 14px;border-radius:6px;"'');',
'  htp.p(''   +"font-size:13px;line-height:1.6;max-width:280px;"'');',
'  htp.p(''   +"z-index:2147483647;box-shadow:0 6px 20px rgba(0,0,0,0.35);"'');',
'  htp.p(''   +"word-wrap:break-word;font-family:Arial,sans-serif;}"'');',
'  htp.p(''   +"#_stt_arrow{position:absolute;width:0;height:0;border-style:solid;}";'');',
'  htp.p(''  document.head.appendChild(s);'');',
'  htp.p(''}());'');',
'  htp.p(''</script>'');',
'',
'  ----------------------------------------------------------------',
'  -- STEP 2: Core JS functions (guarded, defined once on window)',
'  --         _sttShow reads config from data-* attributes.',
unistr('  --         NO inline JS object \2014 zero quoting issues.'),
'  ----------------------------------------------------------------',
'  htp.p(''<script>'');',
'  htp.p(''(function(){'');',
'  htp.p(''  if(typeof window._sttShow!=="undefined"){return;}'');',
'',
'  htp.p(''  function _getBox(){'');',
'  htp.p(''    var b=document.getElementById("_stt_box");'');',
'  htp.p(''    if(!b){'');',
'  htp.p(''      b=document.createElement("div");'');',
'  htp.p(''      b.id="_stt_box";'');',
'  htp.p(''      var ar=document.createElement("div");'');',
'  htp.p(''      ar.id="_stt_arrow";'');',
'  htp.p(''      b.appendChild(ar);'');',
'  htp.p(''      var bd=document.createElement("div");'');',
'  htp.p(''      bd.id="_stt_body";'');',
'  htp.p(''      b.appendChild(bd);'');',
'  htp.p(''      document.body.appendChild(b);'');',
'  htp.p(''    }'');',
'  htp.p(''    return b;'');',
'  htp.p(''  }'');',
'',
'  htp.p(''  function _place(el,pos,bg){'');',
'  htp.p(''    var b=_getBox();'');',
'  htp.p(''    var r=el.getBoundingClientRect();'');',
'  htp.p(''    b.style.visibility="hidden";'');',
'  htp.p(''    b.style.display="block";'');',
'  htp.p(''    var bW=b.offsetWidth||220;'');',
'  htp.p(''    var bH=b.offsetHeight||44;'');',
'  htp.p(''    b.style.visibility="";'');',
'  htp.p(''    b.style.display="none";'');',
'  htp.p(''    var wW=window.innerWidth;'');',
'  htp.p(''    var wH=window.innerHeight;'');',
'  htp.p(''    var t,l;'');',
'  htp.p(''    var ar=document.getElementById("_stt_arrow");'');',
'  htp.p(''    ar.style.cssText="position:absolute;width:0;height:0;border-style:solid;";'');',
'  htp.p(''    if(pos==="auto"){pos=r.top>bH+16?"top":"bottom";}'');',
'  htp.p(''    if(pos==="top"){'');',
'  htp.p(''      t=r.top-bH-10;'');',
'  htp.p(''      l=r.left+(r.width-bW)/2;'');',
'  htp.p(''      ar.style.bottom="-6px";'');',
'  htp.p(''      ar.style.left="50%";'');',
'  htp.p(''      ar.style.marginLeft="-6px";'');',
'  htp.p(''      ar.style.borderWidth="6px 6px 0 6px";'');',
'  htp.p(''      ar.style.borderColor=bg+" transparent transparent transparent";'');',
'  htp.p(''    }else if(pos==="bottom"){'');',
'  htp.p(''      t=r.bottom+10;'');',
'  htp.p(''      l=r.left+(r.width-bW)/2;'');',
'  htp.p(''      ar.style.top="-6px";'');',
'  htp.p(''      ar.style.left="50%";'');',
'  htp.p(''      ar.style.marginLeft="-6px";'');',
'  htp.p(''      ar.style.borderWidth="0 6px 6px 6px";'');',
'  htp.p(''      ar.style.borderColor="transparent transparent "+bg+" transparent";'');',
'  htp.p(''    }else if(pos==="left"){'');',
'  htp.p(''      t=r.top+(r.height-bH)/2;'');',
'  htp.p(''      l=r.left-bW-10;'');',
'  htp.p(''      ar.style.top="50%";'');',
'  htp.p(''      ar.style.right="-6px";'');',
'  htp.p(''      ar.style.marginTop="-6px";'');',
'  htp.p(''      ar.style.borderWidth="6px 0 6px 6px";'');',
'  htp.p(''      ar.style.borderColor="transparent transparent transparent "+bg;'');',
'  htp.p(''    }else{'');',
'  htp.p(''      t=r.top+(r.height-bH)/2;'');',
'  htp.p(''      l=r.right+10;'');',
'  htp.p(''      ar.style.top="50%";'');',
'  htp.p(''      ar.style.left="-6px";'');',
'  htp.p(''      ar.style.marginTop="-6px";'');',
'  htp.p(''      ar.style.borderWidth="6px 6px 6px 0";'');',
'  htp.p(''      ar.style.borderColor="transparent "+bg+" transparent transparent";'');',
'  htp.p(''    }'');',
'  htp.p(''    l=Math.max(5,Math.min(l,wW-bW-5));'');',
'  htp.p(''    t=Math.max(5,Math.min(t,wH-bH-5));'');',
'  htp.p(''    b.style.left=l+"px";'');',
'  htp.p(''    b.style.top=t+"px";'');',
'  htp.p(''  }'');',
'',
unistr('  -- _sttShow reads everything from data-* attributes \2014 no inline JS object'),
'  htp.p(''  window._sttShow=function(el){'');',
'  htp.p(''    clearTimeout(window._sttHT);'');',
'  htp.p(''    clearTimeout(window._sttAT);'');',
'  htp.p(''    var content = el.getAttribute("data-stt-content");'');',
'  htp.p(''    var pos     = el.getAttribute("data-stt-pos")     ||"top";'');',
'  htp.p(''    var bg      = el.getAttribute("data-stt-bg")      ||"#333";'');',
'  htp.p(''    var fg      = el.getAttribute("data-stt-fg")      ||"#fff";'');',
'  htp.p(''    var anim    = el.getAttribute("data-stt-anim")    ||"fade";'');',
'  htp.p(''    var ac      = parseInt(el.getAttribute("data-stt-ac")||"0",10);'');',
'  htp.p(''    var b=_getBox();'');',
'  htp.p(''    b.style.backgroundColor=bg;'');',
'  htp.p(''    b.style.color=fg;'');',
'  htp.p(''    document.getElementById("_stt_body").innerHTML=content;'');',
'  htp.p(''    _place(el,pos,bg);'');',
'  htp.p(''    b.style.display="block";'');',
'  htp.p(''    if(anim==="fade"){'');',
'  htp.p(''      b.style.transition="opacity 0.2s ease";'');',
'  htp.p(''      b.style.opacity="0";'');',
'  htp.p(''      setTimeout(function(){b.style.opacity="1";},10);'');',
'  htp.p(''    }else{'');',
'  htp.p(''      b.style.transition="";'');',
'  htp.p(''      b.style.opacity="1";'');',
'  htp.p(''    }'');',
'  htp.p(''    if(ac>0){'');',
'  htp.p(''      window._sttAT=setTimeout(function(){window._sttHide();},ac);'');',
'  htp.p(''    }'');',
'  htp.p(''  };'');',
'',
'  htp.p(''  window._sttHide=function(){'');',
'  htp.p(''    clearTimeout(window._sttAT);'');',
'  htp.p(''    var b=document.getElementById("_stt_box");'');',
'  htp.p(''    if(!b||b.style.display==="none"){return;}'');',
'  htp.p(''    b.style.transition="opacity 0.15s ease";'');',
'  htp.p(''    b.style.opacity="0";'');',
'  htp.p(''    window._sttHT=setTimeout(function(){'');',
'  htp.p(''      b.style.display="none";'');',
'  htp.p(''    },160);'');',
'  htp.p(''  };'');',
'',
'  htp.p(''  window._sttToggle=function(el){'');',
'  htp.p(''    var b=document.getElementById("_stt_box");'');',
'  htp.p(''    if(b&&b.style.display==="block"){'');',
'  htp.p(''      window._sttHide();'');',
'  htp.p(''    }else{'');',
'  htp.p(''      window._sttShow(el);'');',
'  htp.p(''    }'');',
'  htp.p(''  };'');',
'',
'  htp.p(''}());'');',
'  htp.p(''</script>'');',
'',
'  ----------------------------------------------------------------',
'  -- STEP 3: Render trigger element',
'  --   Content goes into data-stt-content (HTML-attribute-escaped).',
unistr('  --   Event handlers are just _sttShow(this) \2014 no inline config.'),
'  --   This completely eliminates all quoting collision.',
'  ----------------------------------------------------------------',
'  IF l_trigger_attr = ''hover'' THEN',
'    htp.p(''<span''',
'       || '' id="''               || apex_escape.html_attribute(l_id)       || ''"''',
'       || '' class="stt-trigger"''',
'       || '' tabindex="0"''',
'       || '' role="button"''',
'       || '' aria-label="More information"''',
'       || '' data-stt-content="'' || apex_escape.html_attribute(l_content)  || ''"''',
'       || '' data-stt-pos="''     || apex_escape.html_attribute(l_position) || ''"''',
'       || '' data-stt-bg="''      || apex_escape.html_attribute(l_bg)       || ''"''',
'       || '' data-stt-fg="''      || apex_escape.html_attribute(l_fg)       || ''"''',
'       || '' data-stt-anim="''    || apex_escape.html_attribute(l_anim)     || ''"''',
'       || '' data-stt-ac="''      || TO_CHAR(l_autoclose)                   || ''"''',
'       || '' onmouseenter="_sttShow(this)"''',
'       || '' onmouseleave="_sttHide()"''',
'       || '' onfocus="_sttShow(this)"''',
'       || '' onblur="_sttHide()"''',
'       || ''>''',
'       || l_label',
'       || ''</span>'');',
'  ELSE',
'    htp.p(''<span''',
'       || '' id="''               || apex_escape.html_attribute(l_id)       || ''"''',
'       || '' class="stt-trigger"''',
'       || '' tabindex="0"''',
'       || '' role="button"''',
'       || '' aria-label="More information"''',
'       || '' data-stt-content="'' || apex_escape.html_attribute(l_content)  || ''"''',
'       || '' data-stt-pos="''     || apex_escape.html_attribute(l_position) || ''"''',
'       || '' data-stt-bg="''      || apex_escape.html_attribute(l_bg)       || ''"''',
'       || '' data-stt-fg="''      || apex_escape.html_attribute(l_fg)       || ''"''',
'       || '' data-stt-anim="''    || apex_escape.html_attribute(l_anim)     || ''"''',
'       || '' data-stt-ac="''      || TO_CHAR(l_autoclose)                   || ''"''',
'       || '' onclick="_sttToggle(this)"''',
'       || ''>''',
'       || l_label',
'       || ''</span>'');',
'  END IF;',
'',
'END render_smart_tooltip;',
''))
,p_api_version=>3
,p_render_function=>'render_smart_tooltip'
,p_substitute_attributes=>true
,p_version_scn=>39463476771968
,p_subscribe_plugin_settings=>true
,p_version_identifier=>'1.0'
,p_files_version=>22
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39131450903746119)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'attribute_01'
,p_prompt=>'Trigger Mode'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'HOVER'
,p_supported_component_types=>'APEX_APPLICATION_PAGE_ITEMS:APEX_APPL_PAGE_IG_COLUMNS'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39131742541806176)
,p_plugin_attribute_id=>wwv_flow_imp.id(39131450903746119)
,p_display_sequence=>10
,p_display_value=>'HOVER'
,p_return_value=>'Hover'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39132145519808202)
,p_plugin_attribute_id=>wwv_flow_imp.id(39131450903746119)
,p_display_sequence=>20
,p_display_value=>'CLICK'
,p_return_value=>'Click'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39132749222844009)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_static_id=>'attribute_02'
,p_prompt=>'Position'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'TOP'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39133061482853657)
,p_plugin_attribute_id=>wwv_flow_imp.id(39132749222844009)
,p_display_sequence=>10
,p_display_value=>'TOP'
,p_return_value=>'Top'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39133479206855788)
,p_plugin_attribute_id=>wwv_flow_imp.id(39132749222844009)
,p_display_sequence=>20
,p_display_value=>'BOTTOM'
,p_return_value=>'Bottom'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39133831613857295)
,p_plugin_attribute_id=>wwv_flow_imp.id(39132749222844009)
,p_display_sequence=>30
,p_display_value=>'LEFT'
,p_return_value=>'Left'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39134279924858393)
,p_plugin_attribute_id=>wwv_flow_imp.id(39132749222844009)
,p_display_sequence=>40
,p_display_value=>'RIGHT'
,p_return_value=>'Right'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39134644577859265)
,p_plugin_attribute_id=>wwv_flow_imp.id(39132749222844009)
,p_display_sequence=>50
,p_display_value=>'AUTO'
,p_return_value=>'Auto'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39135435518866533)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_static_id=>'attribute_03'
,p_prompt=>'Background Color'
,p_attribute_type=>'COLOR'
,p_is_required=>true
,p_default_value=>'#333333'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39136230539993840)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_static_id=>'attribute_04'
,p_prompt=>'Text Color'
,p_attribute_type=>'COLOR'
,p_is_required=>false
,p_default_value=>'#ffffff'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39136837636001236)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_static_id=>'attribute_05'
,p_prompt=>'Tooltip Content'
,p_attribute_type=>'TEXTAREA'
,p_is_required=>true
,p_is_translatable=>false
,p_help_text=>'HTML content to display in tooltip'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39137185450007125)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_static_id=>'attribute_06'
,p_prompt=>'Show Arrow'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39137432438009568)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>70
,p_static_id=>'attribute_07'
,p_prompt=>'Trigger Delay (ms)'
,p_attribute_type=>'NUMBER'
,p_is_required=>false
,p_default_value=>'0'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39137750212012794)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_static_id=>'attribute_08'
,p_prompt=>'Auto Close (ms)'
,p_attribute_type=>'NUMBER'
,p_is_required=>false
,p_default_value=>'5000'
,p_is_translatable=>false
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39138037343016349)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>9
,p_display_sequence=>90
,p_static_id=>'attribute_09'
,p_prompt=>'Animation'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_default_value=>'FADE'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39138327191017770)
,p_plugin_attribute_id=>wwv_flow_imp.id(39138037343016349)
,p_display_sequence=>10
,p_display_value=>'FADE'
,p_return_value=>'Fade'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39138787627018522)
,p_plugin_attribute_id=>wwv_flow_imp.id(39138037343016349)
,p_display_sequence=>20
,p_display_value=>'SLIDE'
,p_return_value=>'Slide'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(39139141364019369)
,p_plugin_attribute_id=>wwv_flow_imp.id(39138037343016349)
,p_display_sequence=>30
,p_display_value=>'NONE'
,p_return_value=>'None'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(39139689131024774)
,p_plugin_id=>wwv_flow_imp.id(39130721251690664)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>10
,p_display_sequence=>100
,p_static_id=>'attribute_10'
,p_prompt=>'Dismissible'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_is_translatable=>false
);
end;
/
begin
wwv_flow_imp.component_end;
end;
/
