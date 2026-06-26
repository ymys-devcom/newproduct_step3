var sites = draft_sites.value;
for (let i = 0; i < sites.length; i++){
  sites[i].buyer = draft.value.Buyer;
}
draft_sites.setValue(sites);