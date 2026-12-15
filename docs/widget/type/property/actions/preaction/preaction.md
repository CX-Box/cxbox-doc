# preAction

`preAction` runs **before** an action's business logic, so you can check in with the user first: ask them to confirm,
just let them know something is happening, tell them up front that it can't be done right now, or show them a custom
popup of your own. There are 4 values:

* [**CONFIRMATION**](#confirmation) — ask "are you sure?" before something costly or hard to undo (approving a
  request, sending an email, charging a customer); the business logic only runs if the user confirms.
* [**INFORMATION**](#information) — let the user know an operation has started and may take a moment, without
  asking anything; the action proceeds regardless.
* [**ERROR**](#error) — tell the user up front that the action can't be performed right now, before they even try
  it; the business logic never runs.
* [**confirmWithWidget**](#confirmwithwidget) — show your own `FormPopup` widget instead of the plain Yes/No
  dialog, so the user can review or fill in fields before confirming.

Every value works the same way for an action of any [scope](/widget/type/property/actions/scope/scope/): below, each
value has an example for the `RECORD` scope (a button of a form, acts on the open record) and for the `BC` scope
(a button of a list toolbar, not tied to a record).

## <a id="confirmation">CONFIRMATION</a>

[:material-play-circle: Live Sample RECORD]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112form){:target="_blank"} ·
[:material-play-circle: Live Sample BC]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/preaction){:target="_blank"}

Ask "are you sure?" before doing something that's costly or hard to undo — approving a request, sending an email,
charging a customer. The business logic only runs if the user confirms.

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.confirm(cf -> cf...))` to the action. Set `title`/`text`/`yesText`/
    `noText` to word the dialog for this specific action, or leave any of them out (or call `cf.withoutTitle()` /
    `cf.withoutText()`) to fall back to the generic *"Are you sure?"* / auto-generated text / *"Ok"* / *"Cancel"*.
    There's no parameter for the dialog's ✕ close icon — it isn't exposed to `preAction` at all, only the frontend
    component that renders every `Modal` controls it.

    === "RECORD"
        ```java
           --8<--
           {{ external_links.github_raw_doc }}/feature/actions/preaction/MyExample6112Service.java:confirmRecord
           --8<--
        ```

    === "BC"
        ```java
           --8<--
           {{ external_links.github_raw_doc }}/feature/actions/preaction/MyExample6112Service.java:confirmBc
           --8<--
        ```

    [:material-play-circle: Live Sample RECORD]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112form){:target="_blank"} ·
    [:material-play-circle: Live Sample BC]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/preaction){:target="_blank"}

### How does it look?

=== "RECORD"
    ![confirmation-record.png](confirmation-record.png)

=== "BC"
    ![confirmation-bc.png](confirmation-bc.png)

The title, text and both button labels above are all worded for this specific action — not the framework's
generic defaults (see the table below).

### What can you customize?

| Parameter | Default | Description |
|---|---|---|
| `title` / `cf.withoutTitle()` | *"Are you sure?"* | The dialog heading |
| `text` / `cf.withoutText()` | Auto-generated, e.g. *"Confirm the action 'Approve'?"* | Body message |
| `yesText` | *"Ok"* | Confirm button label |
| `noText` | *"Cancel"* | Cancel button label |

The **✕ close icon** (top-right of dialog) is not a parameter — it's fixed frontend chrome, the same everywhere.

## <a id="information">INFORMATION</a>

[:material-play-circle: Live Sample RECORD]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112form){:target="_blank"} ·
[:material-play-circle: Live Sample BC]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/preaction){:target="_blank"}

Let the user know an operation has started and may take a moment — no question asked, the action just proceeds.
Useful for a bulk recalculation, an export, or anything that isn't instant and shouldn't look like the UI froze.

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.info("..."))` — or `PreAction.info()` with no message for the default
    text. There's no `title`/`yesText`/`noText` builder for INFORMATION (unlike CONFIRMATION): the message is the
    only thing `preAction` lets you set here.

    === "RECORD"
        ```java
           --8<--
           {{ external_links.github_raw_doc }}/feature/actions/preaction/MyExample6112Service.java:infoRecord
           --8<--
        ```

    === "BC"
        ```java
           --8<--
           {{ external_links.github_raw_doc }}/feature/actions/preaction/MyExample6112Service.java:infoBc
           --8<--
        ```

    [:material-play-circle: Live Sample RECORD]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112form){:target="_blank"} ·
    [:material-play-circle: Live Sample BC]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/preaction){:target="_blank"}

### How does it look?

=== "RECORD"
    ![information-record.png](information-record.png)

=== "BC"
    ![information-bc.png](information-bc.png)

The message above is worded for this specific action; the heading and the **Ok** button are always the same
everywhere in the app, whatever the action — there's nothing here to reword per action.

### What can you customize?

| Parameter | Default | Description |
|---|---|---|
| `message` | *"The action is being performed"* | The body message shown to the user |

Title and **Ok** button label are fixed and not configurable per-action from the backend.

## <a id="error">ERROR</a>

[:material-play-circle: Live Sample RECORD]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112form){:target="_blank"} ·
[:material-play-circle: Live Sample BC]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/preaction){:target="_blank"}

Tell the user up front that an action can't be performed right now, instead of letting them click it and find out
only after the backend rejects it — e.g. a business rule that forbids removing certain records. The business logic
never runs; only the error message is shown.

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.error("..."))`. If whether the action is blocked depends on the record,
    compute the message from the current data instead of a constant string — same restriction as INFORMATION:
    there's no `title`/button-label builder here, `preAction` only lets you set the message.

    === "RECORD"
        ```java
           --8<--
           {{ external_links.github_raw_doc }}/feature/actions/preaction/MyExample6112Service.java:errorRecord
           --8<--
        ```

    === "BC"
        ```java
           --8<--
           {{ external_links.github_raw_doc }}/feature/actions/preaction/MyExample6112Service.java:errorBc
           --8<--
        ```

    [:material-play-circle: Live Sample RECORD]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112form){:target="_blank"} ·
    [:material-play-circle: Live Sample BC]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/preaction){:target="_blank"}

### How does it look?

=== "RECORD"
    ![error-record.png](error-record.png)

=== "BC"
    ![error-bc.png](error-bc.png)

The message above explains *why*, computed from the actual record/rule, so the user immediately understands what
to do differently — same as INFORMATION, the heading and the **Ok** button are fixed app-wide.

### What can you customize?

| Parameter | Default | Description |
|---|---|---|
| `message` | *"The action cannot be performed"* | The error message explaining why the action is blocked |

Title and **Ok** button label are fixed and not configurable per-action from the backend.

## <a id="confirmwithwidget">confirmWithWidget</a>

[:material-play-circle: Live Sample RECORD]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112form){:target="_blank"} ·
[:material-play-circle: Live Sample BC]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/preaction){:target="_blank"}

Show your own `FormPopup` widget instead of the plain Yes/No dialog — e.g. let the user review or adjust a few
fields before confirming, rather than just clicking "Yes".

`confirmWithWidget` can be used with any action scope (`BC`, `RECORD`, or `MASS`), not only mass operations. Use
it for a single-record action when the user needs to fill in or review extra data before confirming — the popup
shows the same way regardless of how many records the action targets. The examples below use the `RECORD` and the
`BC` scope; for `MASS` see [Mass operations — with confirmation](/widget/type/property/massoperations/withconfirm/).

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.confirmWithWidget(widgetName, cfw -> cfw...))`, where `widgetName` is a
    `*FormPopup.widget.json` on the same view and BC as the button. Set `title`/`yesText`/`noText` the same way as
    `confirm(...)`, or leave `title` out (or call `cfw.withoutTitle()`) to fall back to the `title` already set on
    the `FormPopup` widget itself.

    === "RECORD"
        ```java
           --8<--
           {{ external_links.github_raw_doc }}/feature/actions/preaction/MyExample6112Service.java:confirmWithWidgetRecord
           --8<--
        ```

    === "BC"
        ```java
           --8<--
           {{ external_links.github_raw_doc }}/feature/actions/preaction/MyExample6112Service.java:confirmWithWidgetBc
           --8<--
        ```

    [:material-play-circle: Live Sample RECORD]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112form){:target="_blank"} ·
    [:material-play-circle: Live Sample BC]({{ external_links.code_samples }}/ui/#/screen/myexample6112/view/myexample6112list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/preaction){:target="_blank"}

### How does it look?

=== "RECORD"
    ![confirmwithwidget-record.png](confirmwithwidget-record.png)

=== "BC"
    ![confirmwithwidget-bc.png](confirmwithwidget-bc.png)

Unlike the other 3 types, this isn't the fixed Yes/No dialog at all — it's your own form (the `Name` field above
is just an example; put whatever fields the business process needs the user to see or fill in before confirming),
with the heading and both button labels worded per action too (*"Review the request before approving"* / **Approve** /
**Cancel**, instead of the form's own default title and the generic Save/Cancel).

### What can you customize?

| Parameter | Default | Description |
|---|---|---|
| `title` / `cfw.withoutTitle()` | The `title` from the `FormPopup` widget itself | The popup heading |
| `yesText` | *"Ok"* (frontend i18n) | Confirm button label |
| `noText` | *"Cancel"* (frontend i18n) | Cancel button label |
| Widget fields | (the `FormPopup`'s own fields) | Whatever the user sees and fills in before confirming |

The **✕ close icon** is not configurable.
