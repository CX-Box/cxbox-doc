# exportToExcel

Trigger the same Excel export a widget's own export button would, from a custom action — useful when the export
should only be available after some other condition, or as part of a bigger action rather than its own button.

[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/postAction/base){:target="_blank"}

See [Excel export](/widget/type/property/export/excel/excel/) for the full widget-level configuration.

## How does it look?

Click **Custom export to excel** and confirm the export. The browser downloads an `.xlsx` workbook for the widget
that launched the action.

=== "List"
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/MyExample6500PostActionExportToExcel/view/myexample6500PostActionExportToExcelList){:target="_blank"}

    <video controls preload="metadata" width="1096" aria-label="Export a List widget to Excel with a custom action">
      <source src="/widget/type/property/actions/postaction/exporttoexcel/export-excel-list.mp4" type="video/mp4">
    </video>

=== "Tree"
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/MyExample6500PostActionExportToExcel/view/myexample6500PostActionExportToExcelTree){:target="_blank"}

    <video controls preload="metadata" width="1096" aria-label="Export a Tree widget to Excel with a custom action">
      <source src="/widget/type/property/actions/postaction/exporttoexcel/export-excel-tree.mp4" type="video/mp4">
    </video>

## How to add?
??? Example

    **Step1** Add `PostAction.exportToExcel()` to the invoker's result.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/widgets/property/excel/postAction/base/MyExample6500PostActionExportToExcelListService.java
       --8<--
    ```

    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/postAction/base){:target="_blank"}
