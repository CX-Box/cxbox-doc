# 2.0.6

## Added: Create or reuse a widget from a view
<!-- CXBOX-1420 -->

You can now add a widget without leaving the view editor. Click **+** next to `widgets` in a `*.view.json` file to open **Add Widget**.

=== "Use an existing widget"

    Choose **Existing widget…** and search by name. The list skips widgets already on this view. In the example, selecting `meetingDocumentsList` adds a reference to the existing list of documents.

    [![Search for documents and add meetingDocumentsList to the view](206/CXBOX-1420-existing-widget.gif)](206/CXBOX-1420-existing-widget.gif)

=== "Create a widget"

    Choose one of the 17 widget types. For example, select **List**, enter `meetingSummaryList` and press **Enter**. The plugin creates the widget file and links it to the view. Open the new file to configure its data and fields.

    [![Create a List widget named meetingSummaryList and see its reference in the view](206/CXBOX-1420-create-widget.gif)](206/CXBOX-1420-create-widget.gif)

Already typed a `widgetName` for a file that does not exist? Press **Alt+Enter** on the name and choose **Create widget**.

## Added: Generate tree fields
<!-- CXBOX-1392 -->

You can now add a tree selector to a form or list without writing the code that loads the tree by hand. Use `pickTree` to select one record or `multivalueTree` to select several.

For example, add this field to a list so users can choose a parent meeting.

```json
{
    "title": "Parent",
    "key": "parentMeeting",
    "type": "pickTree"
}
```

1. Press **Alt+Enter** on `parentMeeting` and choose **Add new field**.
2. Select `Meeting` and choose `agenda` as the text to display.
3. Confirm the parent and child fields in **Tree hierarchy**.

The plugin generates the field and the code that supplies the popup with records and their parent relationships. This action is available for widgets backed by `VersionAwareResponseService`.

## Added: Choose how each tree groups records
<!-- CXBOX-1487 -->

Two trees can show the same meetings in different ways. One can group meetings by parent meeting, while another groups them by series.

When you use **Add new field**, choose the relationship for that tree. You can reuse existing fields or enter new names.

| Setting | Example for a series | What it controls |
| --- | --- | --- |
| **Parent key** | `seriesParentId` | Which meeting a record belongs under |
| **Child collection** | `seriesChildren` | Whether the record has meetings below it |

The video shows how to add a multiple-selection tree and check the two new fields in `Meeting`.

<video controls playsinline preload="metadata" width="960" style="max-width: 100%; height: auto" poster="../206/CXBOX-1487-hierarchy-preview.png" aria-label="Choose the parent key and child collection for a meeting series">
    <source src="../206/CXBOX-1487-tree-hierarchy.mp4" type="video/mp4">
    <a href="../206/CXBOX-1487-tree-hierarchy.mp4">Watch the tree setup example</a>
</video>

## Added: Inspections for Tree, PickTreePopup and AssocTreePopup
<!-- CXBOX-1393 -->

IntelliJ IDEA now flags missing hierarchy fields and missing selection popups while you edit the widget. You can fix these problems before running the application.

**Hierarchy fields**

IDEA checks the top-level `fields` array. A field nested inside a `multifield` does not count.

| Missing field | What IDEA reports | Why it matters |
| --- | --- | --- |
| `parentId` | Error | The tree cannot link a record to its parent. |
| `isLeaf` | Weak warning | Even records without children show an expand arrow. |

In `"type": "Tree"`, press **Alt+Enter** on `"Tree"` to add `parentId`, or on `"type"` to add `isLeaf`. Each fix adds a hidden field with a `title`.

[![Use Add hidden field twice to add parentId and isLeaf to a Tree widget](206/CXBOX-1393-hierarchy-fields.gif)](206/CXBOX-1393-hierarchy-fields.gif)

If your tree uses different names, set `parentIdFieldKey` and `isLeafFieldKey` in `options.tree`. The checks and fixes use those names.

**Selection popups**

On each view that uses the widget, IDEA checks that the popup matches both the field type and the business component (BC) named in `popupBcName`.

* `pickTree` requires a `PickTreePopup` for single selection.
* `multivalueTree` requires an `AssocTreePopup` for multiple selection.

A regular list using the same BC cannot serve as a tree popup. If the popup is missing, press **Alt+Enter** on the value of `popupBcName` and choose **Add popup widget**. IDEA links a matching popup or creates one with both hierarchy fields.

**Parent BC for pickTree**

The popup BC must have the form's or list's BC as its parent. If the parent is missing or incorrect, IDEA highlights the `popupBcName` property name. Use **Alt+Enter** there to correct the parent in the Java declaration.

## Fixed: Keep the chosen name for multivalue display text
<!-- CXBOX-1158 -->

You can choose the name of the field that holds the text shown for a selection. **Add new field** now uses that name in both the widget and the generated Java code.

In this example, `key` is `meetings` and `displayedKey` is `meetingsText`. Press **Alt+Enter** on `meetings`, choose **Add new field**, then select `Meeting` and its `agenda` field.

=== "After"

    The widget keeps `meetingsText`. The generated Java field has the same name.

    [![After generation, displayedKey still reads meetingsText](206/CXBOX-1158-after.gif)](206/CXBOX-1158-after.gif)

=== "Before"

    The plugin always appended `DisplayedKey` to the main key. It replaced `meetingsText` with `meetingsDisplayedKey`.

    [![Generation replaces meetingsText with meetingsDisplayedKey](206/CXBOX-1158-before.gif)](206/CXBOX-1158-before.gif)

The default `meetingsDisplayedKey` still applies when the display name is missing, empty or identical to the main key.

For an existing `multivalue`, `multivalueHover` or `multivalueTree` field, you can run **Add new field** on a new `displayedKey` to add just the display text.

## Fixed: Show the missing field before checking pickMap
<!-- CXBOX-1197 -->

When setting up a selection list, you can now see which field to create first. IDEA waits until the main field exists before checking how values are copied from the selected record.

=== "After"

    Only `uiMissing` is highlighted. Once you create it, IDEA checks the field names and types in `pickMap`.

    [![Only the missing key uiMissing is highlighted](206/CXBOX-1197-after.png)](206/CXBOX-1197-after.png)

=== "Before"

    IDEA checked the mappings too early and also underlined both rows in `pickMap`.

    [![The missing key and both mapping rows are marked as errors](206/CXBOX-1197-before.png)](206/CXBOX-1197-before.png)

This applies to `pickList` and `inline-pickList`. Inside `pickMap`, names such as `bc`, `widget` and `key` are treated as field names.

## Fixed: Create business components and resolve missing AnySource fields
<!-- CXBOX-1133 -->

**Create new bc** could suggest an invalid name such as `null.Meeting` when it could not find the entity package in the selected controller. The wizard now looks for a package in the project and falls back to the service package.

In an **AnySource** widget, the editor used to offer only existing fields for a missing key in a selection list. For example, press **Alt+Enter** on a missing `pickList` key and choose **Add new field**. IDEA explains that you need to add the field manually to the data transfer object (DTO) or choose an existing field. This action leaves both files unchanged.

## Added: Detect DTO constructors that omit the record ID
<!-- CXBOX-1210 -->

IDEA now warns when a DTO constructor takes a single entity as its argument but leaves out the record ID. For example, `MeetingDTO` below copies the agenda without identifying the meeting.

[![IDEA flags the MeetingDTO constructor and offers to add the missing ID](206/CXBOX-1210-missing-id.png)](206/CXBOX-1210-missing-id.png)

Press **Alt+Enter** on the constructor name to insert the ID assignment. IDEA also recognises an ID set through `setId(...)` or another constructor.

## Added: Move an icon to the action it belongs to
<!-- CXBOX-585 -->

An icon placed after an action can apply to the last action group and cause an error if there is no group. IDEA can now move the icon and its display setting to the action for you.

Press **Alt+Enter** on `withIcon` and choose **Move withIcon into the action lambda**. In this example, the **Copy** action displays only the icon.

```java
Actions.builder()
    .action(a -> a.action("copy", "Copy")
        .withIcon(CxboxActionIconSpecifier.COPY, true))
    .build();
```

The fix applies to individual actions in a chain without groups. It leaves mass actions and existing icons unchanged.

## Added: Check signing and encryption settings in widgets
<!-- CXBOX-1316 -->

IDEA now points out missing settings and fields while you configure document signing or encryption in `options.cryptoGenerator`.

For example, if the signature file name comes from `signatureName` but the widget has no such field, press **Alt+Enter** on that name. Choose **Add hidden field** to create it or **Select correct value** to use an existing field.

[![IDEA previews the hidden signatureName field before adding it to the widget](206/CXBOX-1316-signature-field.png)](206/CXBOX-1316-signature-field.png)

Use **Add missing properties** to insert the settings required for the operation. Fill in the empty values with the action name and the field keys used by your project.

## Fixed: Spelling of platform names
<!-- CXBOX-1306 -->

In IntelliJ IDEA 2025.3, the spellchecker no longer flags `CxBox` and `TeSler` as typos. It still flags `cxBox` and `cxboz`.
