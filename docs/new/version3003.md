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

### CXBOX ([Demo](https://demo.cxbox.org))

#### Fixed: Dictionary - icon of a value that is missing from the field meta `values`
<!-- CXBOX-640 -->

A record can hold a value that is no longer offered by the field: it was excluded from the dictionary, so the field meta
`values` does not contain it any more, while the field meta `allValues` still describes it with its icon.
The Dictionary field took the icons only from `values`, so for such a value the icon disappeared both in the read mode
(list, form and the icon mode) and in the edit mode of the field.

Now the icon of the current value is also taken from `allValues`: the value is displayed with its icon just like the values
that are in `values`, in the read mode and in the edit mode. The dropdown still offers only `values`: the value that is
missing from them is not offered for a choice. The text of such a value is not lost in any mode.

**Cause:** the icon was looked up in `values` only; in the edit mode the `Select` had no option for the value that is
missing from `values`, so it showed the bare text of the value. The fix finds the icon in `allValues` for the read mode, and
adds a hidden option with that icon (not shown in the dropdown, not selectable) for such a current value in the edit mode.

**Read mode**  
=== "After"
    The value `Reference` is excluded from `values`, its icon is displayed in the list.  
    ![CXBOX-640-read-after.png](v3.0.3/CXBOX-640-read-after.png)
=== "Before"
    The icon of the value `Reference` is lost, the other rows have their icons.  
    ![CXBOX-640-read-before.png](v3.0.3/CXBOX-640-read-before.png)

**Edit mode**  
=== "After"
    The selected value is displayed with its icon in the list and in the form; the dropdown does not offer it.  
    ![CXBOX-640-edit-after.png](v3.0.3/CXBOX-640-edit-after.png)
=== "Before"
    The selected value is displayed as a bare text, without the icon.  
    ![CXBOX-640-edit-before.png](v3.0.3/CXBOX-640-edit-before.png)
