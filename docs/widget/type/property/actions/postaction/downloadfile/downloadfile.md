# downloadFile

Give the user a file your backend produced on the fly — a report, an export, a generated document — by uploading it
to [File storage](/features/element/filestorage/fileStorage/) first and downloading it by its internal file id.
Unlike [exportToExcel](/widget/type/property/actions/postaction/exporttoexcel/exporttoexcel/), you build the file's
content yourself.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

Nothing changes on the screen itself — the browser's own download starts, the same as downloading any other file.

## How does it look?

Click **Export** to generate and download `requests.csv` from File storage.

<video controls preload="metadata" width="736" aria-label="Generate and download the requests CSV from File storage">
  <source src="/widget/type/property/actions/postaction/downloadfile/download-file.mp4" type="video/mp4">
</video>

The same form also has a **Download logo** action for the [external URL example](../downloadfilebyurl/downloadfilebyurl.md).

## How to add?
??? Example

    **Step1** Build the file (here, a CSV of the current records), upload it with `CxboxFileService.upload(...)`,
    and add `PostAction.downloadFile(fileId)` to the invoker's result.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:exportCsv
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
