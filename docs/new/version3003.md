# 3.0.3

* [cxbox/demo 3.0.3 git](https://github.com/CX-Box/cxbox-demo/tree/v.3.0.3), [release notes](https://github.com/CX-Box/cxbox-demo/releases/tag/v.3.0.3)

* [cxbox/core 5.0.3 git](https://github.com/CX-Box/cxbox/tree/cxbox-5.0.3), [release notes](https://github.com/CX-Box/cxbox/releases/tag/cxbox-5.0.3), [maven](https://central.sonatype.com/artifact/org.cxbox/cxbox-starter-parent/5.0.3)

## **Key updates December 2026**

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

#### Added: Description of Actions — anatomy, standard and custom actions, preAction/postAction
<!-- CXBOX-502 -->

We have described the [Actions](https://doc.cxbox.org/widget/type/property/actions/actions/) element in full: the
properties every action has (text, icon, availability, scope, preAction, invoker, postAction), the standard CRUD
actions (`create`/`save`/`cancel-create`/`delete`/`copy`/`associate`) and how custom actions are declared, the
difference between attaching custom business logic to a standard CRUD action and declaring a fully custom action
(and how to make a custom action behave like a CRUD one), the `scope` values (`BC`/`RECORD`/`MASS`), every
`preAction` value (`CONFIRMATION`/`INFORMATION`/`ERROR`/`CUSTOM`) and every `postAction` value (`refreshBc`,
`showMessage`, `drillDown`, `exportToExcel`, `downloadFile`, `downloadFileByUrl`, `openPickList`,
`delayedRefreshBC`, `postDelete`, plus `waitUntil`/`drillDownAndWaitUntil`, described in their own article).
