var sites = draft_sites.value;
for (let i = 0; i < sites.length; i++) {
  if (is_special_order.value == 1) {
    sites[i].abc_class = "7";
    sites[i].suggestion_type = "1";
    sites[i].eoq = null;
    sites[i].max_stock = null;
    sites[i].safety_stock = null;
    sites[i].reorder_threshold = null;
  } else {
    sites[i].abc_class = "3";
    sites[i].suggestion_type = "2";
  }
}
draft_sites.setValue(sites);