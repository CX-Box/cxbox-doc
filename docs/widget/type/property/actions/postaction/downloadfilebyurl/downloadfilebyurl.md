# downloadFileByUrl

Give the user a file that already lives somewhere else — a CDN, another service, a public URL — without going
through [File storage](/features/element/filestorage/fileStorage/) at all. Use this when your backend doesn't own
the file; use [downloadFile](/widget/type/property/actions/postaction/downloadfile/downloadfile/) when it does.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

The browser downloads the file and the **Download progress** window shows its status. For a cross-origin URL,
the file host must allow the application's origin through CORS and expose a `Content-Disposition` header with
the filename.

## How does it look?

Click **Download logo** to download the SVG from its public URL. The public source in this demo omits the filename
header, so the recording supplies `logo.svg` when saving the downloaded file.

<video controls preload="metadata" width="736" aria-label="Download the SVG logo by public URL">
  <source src="/widget/type/property/actions/postaction/downloadfilebyurl/download-file-by-url.mp4" type="video/mp4">
</video>

The same form also has an **Export** action for the [generated CSV example](../downloadfile/downloadfile.md#how-does-it-look).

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
