var sites = draft_sites.value;
var siteCode = site_to_add.value;

if (siteCode != null && sites.findIndex((element) => element.site_code == siteCode) == -1) {  

  var location = "";
  var location2 = "";
  var location3 = "";
  var locationCode = "";
  var locationCode2 = "";
  var locationCode3 = "";
  var r_loc = "";
  var r_loc_type = "";

  switch (siteCode) {
  case 'AM01':
    location = "";
    location2 = "";
    location3 = "";
    locationCode = "*";
    locationCode2 = "*";
    locationCode3 = "*";
    break;
  case 'OH01':
    // defaults
    location = "*";
    location2 = "*";
    location3 = "*";
    locationCode = "LANE";
    locationCode2 = "BACK2";
    locationCode3 = "STOC2";
    
    // overrrides
    if (draft.value.ItemType == 'MAN') {
      location = "LANE01";
      r_loc = "RECV02";
      r_loc_type = "RECV";
    } else if (draft.value.ItemType == 'PBOM') {
      location = "WCA004";
      locationCode = "WC";
      r_loc = "RECV02";
      r_loc_type = "RECV";
    }
    break;
  case 'UT01':
    location = "";
    location2 = "";
    location3 = "";
    locationCode = "STOCK";
    locationCode2 = "STOCK";
    locationCode3 = "*";
    break;
  }

  const abc_value = "3"; //siteCode == "AM01" || draft.value.ItemType == "PBOM" /*|| draft.value.ItemType == "CBOM"*/ ? "4" : "3";
  const reorder_value = draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM" ? "1" : "4";
  const suggestion_value = siteCode == "AM01" ? "4" : (draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM" ? "1" : "2");
  const reorder_display = query_reorder_modes.dataArray[0].SageDescription[query_reorder_modes.dataArray[0].SageCode.indexOf(reorder_value)];
  const suggestion_display = query_suggestions.dataArray[0].SageDescription[query_suggestions.dataArray[0].SageCode.indexOf(suggestion_value)];
  
  var new_site = {site_code: siteCode, product_code: draft.value.ProductCode, buyer: draft.value.Buyer, abc_class: abc_value, suggestion_type: suggestion_value, suggestion_type_display: suggestion_display, eoq: null, max_stock: null, safety_stock: null, reorder_threshold: null, reorder_mode: reorder_value, reorder_mode_display: reorder_display, default_location: location, default_location_code: locationCode, default_location2: location2, default_location_code2: locationCode2, default_location3: location3, default_location_code3: locationCode3, ret_location: r_loc, ret_location_code: r_loc_type};
  
  //sites.splice(sites.length - 1, 0, new_site);

  sites.push(new_site);

  //current_site.setValue(new_site);
  current_site_index.setValue(sites.length - 1);
  draft_sites.setValue(sites);
  site_tabs.setValue(siteCode);
  site_to_add.setValue(null);
}

