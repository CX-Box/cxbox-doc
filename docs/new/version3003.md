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

#### Fixed: Tree - rows of the previous parent record
<!-- CXBOX-1455 -->

Before - after another parent record was selected, a [Tree](/widget/type/tree/tree/) whose records depend on the parent record kept the rows of the previous parent record next to the rows of the new one.

After - the tree shows only the rows of the selected parent record, as a [List](/widget/type/list/list/) does. As on any reload of the tree, its branches are collapsed.

Cause - the load of the root of the tree after a change of the parent record did not reset the tree, and the new first level was added to the old one.

=== "After"
    After the user selects Root 5, the tree shows only the five rows of Root 5, the branch of Root 3 is gone.  
    <video controls width="800">
    <source src="/new/v3.0.3/CXBOX-1455-after.mp4" type="video/mp4">
    </video>
=== "Before"
    After the user selects Root 5, the tree keeps the rows and the expanded branch of Root 3 and shows the rows of Root 5 next to them.  
    <video controls width="800">
    <source src="/new/v3.0.3/CXBOX-1455-before.mp4" type="video/mp4">
    </video>

The same holds for `PostAction.refreshBC`: the whole tree is loaded again and its nodes are collapsed, see [Node refresh](/widget/type/tree/tree/#noderefresh). Before, the expanded nodes kept their old child rows.

A new load of the tree also cancels its requests that have not come back yet. Before, after two quick sorts the answer to the first one could come last and add its rows to the tree.

#### Fixed: Tree - false "Tree widget cannot be used simultaneously" error for Info on the same business component
<!-- CXBOX-1454 -->

A [Tree](https://doc.cxbox.org/widget/type/tree/tree/) can share a business component only with widgets that show one record. Before, only [Form](https://doc.cxbox.org/widget/type/form/form/) was allowed.

Before - [Info](https://doc.cxbox.org/widget/type/info/info/), [AdditionalInfo](https://doc.cxbox.org/widget/type/additionalinfo/additionalinfo/) and [FormPopup](https://doc.cxbox.org/widget/type/formpopup/formpopup/) on the same business component as a Tree were treated as a conflict: the console showed the error `Tree widget cannot be used simultaneously with ...`, and the tree could be reset.

After - these widgets work with a Tree of the same business component, with no error and no reset. List and other widgets that show many records are still not allowed next to a Tree, and the error is still logged for them.

=== "After"
    The Tree and the Info widgets of one business component are on the view, the console has no error.  
    ![CXBOX-1454-after.png](v3.0.3/CXBOX-1454-after.png)
=== "Before"
    The same view, the console has the error `Tree widget cannot be used simultaneously` for each Info widget (the console is filtered by this text).  
    ![CXBOX-1454-before.png](v3.0.3/CXBOX-1454-before.png)

#### Fixed: MultipleSelect - the checkbox of an option is aligned with its label
<!-- CXBOX-909 -->

In the drop-down list of a [MultipleSelect](https://doc.cxbox.org/widget/fields/field/multipleselect/multipleselect/) field every option has a checkbox and a label.

Before - the checkbox stood about 3.5 px higher than the label, so the options looked uneven, especially the selected ones with a bold label. The checkbox is an inline block without its own text, so it was placed on the text baseline, and its centre came out above the centre of the label.

After - the checkbox is centred vertically against the label (`vertical-align: middle`) in every option of the drop-down list.

=== "After"
    The checkbox and the label of every option are on one line.  
    ![CXBOX-909-after.png](v3.0.3/CXBOX-909-after.png)
=== "Before"
    The checkbox is higher than the label.  
    ![CXBOX-909-before.png](v3.0.3/CXBOX-909-before.png)

#### Fixed: Dictionary - icon of a value that is missing from the field meta `values`
<!-- CXBOX-640 -->

A record can still contain a value that users can no longer select. Previously, Dictionary looked up icons only in
`values`. When the saved value was missing from that list, the field showed its text without the icon. In a read-only
cell with `"mode": "icon"`, the cell appeared empty.

Dictionary now uses the icon from `allValues` for that saved value in both read and edit modes. The default mode shows
the icon next to the text. With `"mode": "icon"`, the field shows only the icon.

In edit mode, a hidden, disabled option lets the field display the saved value. The dropdown and search still offer
only entries from `values`. No configuration changes are required.

**Read mode**

=== "After"
    The paper clip appears next to `Reference` in the list and on its own in the first row of **List icon mode**.

    ![CXBOX-640-read-after.png](v3.0.3/CXBOX-640-read-after.png)

=== "Before"
    The list shows `Reference` without its icon. The corresponding cell in **List icon mode** is empty.

    ![CXBOX-640-read-before.png](v3.0.3/CXBOX-640-read-before.png)

**Edit mode**

=== "After"
    Both the editable row and the form show the paper clip next to `Reference`.

    ![CXBOX-640-edit-after.png](v3.0.3/CXBOX-640-edit-after.png)

=== "Before"
    Both fields show `Reference` without its icon.

    ![CXBOX-640-edit-before.png](v3.0.3/CXBOX-640-edit-before.png)

#### Fixed: Customization of columns - the counter and the title of the lists do not overlap
<!-- CXBOX-1134 -->

The window of the columns (the item **Change** of the gear menu of a table widget, "Additional columns") shows two lists: the columns of the table ("Main") and the columns moved out of it ("Additional"). The header of every list shows the counter of the columns and the title of the list.

Before - the title of the list was drawn over the counter: the title was positioned at the right edge of the header on its own, without regard to the counter, so with a long title (for example in Russian) the counter of the columns was covered and could not be read.

After - the counter and the title stand side by side in one line and do not cover each other in any language. A title that does not fit the width is cut with an ellipsis and shows the full name in the tooltip of the browser.

=== "After"
    The counter and the title of both lists are side by side, nothing is covered.  
    ![CXBOX-1134-after.png](v3.0.3/CXBOX-1134-after.png)
=== "Before"
    The title of the right list is drawn over its counter, "0 columns" cannot be read.  
    ![CXBOX-1134-before.png](v3.0.3/CXBOX-1134-before.png)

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

#### Added: Multifield - filtering by enum values (filterBy)
<!-- CXBOX-996 -->

Added description of how to filter a multifield column that contains a `radio` field backed by an enum, using the `filterBy` parameter: [Multifield — Filtering, fields with a list of values](https://doc.cxbox.org/widget/fields/field/multifield/multifield/#filtering-list).

#### Added: Description of Actions — anatomy, standard and custom actions, preAction/postAction
<!-- CXBOX-502 -->

We have described the [Actions](https://doc.cxbox.org/widget/type/property/actions/actions/) element in full: the
properties every action has (text, icon, availability, scope, preAction, invoker, postAction), the standard CRUD
actions (`create`/`save`/`cancel-create`/`delete`/`associate`) and how custom actions are declared, the
difference between attaching custom business logic to a standard CRUD action and declaring a fully custom action
(and how to make a custom action behave like a CRUD one), the `scope` values (`BC`/`RECORD`/`MASS`), every
`preAction` value (`CONFIRMATION`/`INFORMATION`/`ERROR`/`confirmWithWidget`) and every `postAction` value (`refreshBc`,
`showMessage`, `drillDown`, `exportToExcel`, `downloadFile`, `downloadFileByUrl`,
`delayedRefreshBC`, `postDelete`, plus `waitUntil`/`drillDownAndWaitUntil`, described in their own article).

#### Added: List widget - row editing styles
<!-- CXBOX-490 -->

The [Widget List article](https://doc.cxbox.org/widget/type/list/list/#roweditingstyles) now describes single-click row editing, row highlighting, and how `inline`, `inlineForm`, and `none` interact with `widget` in `options.edit` and `options.create`.
