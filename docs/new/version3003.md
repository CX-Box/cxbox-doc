# 3.0.3

* [cxbox/demo 3.0.3 git](https://github.com/CX-Box/cxbox-demo/tree/v.3.0.3), [release notes](https://github.com/CX-Box/cxbox-demo/releases/tag/v.3.0.3)

* [cxbox/core 5.0.3 git](https://github.com/CX-Box/cxbox/tree/cxbox-5.0.3), [release notes](https://github.com/CX-Box/cxbox/releases/tag/cxbox-5.0.3), [maven](https://central.sonatype.com/artifact/org.cxbox/cxbox-starter-parent/5.0.3)

## **Key updates February 2027**

### CXBOX ([Demo](https://demo.cxbox.org))

#### Fixed: List, Tree - column title with a value of the record
<!-- CXBOX-1464 -->

Before - a column title with `${...}` showed the template in the window of the columns ("Additional columns", "Change") and in the Excel export, while the header of the table showed the value of the record.

After - the window of the columns and the Excel export show the same title as the header. See [Calculated field title](/widget/type/list/list/#calculatedfieldtitle).

=== "After"
    ![CXBOX-1464-after.png](v3.0.3/CXBOX-1464-after.png)
=== "Before"
    ![CXBOX-1464-before.png](v3.0.3/CXBOX-1464-before.png)

#### Fixed: RichText - the red frame of a field with a validation error
<!-- CXBOX-1479 -->

A [RichText](https://doc.cxbox.org/widget/fields/field/richtext/) field with a validation error, such as an empty mandatory field after Save, was not highlighted with a red border. 
Only the message under the field showed that something was wrong.

Now the RichText editor gets a red border on a validation error, like every other field type.

=== "After"
    The frame around the editor is red, as for the other field types.  
    ![CXBOX-1479-after.png](v3.0.3/CXBOX-1479-after.png)
=== "Before"
    Only the message under the field was red, the frame stayed grey.  
    ![CXBOX-1479-before.png](v3.0.3/CXBOX-1479-before.png)

#### Fixed: Tree – a saved row keeps its place
<!-- CXBOX-1462 -->

In a Tree widget, after a row was edited and saved (Save from the row menu, or Save of the inline form), the row jumped to the start of its level (or to the end, if options.tree.insertPosition is end). After a page refresh (F5) it was back in its original place.

Now a saved row stays where it was, as in a List widget. insertPosition still applies only to newly created rows and to rows moved to another parent.

Cause: after Save the UI removed the row from the tree and inserted it again as a new one, ignoring its previous position. Now, if the row stays under the same parent, it is put back at its previous index.

![CXBOX-1462-1-before-initial.png](v3.0.3/CXBOX-1462-1-before-initial.png)

=== "After"
    ![CXBOX-1462-4-after-after-save.png](v3.0.3/CXBOX-1462-4-after-after-save.png)
=== "Before"
    ![CXBOX-1462-2-before-after-save.png](v3.0.3/CXBOX-1462-2-before-after-save.png)

#### Fixed: List, Tree, AssocListPopup, AssocTreePopup, PickTreePopup - three-dot button after the menu is closed
<!-- CXBOX-1463 -->

In table widgets, a row has a three-dot button ("...") with the row actions menu. The button is shown while the pointer is over the row.

Before: the user opened the menu with the three-dot button and then clicked a cell of the same row. The menu closed and the button disappeared. While the pointer stayed in that row, the button did not come back. It appeared only after the pointer left the row and entered it again.

After: the menu closes the same way, but the button comes back as soon as the pointer moves in the row.

The fix works for the widgets that show the row actions menu:

* [List](https://doc.cxbox.org/widget/type/list/list/)
* [Tree](https://doc.cxbox.org/widget/type/tree/tree/)
* [AssocListPopup](https://doc.cxbox.org/widget/type/assoclistpopup/assoclistpopup/)
* [AssocTreePopup](https://doc.cxbox.org/widget/type/assoctreepopup/assoctreepopup/)
* [PickTreePopup](https://doc.cxbox.org/widget/type/picktreepopup/picktreepopup/)

[PickListPopup](https://doc.cxbox.org/widget/type/picklistpopup/picklistpopup/) uses the same table, but a click in its row selects the record and closes the popup. The situation described above does not arise there.

=== "After"
    ![CXBOX-1463-AssocTreePopup-after.png](v3.0.3/CXBOX-1463-AssocTreePopup-after.png)
=== "Before"
    ![CXBOX-1463-AssocTreePopup-before.png](v3.0.3/CXBOX-1463-AssocTreePopup-before.png)


#### Fixed: drillDownKey of the clicked widget
<!-- CXBOX-1459 -->

Before - when several widgets of a view show one business component, the click on a field took `drillDownKey` from the first of these widgets. A field of another widget opened the link from `fields.setDrilldown` instead of its own `drillDownKey`. The same for the tooltip buttons **Open link in new tab** and **Copy link address**.

After - `drillDownKey` is taken from the field of the clicked widget, see [Link from a record field: drillDownKey](/features/element/drilldown/drilldown/#drilldownkey).

#### Fixed: List, Tree - new columns appear when a column order is saved
<!-- CXBOX-665 -->

Previously, List and Tree built the column list using only the field keys in the user's saved order. If a developer added a visible field to the widget, the field could appear in **Change** even though it was missing from the table and from Excel exports of List widgets.

List and Tree now append new visible columns in widget metadata order, preserving the relative order of the saved columns. Users can drag a new column to a different position and keep it there after reloading the page. Excel exports from List follow the visible column order.

Columns moved to **Additional** stay hidden. When a user reorders columns or changes their visibility, the application removes obsolete keys from the saved order. Fields temporarily hidden with `hidden: true` or `type: hidden` keep their keys in the saved order.

=== "After"
    **Custom Field Text** appears after **Custom Field Percent**.

    ![CXBOX-665-after.png](v3.0.3/CXBOX-665-after.png)
=== "Before"
    With the same saved order, the table ends at **Custom Field Percent**.

    ![CXBOX-665-before.png](v3.0.3/CXBOX-665-before.png)

### CXBOX [documentation](https://doc.cxbox.org/)

#### Added: Description of suggestionPickList - search behavior
<!-- CXBOX-604 -->

The [suggestionPickList](https://doc.cxbox.org/widget/fields/field/suggestionpicklist/suggestionpicklist/#basic)
article did not describe how the field requests data from its source. It is described now:

* the dropdown is requeried with the current value each time it is opened (on focus), available since v2.0.9;
* clicking the field opens the dropdown and requests data right away, with no minimum number of characters required,
  and requests while typing are sent with a short debounce delay instead of on every keystroke, available since v2.0.12.

#### Added: Filter groups, customization of columns and Excel export of the popup widgets
<!-- CXBOX-760 -->

Added description: Filter groups, customization of columns and Excel export of the popup widgets

* [AssocListPopup](https://doc.cxbox.org/widget/type/assoclistpopup/assoclistpopup/#customizationcolumns) and
  [PickListPopup](https://doc.cxbox.org/widget/type/picklistpopup/picklistpopup/#customizationcolumns) —
  customization of displayed columns (`options.additional`), the personal filter group (`options.filterSetting`),
  the filter group (**BC_FILTER_GROUPS** of the popup's business component) and the export to Excel (`options.export`);
* [AssocTreePopup](https://doc.cxbox.org/widget/type/assoctreepopup/assoctreepopup/#customizationcolumns) and
  [PickTreePopup](https://doc.cxbox.org/widget/type/picktreepopup/picktreepopup/#customizationcolumns) —
  customization of displayed columns and the personal filter group; the filter group of PickTreePopup.

The windows of these properties (the gear menu, the select of the filter groups, "Filter group setting",
the export menu) are shown above the popup.
