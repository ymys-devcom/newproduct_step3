<Container
  id="steppedContainer"
  currentViewKey="{{ self.viewKeys[0] }}"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  marginType="normal"
  padding="12px"
  showBody={true}
  showFooter={true}
  showHeader={true}
  style={{ ordered: [{ background: "canvas" }] }}
>
  <Header>
    <Steps
      id="steps2"
      events={[]}
      hidden="true"
      horizontalAlign="center"
      itemMode="static"
      marginType="normal"
      showStepNumbers={true}
      style={{ ordered: [{ inactiveBackground: "rgba(183, 179, 179, 0.6)" }] }}
      targetContainerId="steppedContainer"
      value="Sites"
    >
      <Option id="66604" label="General Info (X3)" value="General" />
      <Option id="1b687" label="Shipping (X3)" value="Shipping" />
      <Option id="de2bd" label="Sites (X3)" value="Sites" />
      <Option
        id="7cec4"
        hidden={'{{draft.value.DistributionZone == "I"}}'}
        label="Web Admin"
        value="WebAdmin"
      />
      <Option
        id="9fa18"
        hidden={false}
        label="Review and Submit"
        value="Submit"
      />
    </Steps>
    <Tabs
      id="steps"
      alignment="center"
      itemMode="static"
      style={{ ordered: [{ pillBorderRadius: "16px" }] }}
      value="{{ self.values[2] }}"
    >
      <Option
        id="4220f"
        disabled="{{localStorage.values.isValidStep1 == undefined}}"
        hidden="{{ draft.value.WAOnly == true }}"
        icon={
          '{{ localStorage.values.isValidStep1 == undefined ? "/icon:bold/interface-geometric-circle-alternate" : (localStorage.values.isValidStep1 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" )}}'
        }
        iconPosition="left"
        label="General Info (X3)"
        value="General"
      />
      <Option
        id="b62d7"
        disabled="{{localStorage.values.isValidStep2 == undefined }}"
        hidden="{{ draft.value.WAOnly == true }}"
        icon={
          '{{ localStorage.values.isValidStep2 == undefined ? "/icon:bold/interface-geometric-circle-alternate" : (localStorage.values.isValidStep2 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" )}}'
        }
        iconPosition="left"
        label="Shipping (X3)"
        value="Shipping"
      />
      <Option
        id="f15f8"
        hidden="{{ draft.value.WAOnly == true }}"
        icon={
          '{{ localStorage.values.isValidStep3 == undefined ? "/icon:bold/interface-geometric-circle-alternate" : (localStorage.values.isValidStep3 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" )}}'
        }
        iconPosition="left"
        label="Sites (X3)"
        value="Sites"
      />
      <Option
        id="b215c"
        disabled={
          '{{draft.value.State == "Draft" && localStorage.values.isValidStep4 == undefined }}'
        }
        hidden={
          '{{draft.value.DistributionZone == "I" || draft.value.SAGEOnly == true}}'
        }
        icon={
          '{{ localStorage.values.isValidStep4 == undefined ? "/icon:bold/interface-geometric-circle-alternate" : (localStorage.values.isValidStep4== true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" )}}'
        }
        iconPosition="left"
        label="Web Admin"
        value="WebAdmin"
      />
      <Option
        id="6b4e8"
        disabled="{{localStorage.values.isValidStep4 == undefined }}"
        icon="bold/interface-geometric-circle-alternate"
        iconPosition="left"
        label="Review and Submit"
        value="Submit"
      />
      <Event
        id="5a322c6c"
        enabled="false"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: 'var appID = "898d3968-1cdf-11ef-85f5-7bd7adeb242c";\n\nswitch (steps.selectedIndex) {\n  case 0: \n    appID = "6abdc46c-1cdf-11ef-acc3-d7a0eda619af"; \n    break;\n  case 1: \n    appID = "7193db28-1cdf-11ef-84dd-039d8b6046e1"; \n    break;\n  case 2: \n    appID = "80bc7902-1cdf-11ef-84dd-8731e4e2d072"; \n    break;\n  case 3: \n    appID = "853d5618-1cdf-11ef-84dd-bf18abdfbc52"; \n    break;\n  default: \n    appID = "898d3968-1cdf-11ef-85f5-7bd7adeb242c"; \n    break;\n}\n\n\nconst formValidated = await form_site.validate();\nawait update_draft_from_ui.trigger();\n//steppedContainer.showNextVisibleView();\n\nif (!formValidated) {\n  is_loading.setValue(false);\n  modalFormValidation.show();\n  localStorage.setValue("isValidStep1", false);\n} else {\n  await localStorage.setValue("isValidStep1", true);\n  utils.openApp(appID, {queryParams: {_embed: "true"}});\n}\n',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="730d76b7"
        event="change"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="move_next"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Tabs>
  </Header>
  <View
    id="20d98"
    label="General Info (X3)"
    tooltip="Product Details for SAGE X3"
    viewKey="Step_1"
  >
    <Form
      id="form_site"
      data={{ ordered: [] }}
      disabled={'{{ current_state.value != "Draft" }}'}
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hoistFetching={true}
      initialData=""
      loading="{{is_loading.value}}"
      marginType="normal"
      padding="12px"
      requireValidation={true}
      resetAfterSubmit={true}
      showBody={true}
      showHeader={true}
      style={{
        ordered: [
          { border: "rgba(255, 255, 255, 1)" },
          { borderRadius: "8px" },
        ],
      }}
    >
      <Header>
        <Text
          id="formTitle4"
          marginType="normal"
          value="#### Purchase/Site Level (X3)"
          verticalAlign="center"
        />
      </Header>
      <Body>
        <SegmentedControl
          id="site_tabs"
          data="{{ draft_sites.value }}"
          formDataKey=""
          label=""
          labelPosition="top"
          marginType="normal"
          paddingType="spacious"
          style={{
            ordered: [
              { indicatorBackground: "primary" },
              { background: "surfacePrimary" },
              { labels: "primary" },
              { border: "primary" },
            ],
          }}
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].site_code != "" ? draft_sites.value[current_site_index.value].site_code : "" }}'
          }
          values="{{ item.site_code }}"
        >
          <Event
            id="268e258f"
            event="change"
            method="run"
            params={{
              ordered: [
                {
                  src: "await update_site_from_ui.trigger();\ncurrent_site_index.setValue(site_tabs.selectedIndex);",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </SegmentedControl>
        <Button
          id="delete_site_button2"
          disabled="{{ current_site_index.value == -1 }}"
          marginType="normal"
          style={{ ordered: [{ border: "danger" }, { label: "primary" }] }}
          styleVariant="outline"
          text="Delete"
        >
          <Event
            id="f6dda5dc"
            event="click"
            method="trigger"
            params={{
              ordered: [
                {
                  options: {
                    object: {
                      onSuccess: null,
                      onFailure: null,
                      additionalScope: null,
                    },
                  },
                },
              ],
            }}
            pluginId="delete_current_site"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
        <DropdownButton
          id="addSiteDropdown2"
          captionByIndex=""
          data="{{ query_sites.data }}"
          hiddenByIndex={
            '{{ draft_sites.value.findIndex((element) => element.site_code == item.SageCode) != -1 ||draft.value.FBAProduct == 0 && item.SageCode == "AM01"}}'
          }
          icon="bold/interface-add-1"
          labels="{{ item.SageDescription }}"
          marginType="normal"
          overlayMaxHeight={375}
          style={{ ordered: [] }}
          text="Add Site"
          values="{{ item.ID }}"
        >
          <Event
            id="5b18c9a5"
            event="click"
            method="run"
            params={{
              ordered: [
                {
                  src: "await update_site_from_ui.trigger();\nsite_to_add.setValue(item.SageCode);\nadd_site.trigger();\n",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </DropdownButton>
        <TextInput
          id="product_code4"
          disabled="true"
          formDataKey="product_code"
          label="Product Code"
          marginType="normal"
          placeholder="Product Code"
          required={true}
          value="{{ draft.value.ProductCode }}"
        >
          <Event
            id="58e92d4d"
            event="change"
            method="setIn"
            params={{
              ordered: [
                { keyPath: "product_code" },
                { value: "{{ self.value }}" },
              ],
            }}
            pluginId="product"
            type="state"
            waitMs="0"
            waitType="debounce"
          />
        </TextInput>
        <Select
          id="buyer4"
          captionByIndex=""
          colorByIndex=""
          data="{{ query_buyers.data }}"
          deprecatedLabels={[]}
          disabled="true"
          disabledByIndex=""
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex=""
          formDataKey=""
          hiddenByIndex=""
          iconByIndex=""
          imageByIndex=""
          label="Buyer"
          labels="{{ item.SageDescription }}"
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          required={true}
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex=""
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].buyer != undefined && draft_sites.value[current_site_index.value].buyer != "" ? draft_sites.value[current_site_index.value].buyer : draft.value.Buyer }}'
          }
          values="{{ item.SageCode }}"
        />
        <SegmentedControl
          id="is_special_order"
          data=""
          deprecatedLabels={[]}
          disabled=""
          disabledByIndex=""
          iconByIndex=""
          iconPositionByIndex=""
          itemMode="static"
          label="Is this Special Order?"
          labels=""
          labelWidth="67"
          marginType="normal"
          paddingType="spacious"
          style={{
            ordered: [
              { background: "surfacePrimary" },
              { border: "rgb(127, 37, 37)" },
              { indicatorBackground: "rgb(127, 37, 37)" },
              { labels: "rgb(0, 0, 0)" },
            ],
          }}
          value={
            '{{ draft_sites.value[current_site_index.value].abc_class == "7" ? 1 : 0}}'
          }
          values=""
        >
          <Option
            id="0c798"
            disabled={false}
            iconPosition="left"
            label="Yes"
            value="1"
          />
          <Option
            id="28aa9"
            disabled={false}
            iconPosition="left"
            label="No"
            value="0"
          />
          <Event
            id="b9f86707"
            event="change"
            method="trigger"
            params={{
              ordered: [
                {
                  options: {
                    object: {
                      onSuccess: null,
                      onFailure: null,
                      additionalScope: null,
                    },
                  },
                },
              ],
            }}
            pluginId="update_sites_special_order"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </SegmentedControl>
        <Select
          id="abc_class"
          captionByIndex=""
          colorByIndex={[]}
          data="{{ query_abc_classes.data }}"
          deprecatedLabels={[]}
          disabled={
            '{{ current_site_index.value == -1 || is_special_order.value == 1 || draft_sites.value[current_site_index.value].site_code == "AM01"}}'
          }
          disabledByIndex={[]}
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex={[]}
          hiddenByIndex=""
          iconByIndex={[]}
          imageByIndex={[]}
          label="ABC Class"
          labels="{{ item.SageDescription }}"
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          required={true}
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex={[]}
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].abc_class != "" ? draft_sites.value[current_site_index.value].abc_class : "3" }}'
          }
          values="{{ item.SageCode }}"
        >
          <Event
            id="61eeabc3"
            enabled="false"
            event="change"
            method="run"
            params={{
              ordered: [
                {
                  src: "if (current_site_index.value != -1 && current_site_index.value < draft_sites.value.length) { \n  let array = draft_sites.value;\n  array[current_site_index.value].abc_class = abc_class.value;\n  array[current_site_index.value].abc_class_display = abc_class.selectedLabel;\n\n  draft_sites.setValue(array)\n}",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Select>
        <Select
          id="suggestion_type"
          captionByIndex=""
          colorByIndex={[]}
          data="{{ query_suggestions.data }}"
          deprecatedLabels={[]}
          disabled={
            '{{ current_site_index.value == -1 || is_special_order.value == 1 || draft_sites.value[current_site_index.value].site_code == "AM01"}}'
          }
          disabledByIndex={[]}
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex={[]}
          formDataKey=""
          hiddenByIndex=""
          iconByIndex={[]}
          imageByIndex={[]}
          label="Suggestion Type"
          labels="{{ item.SageDescription }}"
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          required={true}
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex={[]}
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].suggestion_type != "" ? draft_sites.value[current_site_index.value].suggestion_type : "2" }}'
          }
          values="{{ item.SageCode }}"
        >
          <Event
            id="0010707e"
            enabled="false"
            event="change"
            method="run"
            params={{
              ordered: [
                {
                  src: "if (current_site_index.value != -1 && current_site_index.value < draft_sites.value.length) { \n  let array = draft_sites.value;\n  array[current_site_index.value].suggestion_type = suggestion_type.value;\n  array[current_site_index.value].suggestion_type_display = suggestion_type.selectedLabel;\n  draft_sites.setValue(array)\n}",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Select>
        <NumberInput
          id="safety_stock"
          allowNull={true}
          decimalPlaces="2"
          disabled={
            '{{ current_site_index.value == -1 || is_special_order.value == 1 || draft_sites.value[current_site_index.value].site_code == "AM01"}}'
          }
          inputValue={0}
          label="Safety Stock"
          labelWidth="67"
          marginType="normal"
          placeholder="Enter value"
          required={
            '{{ is_special_order.value != 1 && draft.value.ItemType != "CBOM" && draft.value.ItemType != "PBOM" }}'
          }
          showSeparators={true}
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].safety_stock != "" ? draft_sites.value[current_site_index.value].safety_stock : null }}'
          }
        >
          <Event
            id="eec8f8bc"
            enabled="false"
            event="blur"
            method="run"
            params={{
              ordered: [
                {
                  src: "if (current_site_index.value != -1 && current_site_index.value < draft_sites.value.length) { \n  let array = draft_sites.value;\n  array[current_site_index.value].safety_stock = safety_stock.value;\n  draft_sites.setValue(array);\n}",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </NumberInput>
        <NumberInput
          id="reorder_threshold"
          allowNull={true}
          customValidation={
            '{{ self.value < safety_stock.value ? "Reorder Threshold cannot be less than Safety Stock" : "" }}'
          }
          decimalPlaces="2"
          disabled={
            '{{ current_site_index.value == -1 || is_special_order.value == 1 || draft_sites.value[current_site_index.value].site_code == "AM01"}}'
          }
          inputValue={0}
          label="Reorder Threshold"
          labelWidth="67"
          marginType="normal"
          placeholder="Enter value"
          required={
            '{{ is_special_order.value != 1 && draft.value.ItemType != "CBOM" && draft.value.ItemType != "PBOM" }}'
          }
          showSeparators={true}
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].reorder_threshold != "" ? draft_sites.value[current_site_index.value].reorder_threshold : null}}'
          }
        >
          <Event
            id="3684b874"
            enabled="false"
            event="blur"
            method="run"
            params={{
              ordered: [
                {
                  src: "if (current_site_index.value != -1 && current_site_index.value < draft_sites.value.length) { \n  let array = draft_sites.value;\n  array[current_site_index.value].reorder_threshold = reorder_threshold.value;\n  draft_sites.setValue(array);\n}\n",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="09b509cb"
            enabled="false"
            event="blur"
            method="validate"
            params={{ ordered: [] }}
            pluginId="form_site"
            type="widget"
            waitMs="50"
            waitType="debounce"
          />
        </NumberInput>
        <NumberInput
          id="max_stock"
          allowNull={true}
          customValidation={
            '{{ self.value < safety_stock.value ? "Maximum Stock cannot be less than Safety Stock" : "" }}'
          }
          decimalPlaces="2"
          disabled={
            '{{ current_site_index.value == -1 || is_special_order.value == 1 || draft_sites.value[current_site_index.value].site_code == "AM01"}}'
          }
          inputValue={0}
          label="Maximum Stock"
          labelWidth="67"
          marginType="normal"
          placeholder="Enter value"
          required={
            '{{ is_special_order.value != 1 && draft.value.ItemType != "CBOM" && draft.value.ItemType != "PBOM" }}'
          }
          showSeparators={true}
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].max_stock != "" ? draft_sites.value[current_site_index.value].max_stock : null }}'
          }
        >
          <Event
            id="dd09ef05"
            enabled="false"
            event="blur"
            method="run"
            params={{
              ordered: [
                {
                  src: "if (current_site_index.value != -1 && current_site_index.value < draft_sites.value.length) { \n  let array = draft_sites.value;\n  array[current_site_index.value].max_stock = max_stock.value;\n  draft_sites.setValue(array);\n}",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </NumberInput>
        <NumberInput
          id="eoq"
          allowNull={true}
          decimalPlaces="2"
          disabled={
            '{{ current_site_index.value == -1 || is_special_order.value == 1 || draft_sites.value[current_site_index.value].site_code == "AM01"}}'
          }
          inputValue={0}
          label="EOQ"
          labelWidth="67"
          marginType="normal"
          placeholder="Enter value"
          required={
            '{{ is_special_order.value != 1 && draft.value.ItemType != "CBOM" && draft.value.ItemType != "PBOM" }}'
          }
          showSeparators={true}
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].eoq != "" ? draft_sites.value[current_site_index.value].eoq : null }}'
          }
        >
          <Event
            id="2c5e544a"
            enabled="false"
            event="blur"
            method="run"
            params={{
              ordered: [
                {
                  src: "if (current_site_index.value != -1 && current_site_index.value < draft_sites.value.length) { \n  let array = draft_sites.value;\n  array[current_site_index.value].eoq = eoq.value;\n  draft_sites.setValue(array);\n}",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="77bef48c"
            event="blur"
            method="validate"
            params={{ ordered: [] }}
            pluginId="form_site"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </NumberInput>
        <Select
          id="reorder_mode"
          captionByIndex=""
          colorByIndex={[]}
          data="{{ query_reorder_modes.data }}"
          deprecatedLabels={[]}
          disabled="{{ current_site_index.value == -1 }}"
          disabledByIndex={[]}
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex={[]}
          formDataKey=""
          hiddenByIndex=""
          iconByIndex={[]}
          imageByIndex={[]}
          label="Reorder Mode"
          labels="{{ item.SageDescription }}"
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          searchMode="caseInsensitive"
          showSelectionIndicator={true}
          tooltipByIndex={[]}
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].reorder_mode != "" ? draft_sites.value[current_site_index.value].reorder_mode : "4" }}'
          }
          values="{{ item.SageCode }}"
        >
          <Event
            id="3dd158ca"
            enabled="false"
            event="change"
            method="run"
            params={{
              ordered: [
                {
                  src: "if (current_site_index.value != -1 && current_site_index.value < draft_sites.value.length) { \n  let array = draft_sites.value;\n  array[current_site_index.value].reorder_mode = reorder_mode.value;\n  array[current_site_index.value].reorder_mode_display = reorder_mode.selectedLabel;\n  draft_sites.setValue(array)\n}",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Select>
        <TextInput
          id="default_location"
          disabled="true"
          label="Default Location"
          labelWidth="67"
          marginType="normal"
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].default_location != "" ? draft_sites.value[current_site_index.value].default_location : "" }}'
          }
        />
        <Select
          id="default_location_code"
          allowDeselect={true}
          captionByIndex=""
          colorByIndex=""
          data=""
          deprecatedLabels={[]}
          disabled="true"
          disabledByIndex=""
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex=""
          formDataKey=""
          hiddenByIndex=""
          iconByIndex=""
          imageByIndex=""
          itemMode="static"
          label=""
          labels=""
          labelWrap={true}
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          required={true}
          searchMode="disabled"
          showSelectionIndicator={true}
          tooltipByIndex=""
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].default_location_code != "" ? draft_sites.value[current_site_index.value].default_location_code : "" }}'
          }
          values=""
        >
          <Option id="b6429" disabled={false} hidden={false} value="*" />
          <Option id="68951" disabled={false} hidden={false} value="LANE" />
          <Option id="fc7e9" disabled={false} hidden={false} value="BACK2" />
          <Option id="54360" disabled={false} hidden={false} value="STOC2" />
          <Option id="fe7e4" disabled={false} hidden={false} value="STOCK" />
        </Select>
        <TextInput
          id="default_location2"
          disabled="true"
          label="Default Location 2"
          labelWidth="67"
          marginType="normal"
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].default_location2 != "" ? draft_sites.value[current_site_index.value].default_location2 : "" }}'
          }
        />
        <Select
          id="default_location2_code"
          captionByIndex=""
          colorByIndex=""
          data=""
          deprecatedLabels={[]}
          disabled="true"
          disabledByIndex=""
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex=""
          formDataKey=""
          hiddenByIndex=""
          iconByIndex=""
          imageByIndex=""
          itemMode="static"
          label=""
          labels=""
          labelWrap={true}
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          required={true}
          searchMode="disabled"
          showSelectionIndicator={true}
          tooltipByIndex=""
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].default_location_code2 != "" ? draft_sites.value[current_site_index.value].default_location_code2 : "" }}'
          }
          values=""
        >
          <Option id="55a1d" disabled={false} hidden={false} value="*" />
          <Option id="f13e2" disabled={false} hidden={false} value="LANE" />
          <Option id="9f2e9" disabled={false} hidden={false} value="BACK2" />
          <Option id="942b6" disabled={false} hidden={false} value="STOC2" />
          <Option id="97a27" disabled={false} hidden={false} value="STOCK" />
        </Select>
        <TextInput
          id="default_location3"
          disabled="true"
          label="Default Location 3"
          labelWidth="67"
          marginType="normal"
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].default_location3 != "" ? draft_sites.value[current_site_index.value].default_location3 : "" }}'
          }
        />
        <Select
          id="default_location3_code"
          captionByIndex=""
          colorByIndex=""
          data=""
          deprecatedLabels={[]}
          disabled="true"
          disabledByIndex=""
          disabledValues={[]}
          emptyMessage="No options"
          fallbackTextByIndex=""
          formDataKey=""
          hiddenByIndex=""
          iconByIndex=""
          imageByIndex=""
          itemMode="static"
          label=""
          labels=""
          labelWrap={true}
          marginType="normal"
          overlayMaxHeight={375}
          placeholder="Select an option"
          required={true}
          searchMode="disabled"
          showSelectionIndicator={true}
          tooltipByIndex=""
          value={
            '{{ current_site_index.value != -1 && current_site_index.value < draft_sites.value.length && draft_sites.value[current_site_index.value].default_location_code3 != "" ? draft_sites.value[current_site_index.value].default_location_code3 : "" }}'
          }
          values=""
        >
          <Option id="d4549" disabled={false} hidden={false} value="*" />
          <Option id="3b074" disabled={false} hidden={false} value="LANE" />
          <Option id="92b66" disabled={false} hidden={false} value="BACK2" />
          <Option id="55b3e" disabled={false} hidden={false} value="STOC2" />
          <Option id="5fd27" disabled={false} hidden={false} value="STOCK" />
        </Select>
      </Body>
      <Footer>
        <Button
          id="formButton10"
          marginType="normal"
          submit={true}
          submitTargetId="form_site"
          text="Submit"
        />
      </Footer>
    </Form>
  </View>
  <Footer>
    <Button
      id="prevButton"
      disabled=""
      hidden=""
      iconBefore="bold/interface-arrows-left-alternate"
      marginType="normal"
      style={{
        ordered: [
          { background: "surfacePrimary" },
          { border: "surfaceSecondaryBorder" },
        ],
      }}
      text="Previous"
    >
      <Event
        id="49a61ad5"
        enabled=""
        event="click"
        method="openApp"
        params={{
          ordered: [
            { uuid: "7193db28-1cdf-11ef-84dd-039d8b6046e1" },
            {
              options: {
                ordered: [
                  {
                    queryParams: [
                      { ordered: [{ key: "_embed" }, { value: "true" }] },
                    ],
                  },
                ],
              },
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="100"
        waitType="debounce"
      />
      <Event
        id="fe90b502"
        enabled="{{!(is_loading.value || query_buyers.isFetching || query_abc_classes.isFetching || query_suggestions.isFetching || query_reorder_modes.isFetching) }}"
        event="click"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="update_draft_from_ui"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="nextButton"
      disabled="{{is_loading.value || query_buyers.isFetching || query_abc_classes.isFetching || query_suggestions.isFetching || query_reorder_modes.isFetching }}"
      iconAfter="bold/interface-arrows-right-alternate"
      marginType="normal"
      submitTargetId=""
      text="Next"
    >
      <Event
        id="c0677647"
        enabled="false"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'function validateSites() {\n  const sites = draft_sites.value;\n  console.log("sites validate: ", sites);\n  //console.log("sites validate: ");\n  for (var i in sites) {\n    if (sites[i].product_code == null || sites[i].buyer == null || sites[i].abc_class == null || sites[i].suggestion_type == null || \n       ((sites[i].abc_class != "7" && sites[i].site_code != "AM01" && draft.value.ItemType != "CBOM" && draft.value.ItemType != "PBOM" ) && (\n        sites[i].eoq == null || sites[i].max_stock == null || sites[i].safety_stock == null || sites[i].reorder_threshold == null))) {\n      console.log("bad site: " + i);\n      return i;\n    } \n  }\n  return -1;\n}\n\n//await update_site_from_ui.trigger();\nawait update_draft_from_ui.trigger();\n//steppedContainer.showNextVisibleView();\nconst formValidated = await form_site.validate();\nconst badSite = validateSites();\nif (!formValidated) {\n  is_loading.setValue(false);\n  modalFormValidation.show();\n  localStorage.setValue("isValidStep3", false);\n} else if (badSite != -1) {\n  await current_site_index.setValue(badSite);\n  await form_site.validate();\n  is_loading.setValue(false);\n  modalFormValidation.show();\n  localStorage.setValue("isValidStep3", false);\n} else {\n  await localStorage.setValue("isValidStep3", true);\n  if (draft.value.DistributionZone == "I") {\n    utils.openApp("898d3968-1cdf-11ef-85f5-7bd7adeb242c", {queryParams: {_embed: "true"}});\n  } else {\n    utils.openApp("853d5618-1cdf-11ef-84dd-bf18abdfbc52", {queryParams: {_embed: "true"}});\n  }\n}\n',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="100"
        waitType="debounce"
      />
      <Event
        id="385d47cf"
        event="click"
        method="setValue"
        params={{ ordered: [{ value: "true" }] }}
        pluginId="is_loading"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="6a95fc72"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="update_site_from_ui"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="37bde1b2"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="move_next"
        type="datasource"
        waitMs="100"
        waitType="debounce"
      />
    </Button>
  </Footer>
  <Event
    id="b0f4a485"
    event="change"
    method="validate"
    params={{ ordered: [] }}
    pluginId="form_general"
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
</Container>
