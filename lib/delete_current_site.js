if (current_site_index.value != -1) {
//if (current_site.value != null) {
  //console.log(current_site.value);
  var sites = draft_sites.value;
  var siteIndex = current_site_index.value;
  const deletedSiteCode = sites[siteIndex].site_code;
  //var siteIndex = sites.findIndex((element) => element.site_code == current_site.value.site_code);
  if (siteIndex != -1 && siteIndex < sites.length) {
    //console.log(siteIndex);
    sites.splice(siteIndex, 1);
    //sites[siteIndex];
    //console.log(sites);
    draft_sites.setValue(sites);

    if (sites.length == 0) {
      //current_site.setValue(null); 
      current_site_index.setValue(-1);
    } else {
      //current_site.setValue(sites[sites.length - 1]);
      current_site_index.setValue(sites.length - 1);
      site_tabs.setValue(sites[sites.length - 1].site_code);
    }
    //console.log(current_site.value);

    var d = draft.value;
    d.Sites = sites;
    // reset FBA 
    if (deletedSiteCode == "AM01") {
      d.FBAProduct = 0;
    }
    draft.setValue(d);
    localStorage.setValue("draft", d);
  }
}