# 3.0.2

* [cxbox/demo 3.0.2 git](https://github.com/CX-Box/cxbox-demo/tree/v.3.0.2), [release notes](https://github.com/CX-Box/cxbox-demo/releases/tag/v.3.0.2)

* [cxbox/core 5.0.2 git](https://github.com/CX-Box/cxbox/tree/cxbox-5.0.2), [release notes](https://github.com/CX-Box/cxbox/releases/tag/cxbox-5.0.2), [maven](https://central.sonatype.com/artifact/org.cxbox/cxbox-starter-parent/5.0.2)

## **Key updates November 2026**

### CXBOX ([Demo](https://demo.cxbox.org))

#### <a id="ghMassOperations">Added: GroupingHierarchy widget - mass operations (NEW!)</a>
<!-- CXBOX-1401 -->

Mass operations are now available on the [GroupingHierarchy](/widget/type/groupinghierarchy/groupinghierarchy/) widget. Previously, the user could apply one action to many rows at once only on the [List](/widget/type/list/list/) widget. Now the same works for records grouped by several levels.

The mass operation guides the user through the same steps as on the List widget:

=== "Step 1: Select"
    Checkboxes appear next to the records. In GroupingHierarchy each record has to be selected separately: a group has no checkbox of its own, and the checkbox in the first line of a group selects only the first record of this group. Empty groups cannot be selected. The selected records are shown as tags above the table.  
    ![CXBOX-1401-gh-step1-select.png](v3.0.2/CXBOX-1401-gh-step1-select.png)
=== "Step 2: Review"
    The selected records are shown in read-only mode, in their groups, so the user can check the selection before going on.  
    ![CXBOX-1401-gh-step2-review.png](v3.0.2/CXBOX-1401-gh-step2-review.png)
=== "Step 3: Confirm (Optional)"
    Depending on the operation, this step shows a form for additional data or a confirmation text.  
    ![CXBOX-1401-gh-step3-confirm.png](v3.0.2/CXBOX-1401-gh-step3-confirm.png)
=== "Step 4: Results"
    The user sees the result of every record with the reason of each failure, can export the result to Excel and retry the operation for the failed records.  
    ![CXBOX-1401-gh-step4-results.png](v3.0.2/CXBOX-1401-gh-step4-results.png)

!!! info
    See the [Mass operations](/widget/type/property/massoperations/massoperations/) documentation.

#### <a id="massSignEncrypt">Added: List and GroupingHierarchy widget - mass sign and encrypt (NEW!)</a>
<!-- CXBOX-1401 -->

Users can now sign and encrypt the files of many rows of a [List](/widget/type/list/list/) or [GroupingHierarchy](/widget/type/groupinghierarchy/groupinghierarchy/) widget with CryptoPro in one go. This removes the need to open each record and sign its file one by one: the user selects the rows, chooses the certificate once and sees the progress of the rows (`done / total`), the processing can be stopped.

All types of signing and encrypting are available: signing, encrypting, signing and encrypting, encrypting and signing.

=== "List"
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3712/view/myexample3712massencryptsignlist){:target="_blank"}
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/encryptsign/encryptsign/mass){:target="_blank"}
    <video controls width="800">
    <source src="/widget/type/property/massoperations/sign/07_encrypt_sign_list_3712.mp4" type="video/mp4">
    </video>
=== "GroupingHierarchy"
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3712/view/myexample3712massencryptsigngh){:target="_blank"}
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/encryptsign/encryptsign/mass){:target="_blank"}
    <video controls width="800">
    <source src="/widget/type/property/massoperations/sign/08_encrypt_sign_gh_3712.mp4" type="video/mp4">
    </video>

!!! info
    See the [Mass operations - signing and encrypting](/widget/type/property/massoperations/sign/) documentation.

#### Added: sign and encrypt - huge files support (NEW!)
<!-- CXBOX-1428 -->

Signing and encryption with CryptoPro now work with large files, both in the signing popup and in mass operations.

Before - the whole file was given to the CryptoPro plugin at once. The plugin handles files of only 10-60 MB depending on the computer; on a larger file it could hang without an error, and the browser extension had to be restarted.

After:

* a **detached signature** and **encryption** work with a file of any size: the file is processed in parts;
* an **attached signature** (the file inside the signature) works up to 30 MB. A larger file is rejected at once with a clear message that shows the file size and the limit. The limit can be removed with the setting `REACT_APP_CRYPTOPRO_ATTACHED_ASSEMBLY`;
* when the plugin fails, the user sees a short title, advice what to do and the details: PIN dialog cancelled, certificate expired, plugin not found or outdated, file too large and others;
* a signature that the plugin returned empty is no longer shown as "signed".

!!! info
    See [Signing and encrypting - file size](/features/sign/sign/#file_size) for the limits and [settings and constants](/features/sign/sign/#constants).

#### <a id="chartHeight">Added: Column2D, DualAxes2D, Line2D, Pie1D, RelationGraph - plot area height (NEW!)</a>
<!-- CXBOX-1466 -->

The height of a chart can now be set. A chart placed next to a form stands level with it, so the screen looks neat and does not waste space.

Before - a chart always had its own fixed height and did not take into account the widgets next to it. Next to a short form, for example a filter form, the chart was much higher than the form, and an empty space was left under the form.

After - the height of the chart is set in rows of a standard form (`maxRows`), so it is easy to make it as high as the form next to it. This works the same way for [Column2D](/widget/type/column2d/column2d/#chartheight), [DualAxes2D](/widget/type/dualaxes2d/dualaxes2d/#chartheight), [Line2D](/widget/type/line2d/line2d/#chartheight), [Pie1D](/widget/type/pie1d/pie1d/#chartheight) and [RelationGraph](/widget/type/relationgraph/relationgraph/#chartheight), as well as Funnel and RingProgress. Without the setting the chart keeps its own height, as before.

=== "After"
    The chart is 3 rows high and stands level with the 3 rows of the form next to it.  
    ![CXBOX-1466-height-after.png](v3.0.2/CXBOX-1466-height-after.png)
=== "Before"
    The chart is much higher than the form next to it.  
    ![CXBOX-1466-height-before.png](v3.0.2/CXBOX-1466-height-before.png)

!!! info
    See the [Chart height](/widget/type/property/chartheight/chartheight/) documentation.

#### <a id="column2dDirection">Added: Column2D widget - direction support (NEW!)</a>
<!-- CXBOX-1466 -->

The bars of [Column2D](/widget/type/column2d/column2d/) can now grow not only up, but also down, to the right or to the left. Horizontal bars are handy when the categories have long names, such as client names: the names are read in full along the axis.

=== "Bottom to top (BT, default)"
    ![CXBOX-1466-mode-BT.png](v3.0.2/CXBOX-1466-mode-BT.png)
=== "Left to right (LR)"
    ![CXBOX-1466-mode-LR.png](v3.0.2/CXBOX-1466-mode-LR.png)
=== "Top to bottom (TB)"
    ![CXBOX-1466-mode-TB.png](v3.0.2/CXBOX-1466-mode-TB.png)
=== "Right to left (RL)"
    ![CXBOX-1466-mode-RL.png](v3.0.2/CXBOX-1466-mode-RL.png)

!!! info
    See [Column2D - Mode](/widget/type/column2d/column2d/#mode).

#### <a id="column2dValuePosition">Added: Column2D widget - value position support (NEW!)</a>
<!-- CXBOX-1466 -->

[Column2D](/widget/type/column2d/column2d/) can now show the value on every bar. The user reads the exact numbers at once and does not have to hover over each bar.

The value is shown after the end of the bar (`outer`) or in the middle of it (`inner`). By default the values are shown only in the tooltip.

=== "Without values (default)"
    ![CXBOX-1466-value-none.png](v3.0.2/CXBOX-1466-value-none.png)
=== "outer"
    ![CXBOX-1466-value-outer.png](v3.0.2/CXBOX-1466-value-outer.png)
=== "inner"
    ![CXBOX-1466-value-inner.png](v3.0.2/CXBOX-1466-value-inner.png)

!!! info
    See [Column2D - Label position](/widget/type/column2d/column2d/#labelposition).

#### Added: StatsBlock widget - colored tag (NEW!)
<!-- CXBOX-1467 -->

A block of [StatsBlock](/widget/type/statblocks/statblocks/) can show a field of its record as a colored tag right after the value, for example the change compared with the previous period. Each block has its own tag.

The color of the tag is set the same way as the color of a block, and it colors only the tag.

=== "With tag"
    ![CXBOX-1467-tag.png](v3.0.2/CXBOX-1467-tag.png)
=== "Without tag"
    ![CXBOX-1467-without-tag.png](v3.0.2/CXBOX-1467-without-tag.png)

!!! info
    See [StatsBlock - Tag](/widget/type/statblocks/statblocks/#Tag).

#### Added: fileUpload field - download progress
<!-- CXBOX-1470 -->

We have added the **Download progress** window: the user sees that the download of a file has started and how it goes.

=== "After"
    When the user downloads a file, the **Download progress** window opens at once and shows the received part of the file, as the **Upload progress** window of an upload. A download error is shown in the line of the file with the reason received from the server, instead of the error popup. A `postAction` of a `BusinessException` is not run, as for an upload.  
    ![CXBOX-1470-after.png](v3.0.2/CXBOX-1470-after.png)
=== "Before"
    Nothing changed on the screen until the file was downloaded completely, and the browser showed the file only at the end. With a large file or a slow file storage the user did not see that the download had started and clicked the file again and again. A download error was shown in a popup.  
    ![CXBOX-1470-before.png](v3.0.2/CXBOX-1470-before.png)

!!! info
    See [FileStorage - Download progress](/features/element/filestorage/fileStorage/#download_progress).

#### Added: radio field - vertical layout (NEW!)
<!-- CXBOX-1422 -->

The options of a [radio](/widget/fields/field/radio/radio/) field can now be placed one under another. Long options are easier to read this way, and the field does not stretch the form in width.

=== "horizontal (default)"
    The options are in a row.  
    ![CXBOX-1422-form-horizontal.png](v3.0.2/CXBOX-1422-form-horizontal.png)
=== "vertical"
    Each option is on its own line.  
    ![CXBOX-1422-form-vertical.png](v3.0.2/CXBOX-1422-form-vertical.png)

!!! info
    See [radio - Display Mode](/widget/fields/field/radio/radio/#displayMode).

#### Added: radio field - vertical limit (NEW!)
<!-- CXBOX-1422 -->

The [radio](/widget/fields/field/radio/radio/) field is used to choose one of a few options, and in real projects these options are often long phrases. Now you can limit the height of each option in rows, separately for view and edit mode, so one long option does not stretch the form. A cut option ends with **...**, the full text is shown in a tooltip.

=== "With limit"
    Each option takes up to 2 rows.  
    ![CXBOX-1422-height-limit.png](v3.0.2/CXBOX-1422-height-limit.png)
=== "Without limit"
    A long option takes as many rows as it needs.  
    ![CXBOX-1422-height-without-limit.png](v3.0.2/CXBOX-1422-height-without-limit.png)

!!! info
    See [radio - Value height](/widget/fields/field/radio/radio/#height).

#### Added: pickList, pickTree fields - selected records number in filter
<!-- CXBOX-252 -->

When a filter chosen in the popup of a [pickList](/widget/fields/field/pickList/pickList/) or [pickTree](/widget/fields/field/pickTree/pickTree/) is applied, the "..." badge shows the number of selected records.

=== "After" 
    ![CXBOX-252-after.png](v3.0.2/CXBOX-252-after.png)
=== "Before"
    ![CXBOX-252-before.png](v3.0.2/CXBOX-252-before.png)

#### Added: dictionary, multipleSelect fields - drop-down width
<!-- CXBOX-150 -->

The drop-down list of a [dictionary](/widget/fields/field/dictionary/dictionary/) and a [multipleSelect](/widget/fields/field/multipleSelect/multipleSelect/) field now adapts to the longest value, and a very long value is shortened with "..." and shown in a tooltip.

=== "dictionary"
    === "After"
        ![CXBOX-150-dictionary-after.jpg](v3.0.2/CXBOX-150-dictionary-after.jpg)
    === "Before"
        ![CXBOX-150-dictionary-before.jpg](v3.0.2/CXBOX-150-dictionary-before.jpg)
=== "multipleSelect"
    === "After"
        ![CXBOX-150-multipleselect-after.jpg](v3.0.2/CXBOX-150-multipleselect-after.jpg)
    === "Before"
        ![CXBOX-150-multipleselect-before.jpg](v3.0.2/CXBOX-150-multipleselect-before.jpg)

#### <a id="copyDetails">Added: Error popup - "Copy details"</a>
<!-- CXBOX-1384 -->
<!-- CXBOX-1250 -->

Every error popup now has a **Copy details** row. One click copies everything the support team needs to find the request in the server log: session id, screen and view, request, status, time of the request and the answer of the server. The arrow shows the same details right in the popup, so a screenshot is enough to start the investigation.

=== "After"
    The details row is always visible.  
    ![CXBOX-1384_error_popup_after.png](v3.0.2/CXBOX-1384_error_popup_after.png)
=== "Before"
    The same error: an empty popup, nothing to copy or to show on a screenshot.  
    ![CXBOX-1384_error_popup_before.png](v3.0.2/CXBOX-1384_error_popup_before.png)

=== "System error - After"
    ![CXBOX-1384_system_error_after_details.png](v3.0.2/CXBOX-1384_system_error_after_details.png)
=== "System error - Before"
    Only the response body was available under "Details".  
    ![CXBOX-1384_system_error_before.png](v3.0.2/CXBOX-1384_system_error_before.png)

??? info "Technical details: what is copied"
    * **Copy details** copies the details as JSON: session id (the same value is written to the [SIEM](/features/element/siem/siem/) log as `session: ...`), current screen, view and browser URL, request method and URL, HTTP status, request start and finish time, response headers and body. The last lines say what the token renewal stands on in this browser (`webLocks`, `indexedDb`) and the three [authorization constants](/features/element/authorization/keycloak/keycloakauthorization/#signInAgain) it runs with.
    * The arrow expands the same details on screen: session id, start and finish time, error code and request. Opening the details copies them as well.

    Example of the copied JSON:

    ```json
    {
      "sessionId": "3C1F67AF784230E3EB5DB594EA3B27EC",
      "clientId": 1789057000000,
      "login": "DEMO",
      "location": "http://localhost:3000/#/screen/meeting",
      "screen": "meeting",
      "view": "meetinglist",
      "statusCode": 403,
      "statusText": "Forbidden",
      "method": "GET",
      "url": "http://localhost:3000/api/v1/data/meeting/meetingStats?_page=1&_limit=5",
      "startedAt": "2026-09-10T18:26:00.410Z",
      "finishedAt": "2026-09-10T18:26:00.757Z",
      "responseHeaders": { "www-authenticate": "Bearer error=\"insufficient_scope\"" },
      "responseBody": null,
      "userAgent": "Mozilla/5.0 ...",
      "webLocks": true,
      "indexedDb": true,
      "userManager": "rotationSafe",
      "authErrorMode": "soft",
      "signInCallbackDetection": "oidcResponse"
    }
    ```

#### <a id="devPanel">Added: Dev panel - runtime inspections</a>
<!-- CXBOX-1110 -->

Before - when a widget was not shown on a view (for example, it has a type the core does not know), the developer saw an empty place and had to look for the reason in the server log and in the browser console.

After - the dev panel has a new indicator **Runtime errors** with the number of errors and warnings of the current view. A click opens the list of problems of the backend (meta validation) and of the frontend (errors of the browser), and in Debug mode the widget with a problem gets a colored frame.

=== "After"
    ![CXBOX-1110-after.png](v3.0.2/CXBOX-1110-after.png)
=== "Before"
    ![CXBOX-1110-before.png](v3.0.2/CXBOX-1110-before.png)

??? info "Technical details: what the list shows and how to turn it on"
    The **Runtime errors** indicator is next to **Refresh meta** and **Debug mode**. It shows the number of errors (red) and warnings (yellow) of the current view. A click opens a list:

    * **Backend** - problems found by the [meta validation](#metaValidation) of the core. Each problem shows the check, the widget or the view it belongs to, and the text, for example `Type "MyCustomList" (bc "client") is unknown to FieldExtractor beans, fields are hidden`. The name of the widget can be copied.
    * **Failed validators** - checks that failed themselves: their problems are unknown, see the server log.
    * **Frontend** - `console.error` and `console.warn`, uncaught errors and unhandled promise rejections of the browser. The same messages are counted, not repeated.

    Only the problems of the current view are shown. Frontend messages are cleared when the user goes to another view and at logout.

    In **Debug mode** the widget with a problem gets a red (error) or yellow (warning) frame, and the screen/view label of the debug panel is colored the same way when the view itself has problems.

    Turn the dev panel and the meta validation on in `application.yml` (in cxbox-demo they are on by default):

    ```yaml
    cxbox:
      meta:
        dev-panel-enabled: ${DEV_PANEL_ENABLED:true}
        validation:
          enabled: ${META_VALIDATION_ENABLED:true}
          log-level: ${META_VALIDATION_LOG_LEVEL:error}
    ```

    The results are given to the frontend in `LoginServiceImpl`:

    ```java
    .devPanelEnabled(metaConfigurationProperties.isDevPanelEnabled())
    .metaValidation(metaHotReloadService.validateMeta())
    ```

#### <a id="signInAgain">Added: Authorization - "Sign in again" popup</a>
<!-- CXBOX-1384 -->
<!-- CXBOX-1250 -->

When the session has expired (`401`) or the user has no roles (`403`), the user now sees a clear popup with the buttons **Sign in again** and **Sign out**. If the identity provider (OIDC/Keycloak) still has the user's session, signing in again does not ask for a password and returns the user to the same screen.

**Session has expired**  
=== "After"
    A popup is shown, every widget stays as it was.  
    ![CXBOX-1384_401_after.png](v3.0.2/CXBOX-1384_401_after.png)
=== "Before"
    Widgets were left empty and nothing explained what happened.  
    ![CXBOX-1384_401_before.png](v3.0.2/CXBOX-1384_401_before.png)

**The user has no roles**  
=== "After"
    The popup names the reason.  
    ![CXBOX-1384_403_after.png](v3.0.2/CXBOX-1384_403_after.png)
=== "Before"
    An empty "Error" popup without any text.  
    ![CXBOX-1384_403_before.png](v3.0.2/CXBOX-1384_403_before.png)

**A user without roles signs in**  
=== "After"
    The popup is shown on the start page: **Sign out** lets the user sign in as someone else.  
    ![CXBOX-1384_login_without_roles_after.png](v3.0.2/CXBOX-1384_login_without_roles_after.png)
=== "Before"
    The application stayed on the loading spinner forever.  
    ![CXBOX-1384_login_without_roles_before.png](v3.0.2/CXBOX-1384_login_without_roles_before.png)

!!! info
    See the [Keycloak authorization](/features/element/authorization/keycloak/keycloakauthorization/#signInAgain) documentation: the behavior of the buttons, the settings (`AUTH_ERROR_MODE` and others) and how to bring the changes to an existing project.

#### <a id="tokenRenewal">Fixed: Authorization - session lost in several tabs</a>
<!-- CXBOX-1384 -->
<!-- CXBOX-1250 -->

Before - identity providers with refresh token rotation (Keycloak *Revoke Refresh Token*, Auth0, Okta and others) allow to renew the session with a token only once. If the application was open in several tabs, or the user pressed F5 at the moment of renewal, the same token was sent twice. The provider took it for theft and closed the session: the user saw `401` errors and empty widgets, and only clearing the browser cache helped.

After - the application sends each token once for all tabs of the browser, also after F5. If a renewal failed, the session is continued through the identity provider without a password; in the worst case the user sees the new [Sign in again popup](#signInAgain).

!!! info
    See [Keycloak authorization - token renewal](/features/element/authorization/keycloak/keycloakauthorization/#tokenRenewal): how it works, what the user sees in each case, the recommended settings of the identity provider. Return to the old behavior with the constant `USER_MANAGER` = `original`.

#### <a id="rolesSync">Fixed: Authorization - returned roles stay inactive</a>
<!-- CXBOX-1384 -->
<!-- CXBOX-1250 -->

Before - when a user lost all roles in the identity provider, the roles were deactivated in the application. When the roles were returned in the identity provider, they stayed inactive, and the user could not work.

After - returned roles are activated again at the next login.

!!! info
    See [Keycloak authorization - roles synchronization](/features/element/authorization/keycloak/keycloakauthorization/#rolesSync).

#### Fixed: CryptoPro popup closes before signing ends
<!-- CXBOX-1390 -->

After - the user presses the button to sign or encrypt, the popup stays open and the button shows a spinner until CryptoPro has finished and the result is uploaded. The popup cannot be closed meanwhile, so the user cannot leave the form and lose the result.

Before - the popup closed at once, signing went on in the background without any sign of progress. With a long signing the user did not know if it was going on and could leave the form in the middle of it.

The search of the certificates in CryptoPro has also become faster.

=== "After"
    ![CXBOX-1390-after-1-signing.png](v3.0.2/CXBOX-1390-after-1-signing.png) 
=== "Before"
    ![CXBOX-1390-before-1-signing.png](v3.0.2/CXBOX-1390-before-1-signing.png)

#### Fixed: Tooltips and calendar richText toolbar
<!-- CXBOX-1358 -->

* Before - the tooltip with the full value of a `text` field shortened by [`text_maxDisplayed`](/widget/fields/field/text/text/?h=textmaxrows#support-for-truncating-long-values) could be cut off by the borders of the widget. After - it is shown over the widget.

=== "After"
    ![CXBOX-1358-list-after.png](v3.0.2/CXBOX-1358-list-after.png)
=== "Before"
    ![CXBOX-1358-list-before.png](v3.0.2/CXBOX-1358-list-before.png)

* Before - in the inline form of [CalendarList](/widget/type/calendarlist/calendarlist/) and [CalendarYearList](/widget/type/calendaryearlist/calendaryearlist/) the drop-down lists of the `richText` toolbar (headings, text color) were cut off by the form, and the event popup could close. After - the lists are shown over the form.

=== "After"
    ![CXBOX-1358-calendar-after.png](v3.0.2/CXBOX-1358-calendar-after.png)
=== "Before"
    ![CXBOX-1358-calendar-before.png](v3.0.2/CXBOX-1358-calendar-before.png)

#### Fixed: File upload - error reason for each file
<!-- CXBOX-1038 -->

After - when a file is not uploaded, the tooltip of its line in the **Upload progress** window shows the reason received from the server. Each file of a multi-upload gets its own text. The same works for a single file of a [fileUpload](/widget/fields/field/fileUpload/fileUpload/) field.

Before - every failed file showed the same text, "Error. File not loaded and no new row created", and it was not possible to tell why the file was not uploaded.

=== "After"
    ![CXBOX-1038-after.jpg](v3.0.2/CXBOX-1038-after.jpg)
=== "Before"
    ![CXBOX-1038-before.jpg](v3.0.2/CXBOX-1038-before.jpg)

!!! info
    See [Multi-upload files - Upload errors](/widget/type/property/multiupload/multiupload/#upload_errors).

#### Fixed: Multi-upload - drop zone when adding is not allowed
<!-- CXBOX-1218 -->

After - when adding files is not allowed (for example, the task is closed), the "Add Files" button is hidden and the drag-and-drop zone is gray and does not accept files. While the screen is loading the zone is gray too and becomes active when it is known that adding is allowed.

Before - the button was hidden, but the zone stayed active: the user could drop a file and start an upload that is not allowed.

=== "After"
    ![CXBOX-1218-after.png](v3.0.2/CXBOX-1218-after.png)
=== "Before"
    ![CXBOX-1218-before.png](v3.0.2/CXBOX-1218-before.png)

!!! info
    See [Multi-upload files - Availability](/widget/type/property/multiupload/multiupload/#availability). Nothing has to be configured: the zone follows the availability of its action.

#### Fixed: Notifications - "Close all" always visible
<!-- CXBOX-1384 -->

Before - the **Close all** button in the top right corner was visible even when there were no notifications.

After - the button is hidden until a notification appears.

#### Fixed: FormPopup - no "jumping" on forceActive fields
<!-- CXBOX-1433 -->

After - the user changes a `forceActive` field in a [FormPopup](/widget/type/formpopup/formpopup/) or in the confirmation of a mass operation with a form. The form stays on screen with the typed values, and a spinner is shown over it until the data is refreshed.

Before - after each change of such a field the whole form was replaced by a loading skeleton and drawn again. The popup "jumped", the user lost the place in the form and the focus.

=== "After"
    <video controls width="800">
    <source src="/new/v3.0.2/CXBOX-1433-after.mp4" type="video/mp4">
    </video>
=== "Before"
    <video controls width="800">
    <source src="/new/v3.0.2/CXBOX-1433-before.mp4" type="video/mp4">
    </video>

??? info "Technical details: how it works"
    The behavior is the same as on List, Form and Info: while the meta of the row is refreshed after a change of a `forceActive` field, the form stays on screen and a spinner is shown over it. The loading skeleton is shown only when the popup opens and there is nothing to show yet. The same works in the confirmation of a [mass operation](/widget/type/property/massoperations/massoperations/) with a form.

    See also [FormPopup](/widget/type/formpopup/formpopup/).

#### Fixed: Full text search - empty search on clear
<!-- CXBOX-325 -->

Before - when the user cleared the full text search field, the application searched by the text "null".

After - clearing the field removes the search, and the list shows all records again.

=== "After"
    ![CXBOX-325-after.png](v3.0.2/CXBOX-325-after.png) 
=== "Before"
    ![CXBOX-325-before.png](v3.0.2/CXBOX-325-before.png)

#### Fixed: hint filter - search by part of the value
<!-- CXBOX-1281 -->

After - when the user enters a part of the value in the filter of a [hint](/widget/fields/field/hint/hint/#filtering) field, the records that contain it are shown.

Before - only records with exactly the same value were found, so a partial value showed nothing.

=== "After"
    ![CXBOX-1281-after.gif](v3.0.2/CXBOX-1281-after.gif)
=== "Before"
    ![CXBOX-1281-before.gif](v3.0.2/CXBOX-1281-before.gif)

#### Fixed: List, Tree - column title with a value of the record
<!-- CXBOX-1464 -->

Before - a column title with `${...}` showed the template in the window of the columns ("Additional columns", "Change") and in the Excel export, while the header of the table showed the value of the record.

After - the window of the columns and the Excel export show the same title as the header. See [Calculated field title](/widget/type/list/list/#calculatedfieldtitle).

#### Fixed: AdditionalInfo - full width when hidden
<!-- CXBOX-318 -->

When all [AdditionalInfo](/widget/type/additionalinfo/additionalinfo/) widgets on the right are hidden by a show condition, the other widgets of the view take the whole width.

=== "widgets with AdditionalInfo"
    ![CXBOX-318-withAI.png](v3.0.2/CXBOX-318-withAI.png)
=== "widget with hidden AdditionalInfo"
    ![CXBOX-318-withoutAI.png](v3.0.2/CXBOX-318-withoutAI.png)

#### Fixed: File download - one automatic retry
<!-- CXBOX-1438 -->

Before - sometimes downloading or opening a file ended with the error `502 Bad Gateway`, although the file was in place, and the second attempt worked.

After - the application repeats the request once by itself, the user gets the file and does not see the error. If the second attempt fails too, the error is shown: for a download in the [Download progress](/features/element/filestorage/fileStorage/#download_progress) window, for the opening of a file as before.

!!! info
    See [FileStorage - one automatic retry](/features/element/filestorage/fileStorage/#download_retry).

#### Fixed: Export to Excel - calculated titles in the file
<!-- CXBOX-1468 -->

Before - `${field}` in the title of a widget or of a column stayed as is in the exported file: `Sales on ${period} 25-11-2026.xlsx` with the column `Sum on ${period}`.
A widget without a title gave the file `undefined 25-11-2026.xlsx`.

After - the file gets the titles as the screen shows them: `Sales on 31.10.2026 25-11-2026.xlsx` with the column `Sum on 31.10.2026`.
A widget without a title gives the file `25-11-2026.xlsx`.

!!! info
    See [Export to Excel - Calculated title](/widget/type/property/export/excel/excel/#calculatedtitle).

#### Fixed: showCondition by forceActive - data at once
<!-- CXBOX-1432 -->

After - the user changes a `forceActive` field of the parent, a child widget hidden by a `showCondition` becomes visible and shows its records at once.

Before - the child widget appeared empty, and the records came only after the user pressed Save.

#### Other Changes
see [cxbox-demo changelog](https://github.com/CX-Box/cxbox-demo/releases/tag/v.3.0.2)


### CXBOX 5.0.4 ([Core](https://github.com/CX-Box/cxbox/tree/cxbox-5.0.4))

#### Added: Drilldown filter by hint
<!-- CXBOX-1281 -->

A drilldown from a [hint](/widget/fields/field/hint/hint/#drilldown) field can now open the target view already filtered by the value of this field. The filter works by a part of the value and ignores case, the same way as the [filter of the field](/widget/fields/field/hint/hint/#filtering) and the `input` field.

??? info "Technical details: how to add"
    Use the new method `fb.hint(...)` in the filter builder of `setDrilldownWithFilter`:

    ```java
    fields.setDrilldownWithFilter(
            MyExampleDTO_.customFieldHint, DrillDownType.INNER, "/screen/MyExample/view/MyExamplelist/", fc ->
            fc.add(
                    CxboxMyExampleController.myexample,
                    MyExampleDTO.class,
                    fb -> fb.hint(MyExampleDTO_.customFieldHint, fields.getCurrentValue(MyExampleDTO_.customFieldHint).orElse(null))
            )
    );
    ```

    See also [DrillDown](/features/element/drilldown/drilldown/).

#### Fixed: Drilldown filter by several values
<!-- CXBOX-1465 -->

A drilldown filter by several values of a field now opens the target list with the records of any of these values, for example the [StatsBlock](/widget/type/statblocks/statblocks/#drilldown) block for the statuses New and In progress. Before, the values were sent as one value, and the list showed all records.

??? info "Technical details"
    `fb.dictionaryEnum`, `fb.dictionary` and `fb.radio` with a collection of values pass each value as a separate item of `equalsOneOf`, as the multivalue filter does:

    ```java
    fb.dictionaryEnum(MyExampleDTO_.status, List.of(StatusEnum.NEW, StatusEnum.IN_PROGRESS))
    ```

#### Added: Mass operations - row values and failed rows
<!-- CXBOX-1401 -->

For [mass signing and encryption](/widget/type/property/massoperations/sign/) the frontend does a part of the work itself (CryptoPro signs or encrypts the files in the browser) and sends the result of each row to the backend. The core now accepts this result:

* **Values of a row** - the backend receives the ids and names of the files created for each row.
* **Rows that failed on the frontend** - if the browser could not process a row (for example, it could not sign the file), the user sees this row with the reason in the result of the mass operation. The project can also react to such rows, for example write a log.

??? info "Technical details: how to read the values and the errors"
    * **Values of a row.** `MassDTO` has a new map `options`: the frontend sends with each row, for example, the ids and names of the signature and encrypted files. They are read with `mass.getOption(...)`. The platform keys are in `MassOptionType` (`SIGNATURE_FILE_ID`, `SIGNATURE_FILE_NAME`, `ENCRYPTED_FILE_ID`, `ENCRYPTED_FILE_NAME`); a project can add its own keys with an enum that implements `MassOptionTypeSpecifier`.
    * **Rows that failed on the frontend.** If the browser could not process a row, the frontend sends it with `success = false` and the reason in `errorMessage`.
        * `getMassIds_()` now returns only the rows that the backend has to process.
        * The new `getMassErrors_()` returns the rows that failed on the frontend, so the project can react to them, for example write a log.
        * The core adds these rows to the result of the action with the message from the frontend, so the user sees them in the result of the mass operation. The handler does not have to do anything; to show another message, return your own `MassDTO` with the id of the row.

    ```java
    String signatureFileId = mass.getOption(MassOptionType.SIGNATURE_FILE_ID);
    ```

    See [Mass operations - signing and encrypting](/widget/type/property/massoperations/sign/).

#### <a id="metaValidation">Added: Meta validation - unknown widgets</a>
<!-- CXBOX-1110 -->

Before - when a project added its own widget type and did not register a `FieldExtractor` for it, the widget was shown empty and nothing explained why.

After - the core checks the meta at startup and on every meta refresh, writes such widgets to the log and, when the dev panel is on, shows them in the [dev panel](#devPanel). A project can add its own checks.

??? info "Technical details: how the check works"
    * The check runs at startup and on every meta refresh, if it is turned on. Problems are written to the log; meta loading is not stopped.
    * The built-in check `WidgetFieldExtractorValidator` (title `Widget type without FieldExtractor`) reports every widget with a `bc` whose type no `FieldExtractor` supports. The log also gets a hint: change the type to a known one or register a `FieldExtractor` bean for the custom type.
    * When the dev panel is on, the results are also sent to the frontend at login: `MetaHotReloadService.validateMeta()` returns a list of `MetaValidationResult` (check, title, message, views, widgets, `executionFailed`), and `LoggedUser` has the new field `metaValidation`. The frontend shows them in the [dev panel](#devPanel).
    * A project can add its own checks: a Spring bean that implements `MetaValidator`. A check that fails itself is written to the log as a warning and does not stop the other checks.

    ```yaml
    cxbox:
      meta:
        validation:
          enabled: true     # default false: the check is off
          log-level: ERROR  # default ERROR; OFF - do not write problems to the log
    ```

#### Fixed: ResponseFactory - memory leak on fields with a wrong value type
<!-- CXBOX-1452 -->

A memory leak in the handling of fields that come with a wrong value type (for example, text in a number field) is fixed. Under load such a field could also lose its "Wrong format" error or get the error of another request. Now memory does not grow, and each form gets only its own errors.

??? info "Technical details"
    * `ResponseFactory` and `AnySourceResponseFactory` added a new `DeserializationProblemHandler` to the shared `cxboxObjectMapper` on every read and never removed it. Now one handler is added once.
    * Project code that reads with `cxboxObjectMapper` outside the factories gets a Jackson error for a wrong value type again, not `null`.


#### Fixed: File download - files and connections are released
<!-- CXBOX-1453 -->

Before - after a download the application did not release the file or the connection to the file storage. Under load it could run out of open files, and after several downloads interrupted by the user (for example, the tab was closed) files could not be downloaded or uploaded for a while.

After - the file and the connection are released when the download ends, also when the user leaves in the middle of it.

### CXBOX [documentation](https://doc.cxbox.org/)

#### Added: Chart widgets
<!-- CXBOX-1405 -->
<!-- CXBOX-1406 -->
<!-- CXBOX-1407 -->
<!-- CXBOX-1273 -->
We have provided descriptions of the widgets [Pie1D](/widget/type/pie1d/pie1d/), [Column2D](/widget/type/column2d/column2d/), [Line2D](/widget/type/line2d/line2d/), [DualAxes2D](/widget/type/dualaxes2d/dualaxes2d/) and [RelationGraph](/widget/type/relationgraph/relationgraph/). Examples of the charts have been added to the [Filtration](/widget/type/property/filtration/filtration/), [Sorting](/widget/type/property/sorting/sorting/) and [Pagination](/widget/type/property/pagination/pagination/) articles.

#### Added: Calendar widgets
<!-- CXBOX-1360 -->
<!-- CXBOX-1273 -->
We have provided descriptions of the widgets [CalendarList](/widget/type/calendarlist/calendarlist/) (events of a month, a week, a day) and [CalendarYearList](/widget/type/calendaryearlist/calendaryearlist/) (events of a whole day: holidays, deadlines, reports).

#### Added: File widgets
<!-- CXBOX-1409 -->
<!-- CXBOX-1410 -->
<!-- CXBOX-1411 -->
We have provided descriptions of the widgets [CardList](/widget/type/cardlist/cardlist/), [CardCarouselList](/widget/type/cardcarousellist/cardcarousellist/) and [FilePreview](/widget/type/filepreview/filepreview/). Examples of the cards have been added to the Filtration, Pagination, [Default page limit](/widget/type/property/defaultlimitpage/defaultlimitpage/) and [Multi-upload](/widget/type/property/multiupload/multiupload/) articles.

#### Added: DashboardList and collapse
<!-- CXBOX-1408 -->
<!-- CXBOX-716 -->
<!-- CXBOX-449 -->
We have provided descriptions of the [DashboardList](/widget/type/dashboardlist/dashboardlist/) widget (deprecated) and of the [collapse](/widget/type/property/collapse/collapse/) widget group: widgets of a view are combined into a group that can be collapsed and expanded.

#### Added: richText and hint fields
<!-- CXBOX-1402 -->
<!-- CXBOX-1281 -->
We have provided a description of the [richText](/widget/fields/field/richtext/richtext/) field (formatting, storage, content size) and extended the [hint](/widget/fields/field/hint/hint/) article with the color, readonly, filtering and drilldown sections. The Placeholder sections of all field articles say that the placeholder is shown for a read-only field as well.

#### Added: Drilldown tooltip
<!-- CXBOX-645 -->
<!-- CXBOX-778 -->
We have provided a description of the [drilldown tooltip](/features/element/drilldown/drilldown/#drilldown_tooltip): hovering over a `drilldown` field shows the buttons **Open link in new tab** and **Copy link address**.

#### Added: Filtration - filter groups
<!-- CXBOX-1382 -->
<!-- CXBOX-603 -->
<!-- CXBOX-245 -->
<!-- CXBOX-1431 -->
The [Filtration](/widget/type/property/filtration/filtration/) article describes the [default filter group](/widget/type/property/filtration/filtration/#default_filter_group), the priority of the filters, deleting a personal filter group and [how the personal filter group works with the full text search](/widget/type/property/filtration/filtration/#personal_filter_group_with_fulltextsearch). The filter group sections have "How does it look" and "How to add" for every widget that supports them.

#### Added: Pagination - page limits
<!-- CXBOX-951 -->
The [Pagination](/widget/type/property/pagination/pagination/#limitrules) article explains the difference between `availableLimitsList` (options in the dropdown) and `PAGE_LIMIT` (the default page limit).

#### Fixed: StatsBlock, List, HeaderWidget
<!-- CXBOX-317 -->
<!-- CXBOX-1063 -->
<!-- CXBOX-390 -->
The [StatsBlock](/widget/type/statblocks/statblocks/), [List](/widget/type/list/list/) and [HeaderWidget](/widget/type/headerwidget/headerwidget/) articles describe the show condition by parent entity and the properties of the title fields. The Title Color sections of the widget articles list pickList and inlinePickList among the applicable fields.

#### Added: Range filter - copy buttons
<!-- CXBOX-903 -->
<!-- CXBOX-877 -->
The copy buttons of the range filter were described in the release notes only. Now the Filtering sections of the [number](https://doc.cxbox.org/widget/fields/field/number/number/#filtering), [money](https://doc.cxbox.org/widget/fields/field/money/money/#filtering), [percent](https://doc.cxbox.org/widget/fields/field/percent/percent/#filtering), [date](https://doc.cxbox.org/widget/fields/field/date/date/#filtering), [dateTime](https://doc.cxbox.org/widget/fields/field/dateTime/dateTime/#filtering) and [dateTimeWithSeconds](https://doc.cxbox.org/widget/fields/field/dateTimeWithSeconds/dateTimeWithSeconds/#filtering) articles explain them: `>` copies the value of the first input into the second one, `<` copies the value of the second input into the first one, and a button is active only when its source field contains a value.
