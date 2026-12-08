# 3.0.3

* [cxbox/demo 3.0.3 git](https://github.com/CX-Box/cxbox-demo/tree/v.3.0.3), [release notes](https://github.com/CX-Box/cxbox-demo/releases/tag/v.3.0.3)

* [cxbox/core 5.0.3 git](https://github.com/CX-Box/cxbox/tree/cxbox-5.0.3), [release notes](https://github.com/CX-Box/cxbox/releases/tag/cxbox-5.0.3), [maven](https://central.sonatype.com/artifact/org.cxbox/cxbox-starter-parent/5.0.3)

## **Key updates December 2026**

### CXBOX ([Demo](https://demo.cxbox.org))

#### Added: fileUpload field - inline preview in Form and Form-like widgets
<!-- CXBOX-1305 -->

The `"mode": "inline"` preview of a fileUpload field worked only in the [FilePreview](https://doc.cxbox.org/widget/type/filepreview/filepreview/) widget;
in the other widgets the file opened in a popup. Now in Form and the Form-like widgets (Form, Info, AdditionalInfo,
AdditionalList) the field shows the file right under itself,
see [Inline preview in Form and Form-like widgets](https://doc.cxbox.org/widget/fields/field/fileUpload/fileUpload/#inlinepreview).

* `minRows` of the field sets the height of the field with the file, 10 rows by default.
* The eye of the field opens the file on the whole screen.
* An image has a toolbar: rotate, zoom, reset and fullscreen. The new property `preview.hideImageControl` hides it
  under the field; on the whole screen the toolbar is always shown.

```json
{
  "label": "Custom Field",
  "key": "document",
  "type": "fileUpload",
  "fileIdKey": "documentId",
  "minRows": 15,
  "preview": {
    "enabled": true,
    "mode": "inline",
    "hideImageControl": false
  }
}
```

=== "After"
    The file is shown under the field.  
    ![CXBOX-1305-form-after.png](v3.0.3/CXBOX-1305-form-after.png)
=== "Before"
    The field shows only the file name, the file opens in a popup.  
    ![CXBOX-1305-form-before.png](v3.0.3/CXBOX-1305-form-before.png)

### CXBOX [documentation](https://doc.cxbox.org/)

#### Added: Filter groups, customization of columns and Excel export of the popup widgets
<!-- CXBOX-760 -->

The articles of the popup widgets said `not applicable` for the properties that the popups do support since
[v2.0.11](/new/version2011/). They are described now, for the business component **of the popup** in every case:

* [AssocListPopup](https://doc.cxbox.org/widget/type/assoclistpopup/assoclistpopup/#customizationcolumns) and
  [PickListPopup](https://doc.cxbox.org/widget/type/picklistpopup/picklistpopup/#customizationcolumns) —
  customization of displayed columns (`options.additional`), the personal filter group (`options.filterSetting`),
  the filter group (**BC_FILTER_GROUPS** of the popup's business component) and the export to Excel (`options.export`);
* [AssocTreePopup](https://doc.cxbox.org/widget/type/assoctreepopup/assoctreepopup/#customizationcolumns) and
  [PickTreePopup](https://doc.cxbox.org/widget/type/picktreepopup/picktreepopup/#customizationcolumns) —
  customization of displayed columns and the personal filter group; the filter group of PickTreePopup.

The windows of these properties (the gear menu, the select of the filter groups, "Filter group setting",
the export menu) are shown above the popup.

#### Added: Description of suggestionPickList - search behavior
<!-- CXBOX-604 -->

The [suggestionPickList](https://doc.cxbox.org/widget/fields/field/suggestionpicklist/suggestionpicklist/#basic)
article did not describe how the field requests data from its source. It is described now:

* the dropdown is requeried with the current value each time it is opened (on focus), available since v2.0.9;
* clicking the field opens the dropdown and requests data right away, with no minimum number of characters required,
  and requests while typing are sent with a short debounce delay instead of on every keystroke, available since v2.0.12.
