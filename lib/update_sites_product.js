var sites = draft_sites.value;
for (let i = 0; i < sites.length; i++){
  sites[i].product_code = draft.value.ProductCode;
}
draft_sites.setValue(sites);