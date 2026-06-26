function validateSites() {
  const sites = draft_sites.value;
  console.log("sites validate: ", sites);
  //console.log("sites validate: ");
  for (var i in sites) {
    if (sites[i].product_code == null || sites[i].buyer == null || sites[i].abc_class == null || sites[i].suggestion_type == null || 
       ((sites[i].abc_class != "7" && sites[i].site_code != "AM01" && draft.value.ItemType != "CBOM" && draft.value.ItemType != "PBOM" ) && (
        sites[i].eoq == null || sites[i].max_stock == null || sites[i].safety_stock == null || sites[i].reorder_threshold == null))) {
      console.log("bad site: " + i);
      return i;
    } 
  }
  return -1;
}


var appID = "898d3968-1cdf-11ef-85f5-7bd7adeb242c";
switch (steps.selectedIndex) {
  case 0: 
    appID = "6abdc46c-1cdf-11ef-acc3-d7a0eda619af"; 
    break;
  case 1: 
    appID = "7193db28-1cdf-11ef-84dd-039d8b6046e1"; 
    break;
  case 2: 
    if (draft.value.DistributionZone == "I" || draft.value.SAGEOnly == true) {
      appID = "898d3968-1cdf-11ef-85f5-7bd7adeb242c"; 
    } else {
      appID = "853d5618-1cdf-11ef-84dd-bf18abdfbc52"; 
    }
    //appID = "80bc7902-1cdf-11ef-84dd-8731e4e2d072"; 
    break;
  case 3: 
    appID = "853d5618-1cdf-11ef-84dd-bf18abdfbc52"; 
    break;
  default: 
    appID = "898d3968-1cdf-11ef-85f5-7bd7adeb242c"; 
    break;
}

//await update_site_from_ui.trigger();
await update_draft_from_ui.trigger();
//steppedContainer.showNextVisibleView();
const formValidated = await form_site.validate();
const badSite = validateSites();
if (!formValidated) {
  is_loading.setValue(false);
  modalFormValidation.show();
  localStorage.setValue("isValidStep3", false);
} else if (badSite != -1) {
  await current_site_index.setValue(badSite);
  await form_site.validate();
  is_loading.setValue(false);
  modalFormValidation.show();
  localStorage.setValue("isValidStep3", false);
} else {
  await localStorage.setValue("isValidStep3", true);
  utils.openApp(appID, {queryParams: {_embed: "true"}});

}
