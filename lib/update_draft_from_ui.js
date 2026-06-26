var sites = draft_sites.value;
//await update_site_from_ui.trigger();

for (var i in sites) {
  const abc_display = query_abc_classes.dataArray[0].SageDescription[query_abc_classes.dataArray[0].SageCode.indexOf(sites[i].abc_class)];
  const reorder_display = query_reorder_modes.dataArray[0].SageDescription[query_reorder_modes.dataArray[0].SageCode.indexOf(sites[i].reorder_mode)];
  const suggestion_display = query_suggestions.dataArray[0].SageDescription[query_suggestions.dataArray[0].SageCode.indexOf(sites[i].suggestion_type)];

  if (sites[i].buyer === undefined || 
      sites[i].buyer === null) {
    sites[i].buyer = draft.value.Buyer;
  } 
  sites[i].abc_class_display = abc_display;
  sites[i].reorder_mode_display = reorder_display;
  sites[i].suggestion_type_display = suggestion_display;
}
await draft_sites.setValue(sites);

let d = draft.value;
// store old value for comparison
const preSO = d.IsSpecialOrder;
// update from UI components
d.Sites = sites; //  draft_sites.value; 
d.IsSpecialOrder = sites != null && sites.length > 0 && sites.findIndex((s) => s.abc_class == "7") >= 0;
if (!d.IsSpecialOrder && d.IsSpecialOrder != preSO) {
  d.SpecialOrderWeeks = null;
}
await draft.setValue(d);
//console.log(draft.value);

//localStorage.clear();
// TODO: implement storing drafts as array and loading by uuid from url params

localStorage.setValue("draft", d);

if (draftID.value > 0) {
  await query_draft_update.trigger();
}

//console.log(localStorage.values.draft);