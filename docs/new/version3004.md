# 3.0.4

* [cxbox/demo 3.0.4 git](https://github.com/CX-Box/cxbox-demo/tree/v.3.0.4), [release notes](https://github.com/CX-Box/cxbox-demo/releases/tag/v.3.0.4)

* [cxbox/core 5.0.4 git](https://github.com/CX-Box/cxbox/tree/cxbox-5.0.4), [release notes](https://github.com/CX-Box/cxbox/releases/tag/cxbox-5.0.4), [maven](https://central.sonatype.com/artifact/org.cxbox/cxbox-starter-parent/5.0.4)

* [cxbox-ui/core 2.9.0 git](https://github.com/CX-Box/cxbox-ui/tree/2.9.0), [release notes](https://github.com/CX-Box/cxbox-ui/releases/tag/2.9.0), [npm](https://www.npmjs.com/package/@cxbox-ui/core/v/2.9.0)

## **Key updates January 2027**

### CXBOX ([Demo](https://demo.cxbox.org))

#### Added: FileUpload - max file size limit per field
<!-- CXBOX-342 -->

A new setting `fileMaxSize` allows limiting the size of files uploaded through a `fileUpload` field.

**Backend** — call `fields.setFileMaxSize(MyDTO_.file, 10 * 1024 * 1024L)` in `buildIndependentMeta` to set a 10 MB limit.
The value is passed to the frontend via row-meta as `fileMaxSize` (bytes).

**Frontend** — when `fileMaxSize` is set for a field, the UI checks the file size before uploading.
If the file is too large, the upload is blocked and the notification list shows:
`"The file size limit of <size> has been exceeded"` (translated via i18n key `Skipped. File size exceeds the limit`).
The hint below the drag-and-drop zone also shows the limit: `"Supports files up to <size>"`.

If `fileMaxSize` is not set, there is no client-side size restriction.

This check applies to both single-file upload (`fileUpload` field) and bulk upload (the Upload operation on a widget).
Files dropped via drag-and-drop are also checked.

The size is displayed in a human-readable format using the `pretty-bytes` library (e.g. `10 MB`, `1.5 GB`).
