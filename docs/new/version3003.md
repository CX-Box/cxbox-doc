# 3.0.3

* [cxbox/demo 3.0.3 git](https://github.com/CX-Box/cxbox-demo/tree/v.3.0.3), [release notes](https://github.com/CX-Box/cxbox-demo/releases/tag/v.3.0.3)

* [cxbox/core 5.0.3 git](https://github.com/CX-Box/cxbox/tree/cxbox-5.0.3), [release notes](https://github.com/CX-Box/cxbox/releases/tag/cxbox-5.0.3), [maven](https://central.sonatype.com/artifact/org.cxbox/cxbox-starter-parent/5.0.3)

## **Key updates December 2026**

### CXBOX ([Demo](https://demo.cxbox.org))

#### Fixed: Export to Excel works on Tree, AssocTreePopup and PickTreePopup
<!-- CXBOX-1478 -->
<!-- CXBOX-1369 -->

`options.export` had no effect on the widgets built on the tree table: the gear icon never showed the item **Excel**,
and the console only printed "options.export is not supported yet". The reason was a hardcoded flag in `TreeTable`
(`const showExport = false ?? exportConfig?.enabled` — `??` falls through on `null`/`undefined` only, so the value was
always `false`). The flag is removed, and `options.export` is read in the same way as on a
[List](/widget/type/list/list/#export-to-excel).

What the export gives on a tree:

* the file is **flat** — one row per record, without the hierarchy;
* it holds the records the business component returns for the applied filters, not only the nodes the user has expanded;
* the service fields of the tree (`parentId`, `isLeaf`) are `hidden`, so they do not get into the file, and the
  technical column `id` is added after the columns of the widget, as everywhere;
* for a popup the records come from the business component **of the popup**, and the menu of the gear is shown above the popup.

Two things of the export had to be taught about the tree:

* **the filter by the parent record is not a filter of the user.** A tree loads a node by `parentId`, and the tree
  itself ignores such a filter when it comes from a filter group or from `FILTER` of **BC_PROPERTIES**
  (`getTreeUserFilters`). The export now ignores it in the same way, so the file is not narrowed to one node.
* **the warning about the cut data.** It compared the rows of the file with the count of the business component, and
  for a tree that count is the number of the **root** records only (`setBcCount` is dispatched for the root level),
  while the file holds the records of the whole business component — so the warning could never appear. Now it is
  also shown when the backend returned as many rows as the export asked for (`appExportExcelLimit`, 500 by default),
  which is the honest sign that there may be more of them. For a List and a GroupingHierarchy nothing changes except
  this case.

Nothing is changed for a widget without `options.export`: the gear has no **Excel** item, as before.

=== "After"
    The gear of the popup has the item **Excel**, and it gives the .xlsx file.
    ![CXBOX-1478-after.png](v3.0.3/CXBOX-1478-after.png)
=== "Before"
    The gear had no export at all, although `options.export.enabled` was `true` in the **.widget.json**.
    ![CXBOX-1478-before.png](v3.0.3/CXBOX-1478-before.png)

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

The export to Excel of [Tree](https://doc.cxbox.org/widget/type/tree/tree/#export-to-excel),
[AssocTreePopup](https://doc.cxbox.org/widget/type/assoctreepopup/assoctreepopup/#export-to-excel) and
[PickTreePopup](https://doc.cxbox.org/widget/type/picktreepopup/picktreepopup/#export-to-excel) is described as well,
together with the fix above.

The windows of these properties (the gear menu, the select of the filter groups, "Filter group setting",
the export menu) are shown above the popup.
