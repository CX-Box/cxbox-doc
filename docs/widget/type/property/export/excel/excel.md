# Export to Excel
`Export to Excel` enables users to download a .xlsx file containing the table's data.

This function is available:
 
* for widgets: [List](/widget/type/list/list),only mode **basic** [AdditionalList](/widget/type/additionallist/additionallist),[GroupingHierarchy](/widget/type/groupinghierarchy/groupinghierarchy),
[AssocListPopup](/widget/type/assoclistpopup/assoclistpopup/#export-to-excel), [PickListPopup](/widget/type/picklistpopup/picklistpopup/#export-to-excel),
[Tree](/widget/type/tree/tree/#export-to-excel), [AssocTreePopup](/widget/type/assoctreepopup/assoctreepopup/#export-to-excel), [PickTreePopup](/widget/type/picktreepopup/picktreepopup/#export-to-excel).

!!! info
    **The file is not a picture of the screen.** Its **columns** are the columns of the widget as the user sees them,
    with the customization of the displayed columns applied, plus the technical column `id` at the end. Its **rows** are
    **every** record of the business component that matches the filters of the user — not the current page of the
    widget, and for a tree widget not only the nodes the user has expanded. The file of a tree widget is flat, without
    the hierarchy and without the service fields `parentId` and `isLeaf`; the filter by the parent record is the way a
    tree loads a node, not a filter of the user, so it is not applied to the file.
    For the tree widgets available since [v3.0.3](/new/version3003/).

The export takes the first rows of the business component, their number is limited by `appExportExcelLimit`
(500 by default). When the limit is reached, the warning "The table contains a large amount of data - only the first
rows are presented in the report" is shown above the table.
* for fields: Hint, Multivalue, Inline, Pick List,Radio, Money, Percent, Number, Dictionary, Date Time With Seconds, Date, Checkbox, Date Time, Text, Input.
See more [field types](/widget/fields/fieldtypes/)

The export functionality is accessible via the gear icon and supports the following types:

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3134){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/inner){:target="_blank"}

* Inner source. Exports data retrieved directly from the database.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3136){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/any){:target="_blank"}
 
* Any source. Exports data obtained from microservices or other external sources.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3138){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/filtration){:target="_blank"}

* Filtration. Exports only the filtered data based on the user's applied filters.
 
## Basic
The Export function includes two parameters:

* Enabled -  true/false
* Title: None/Custom Name 
If the parameter is not specified, a default title is generated with the format: `List + current date`.

Example: `List 05-12-2024.xlsx`
A custom title can be provided if needed.

### How does it look?
=== "Inner source"
    ![inner_export_excel.gif](inner_export_excel.gif)
=== "Any source"
    ![any_export_excel.gif](any_export_excel.gif)
=== "Filtration"
    ![fltr_export_excel.gif](fltr_export_excel.gif)
=== "Tree"
    ![export_excel_tree.gif](export_excel_tree.gif)
=== "AssocTreePopup"
    ![export_excel_assoctree.gif](export_excel_assoctree.gif)
=== "PickTreePopup"
    ![export_excel_picktree.gif](export_excel_picktree.gif)

### How to add?
??? Example
      Add `export` to corresponding **widget.json**.
    
      ```  
      "export": {
        "enabled": true,
        "title": "Custom Name"
      }
      ```
      ```json
      --8<--
      {{ external_links.github_raw_doc }}/widgets/property/excel/inner/myexample3134list.widget.json
      --8<--
      ``` 

      * "Inner source"
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3134){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/inner){:target="_blank"}
      
      * "Any source"
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3136){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/any){:target="_blank"}

      * "Filtration"
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3138){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/filtration){:target="_blank"}

## <a id="calculatedtitle">Calculated title</a>
Available since [v3.0.2](/new/version3002/)

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3141/view/myexample3141list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/title){:target="_blank"}

The file gets the titles as the user sees them: `${field}` is replaced with the value of the field of the current record,
in the format of the field type, as on the screen.

The field can be hidden. To keep the format, hide it with `"hidden": true` and keep its type: a field of `"type": "hidden"` gives the raw value.

* The file name is the title of the widget, or `export.title` when it is set, and the current date. Without both, the file name is the current date.
* The column titles of the file are the column titles of the widget.

### How does it look?
![calctitle.png](calctitle.png)

The file of this widget is `Sales on 31.10.2026 25-11-2026.xlsx` with the column `Sum on 31.10.2026`.

### How to add?
??? Example
    === "Calculated title"
        Add `${field}` to the title of the widget or to the title of a column in **_.widget.json_**.
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/property/excel/title/myexample3141list.widget.json
        --8<--
        ```
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3141/view/myexample3141list){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/title){:target="_blank"}

    === "Export title"
        Add `${field}` to **export.title** in **_.widget.json_**.
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/property/excel/title/myexample3141exporttitle.widget.json
        --8<--
        ```
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3141/view/myexample3141exporttitle){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/title){:target="_blank"}

## <a id="exportlimit">Export limit</a>
Available since [v2.0.13](/new/version2013/) (core 4.0.0-M17)

The number of rows in the exported file is limited. The limit is set for the whole application
with the `cxbox.ui.app-export-excel-limit` parameter and is applied to all widgets with export.

| `app-export-excel-limit` value | Limit used                                                                   |
|--------------------------------|------------------------------------------------------------------------------|
| *not set*                      | Default. `500`                                                               |
| `1` – `10000`                  | The value from the parameter                                                 |
| more than `10000`              | `10000`. An error is written to the browser console: *"appExportExcelLimit: 20000 exceeds the maximum limit of 10000, the limit is set to 10000"* |

The maximum `10000` cannot be changed by the parameter: it protects the browser and the backend from too large exports.

If the file contains fewer rows than the table has (the total count of records of the BC with the applied filters),
a warning notification is shown:

*"The table contains a large amount of data - only the first **N** rows are presented in the report"*,
where **N** is the number of exported rows.

If all rows of the table are exported, no notification is shown.

### How to add?
??? Example
    **Step 1** Add the `app-export-excel-limit` parameter to `application.yml`

    ```yml
    cxbox:
      ui:
        app-export-excel-limit: 500
    ```

    **Step 2** Pass the parameter to the frontend in `featureSettings` (`LoginServiceImpl`).
    The frontend receives it in the `featureSettings` of the `/api/v1/login` response with the key `appExportExcelLimit`.

    ```java
    public Collection<SimpleDictionary> getFeatureSettings() {
        return Stream.of(
                feature(
                        UIProperties.APP_EXPORT_EXCEL_LIMIT,
                        uiProperties.getAppExportExcelLimit()
                )
                // other feature settings
        )...
    }
    ```

    **Step 3** Export must be enabled for the widget (`"export": {"enabled": true}` in **widget.json**), see [Basic](#basic).

!!! info
    The limit is applied on the frontend: it is the frontend that sends `_limit` in the export request.
    Cxbox core does not apply `app-export-excel-limit` to `_export=Excel` requests by itself.
