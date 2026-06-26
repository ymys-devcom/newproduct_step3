<GlobalFunctions>
  <Folder id="Sites">
    <State
      id="current_site_index"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="-1"
    />
    <State
      id="draft_sites"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="{{draft.value.Sites}}"
    />
    <JavascriptQuery
      id="delete_current_site"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      notificationDuration={4.5}
      query={include("./lib/delete_current_site.js", "string")}
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <JavascriptQuery
      id="update_sites_product"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      notificationDuration={4.5}
      query={include("./lib/update_sites_product.js", "string")}
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <JavascriptQuery
      id="update_sites_buyer"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      notificationDuration={4.5}
      query={include("./lib/update_sites_buyer.js", "string")}
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <JavascriptQuery
      id="init_sites_from_db"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isMultiplayerEdited={false}
      notificationDuration={4.5}
      query={include("./lib/init_sites_from_db.js", "string")}
      resourceName="JavascriptQuery"
      runWhenPageLoads={true}
      runWhenPageLoadsDelay="100"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <State
      id="site_to_add"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <JavascriptQuery
      id="add_site"
      confirmationMessage="Please confirm buyer approved second warehouse/product site for this product that has estimated cost > ${{draft.value.PriceList}}"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      notificationDuration={4.5}
      query={include("./lib/add_site.js", "string")}
      requireConfirmation={
        '{{site_to_add.value == "UT01" && draft.value.PriceList > 350}}'
      }
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <JavascriptQuery
      id="update_sites_special_order"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isMultiplayerEdited={false}
      notificationDuration={4.5}
      query={include("./lib/update_sites_special_order.js", "string")}
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <JavascriptQuery
      id="update_site_from_ui"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      notificationDuration={4.5}
      query={include("./lib/update_site_from_ui.js", "string")}
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
  </Folder>
  <Folder id="Lookups">
    <SqlQueryUnified
      id="query_reorder_modes"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_reorder_modes_get"
      playgroundQueryUuid="2866daad-6cb0-4278-b784-cec7e7a8b9d4"
      query={include("./lib/query_reorder_modes.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_suggestions"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_suggestion_types_get"
      playgroundQueryUuid="e854fdc2-283e-4603-824c-ee784f54eb72"
      query={include("./lib/query_suggestions.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_categories"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_categories_get"
      playgroundQueryUuid="7f079d51-bc65-4ac7-a389-82466e9d3a1b"
      query={include("./lib/query_categories.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_sites"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_sites_get"
      playgroundQueryUuid="be759876-6617-4331-bd1b-5c92b63ea910"
      query={include("./lib/query_sites.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_abc_classes"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_abc_classes_get"
      playgroundQueryUuid="54d2b712-3508-4535-8690-deec9e4eeb14"
      query={include("./lib/query_abc_classes.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_buyers"
      cacheKeyTtl="86400"
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_buyers_get"
      playgroundQueryUuid="12f477f7-174c-4491-840f-43a14fc62124"
      query={include("./lib/query_buyers.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.33.7"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      warningCodes={[]}
    />
  </Folder>
  <State
    id="draftID"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{ draft.value.ProductDraftID != null ? draft.value.ProductDraftID : -1 }}"
  />
  <State
    id="current_state"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value={'{{ draft.value.State != undefined ? draft.value.State : "Draft" }}'}
  />
  <State
    id="draft"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{ localStorage.values.draft != undefined ? localStorage.values.draft : {} }}"
  />
  <State
    id="is_loading"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="false"
  />
  <JavascriptQuery
    id="update_draft_from_ui"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/update_draft_from_ui.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <SqlTransformQuery
    id="refresh_lookups"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    query={include("./lib/refresh_lookups.sql", "string")}
    resourceName="SQL Transforms"
    resourceTypeOverride=""
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="a8a69836"
      event="success"
      method="run"
      params={{
        ordered: [
          {
            src: "query_abc_classes.invalidateCache();\nquery_buyers.invalidateCache();\nquery_categories.invalidateCache();\nquery_reorder_modes.invalidateCache();\nquery_sites.invalidateCache();\nquery_suggestions.invalidateCache();\nquery_abc_classes.trigger();\nquery_buyers.trigger();\nquery_categories.trigger();\nquery_reorder_modes.trigger();\nquery_sites.trigger();\nquery_suggestions.trigger();\n",
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
  </SqlTransformQuery>
  <JavascriptQuery
    id="move_next"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/move_next.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <SqlQueryUnified
    id="query_draft_update"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [
        { InsuranceLiabilityCode: "{{draft.value.InsuranceLiabilityCode}}" },
        {
          SupplierCasePackQuantity: "{{draft.value.SupplierCasePackQuantity}}",
        },
        { ProductStatus: "{{draft.value.ProductStatus}}" },
        { AccountingCode: "{{draft.value.AccountingCode}}" },
        { FreightPercent: "{{draft.value.FreightPercent}}" },
        { Priority: "{{draft.value.Priority}}" },
        { MSRP: "{{draft.value.MSRP}}" },
        { DLXLineNo: "{{draft.value.DLXLineNo}}" },
        { ParentID: "{{draft.value.ParentID}}" },
        { Width: "{{draft.value.Width}}" },
        { Length: "{{draft.value.Length}}" },
        { DLXPartUnit: "EA" },
        { Height: "{{draft.value.Height}}" },
        { PriceList: "{{draft.value.PriceList}}" },
        { Brand: "{{draft.value.Brand}}" },
        { ProductType: "{{draft.value.ProductType}}" },
        { IsHazmat: "{{draft.value.IsHazmat}}" },
        { ECCN: "{{draft.value.ECCN}}" },
        { SpecialOrderWeeks: "{{draft.value.SpecialOrderWeeks}}" },
        { FBAProduct: "{{draft.value.FBAProduct}}" },
        { CasePackUOM: "EA" },
        { ProductSubType: "{{draft.value.ProductSubType}}" },
        { ChangedBy: "{{ current_user.fullName }}" },
        { MPN: "{{draft.value.MPN}}" },
        {
          SupplierInsuranceLiabilityCode:
            "{{draft.value.InsuranceLiabilityCode}}",
        },
        { ItemType: "{{draft.value.ItemType}}" },
        { ProductDraftID: "{{draft.value.ProductDraftID}}" },
        { IsImported: "{{draft.value.IsImported}}" },
        {
          ChangedDateTime: "{{ moment().utc().format('YYYY-MM-DD HH:mm:ss') }}",
        },
        { DistributionZone: "{{draft.value.DistributionZone}}" },
        { DLXBarcode: "{{draft.value.DLXBarcode}}" },
        { AmazonOnly: "{{draft.value.AmazonOnly}}" },
        { Currency: "{{draft.value.Currency}}" },
        { PackStockConv: "{{draft.value.PackStockConv}}" },
        { ETA: "{{draft.value.ETA}}" },
        { IssuePack: "{{draft.value.IssuePack}}" },
        { CountryOfOrigin: "{{draft.value.CountryOfOrigin}}" },
        { Buyer: "{{draft.value.Buyer}}" },
        { AssemblyTime: "{{ draft.value.AssemblyTime }}" },
        { Caliber: "{{draft.value.Caliber}}" },
        { BrandCode: "{{draft.value.SoldOn}}" },
        { AVPrice: "{{draft.value.AVPrice}}" },
        { SupplierNumber: "{{draft.value.SupplierNumber}}" },
        { DimensionalUnit: "{{draft.value.DimensionalUnit}}" },
        { WAOnly: "{{draft.value.WAOnly}}" },
        { ItemModel: "{{draft.value.ItemModel}}" },
        { Description2: "{{draft.value.Description2}}" },
        { HTC: "{{draft.value.HTC}}" },
        { LandedCost: "{{draft.value.LandedCost}}" },
        { SAGEOnly: "{{draft.value.SAGEOnly}}" },
        { IsCouponAllowed: "{{draft.value.IsCouponAllowed}}" },
        { HazMatUN: "{{draft.value.HazMatUN}}" },
        { CustomsDutyRate: "{{draft.value.CustomsDutyRate}}" },
        { Weight: "{{draft.value.Weight}}" },
        { SellingPrice: "{{draft.value.SellingPrice}}" },
        { Condition: "{{draft.value.Condition}}" },
        { BarcodeX3: "{{draft.value.BarcodeX3}}" },
        { WeightUOM: "{{draft.value.WeightUOM}}" },
        { SalesChannels: "{{ draft.value.SalesChannels }}" },
        { ITAR: "{{draft.value.ITAR}}" },
        { ProductCode: "{{draft.value.ProductCode}}" },
        { Description: "{{draft.value.Description}}" },
        { ProductSites: "{{ JSON.stringify(draft.value.Sites) }}" },
        { Category: "{{draft.value.Category}}" },
        { CanadaAdmissible: "{{draft.value.CanadaAdmissible}}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_draft_update"
    playgroundQueryUuid="27250d76-f91d-4f84-b8b8-286265843d82"
    query={include("./lib/query_draft_update.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.33.7"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  />
</GlobalFunctions>
