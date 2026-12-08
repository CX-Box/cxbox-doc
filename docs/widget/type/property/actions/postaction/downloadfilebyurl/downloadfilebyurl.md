# downloadFileByUrl

Give the user a file that already lives somewhere else — a CDN, another service, a public URL — without going
through [File storage](/features/element/filestorage/fileStorage/) at all. Use this when your backend doesn't own
the file; use [downloadFile](/widget/type/property/actions/postaction/downloadfile/downloadfile/) when it does.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

Nothing changes on the screen itself — the browser's own download starts, the same as downloading any other file.

## How to add?
??? Example

    **Step1** Add `PostAction.downloadFileByUrl(url)` to the invoker's result.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:downloadLogo
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
