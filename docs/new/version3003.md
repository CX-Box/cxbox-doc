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
