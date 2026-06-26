var sites = draft_sites.value;
console.log("site before update", sites);
// update current site on UI
if (current_site_index.value != -1 && current_site_index.value < draft_sites.value.length) { 
  sites[current_site_index.value].abc_class = abc_class.value;
  sites[current_site_index.value].abc_class_display = abc_class.selectedLabel;
  
  sites[current_site_index.value].suggestion_type = suggestion_type.value;
  sites[current_site_index.value].suggestion_type_display = suggestion_type.selectedLabel;
  
  sites[current_site_index.value].reorder_mode = reorder_mode.value;
  sites[current_site_index.value].reorder_mode_display = reorder_mode.selectedLabel;

  sites[current_site_index.value].eoq = eoq.value;
  sites[current_site_index.value].max_stock = max_stock.value;
  sites[current_site_index.value].safety_stock = safety_stock.value;
  sites[current_site_index.value].reorder_threshold = reorder_threshold.value;
  console.log("current site", sites[current_site_index.value]);
}

await draft_sites.setValue(sites);
console.log("site after update", sites);