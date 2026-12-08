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
* [**CUSTOM**](#custom) — show your own popup (a form, not a plain Yes/No dialog) for the user to review or fill in
  before confirming.

## <a id="confirmation">CONFIRMATION</a>

Ask "are you sure?" before doing something that's costly or hard to undo — approving a request, sending an email,
charging a customer. The business logic only runs if the user confirms.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### What can you customize?

The whole dialog is yours to word the way the business process needs: the heading, the explanation, and both
button labels (e.g. *"Approve this request?"* / *"The status will change to Approved and the assignee will be
notified."* / **Approve** / **Not now**, instead of a generic "Are you sure?" / Ok / Cancel). The one thing that's
never yours to change is the small **✕** in the dialog's corner — that's fixed frontend chrome, the same on every
dialog in the application, so it stays consistent no matter which action opened it.

### How does it look?
![preaction-confirmation.png](preaction-confirmation.png)

### What can you customize? (parameters)

| Parameter | Default | Description |
|---|---|---|
| `title` / `cf.withoutTitle()` | *"Are you sure?"* | The dialog heading |
| `text` / `cf.withoutText()` | Auto-generated, e.g. *"Confirm the action 'Approve'?"* | Body message |
| `yesText` | *"Ok"* | Confirm button label |
| `noText` | *"Cancel"* | Cancel button label |

The **✕ close icon** (top-right of dialog) is not a parameter — it's fixed frontend chrome, the same everywhere.

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.confirm(cf -> cf...))` to the action. Set `title`/`text`/`yesText`/
    `noText` to word the dialog for this specific action, or leave any of them out (or call `cf.withoutTitle()` /
    `cf.withoutText()`) to fall back to the generic *"Are you sure?"* / auto-generated text / *"Ok"* / *"Cancel"*.
    There's no parameter for the dialog's ✕ close icon — it isn't exposed to `preAction` at all, only the frontend
    component that renders every `Modal` controls it.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approve
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## <a id="information">INFORMATION</a>

Let the user know an operation has started and may take a moment — no question asked, the action just proceeds.
Useful for a bulk recalculation, an export, or anything that isn't instant and shouldn't look like the UI froze.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### What can you customize?

Just the heads-up message itself — e.g. *"Approving every pending request, this can take a few seconds"* instead
of the generic *"The action is being performed"*. The dialog's heading and its **Ok** button are always the same
everywhere in the app, whatever the action — there's nothing here to reword per action, so there's nothing to
"get wrong" either: every INFORMATION dialog looks and behaves the same way, only the message changes.

### How does it look?
![preaction-information.png](preaction-information.png)

### What can you customize? (parameters)

| Parameter | Default | Description |
|---|---|---|
| `message` | *"The action is being performed"* | The body message shown to the user |

Title and **Ok** button label are fixed and not configurable per-action from the backend.

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.info("..."))` — or `PreAction.info()` with no message for the default
    text. There's no `title`/`yesText`/`noText` builder for INFORMATION (unlike CONFIRMATION): the message is the
    only thing `preAction` lets you set here.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approveAll
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## <a id="error">ERROR</a>

Tell the user up front that an action can't be performed right now, instead of letting them click it and find out
only after the backend rejects it — e.g. a business rule that forbids removing certain records. The business logic
never runs; only the error message is shown.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### What can you customize?

Just the explanation of *why* — e.g. *"Approved requests cannot be removed"* instead of a generic failure message.
Make that message count: compute it from the actual record/rule instead of a constant string, so the user
immediately understands what to do differently. Same as INFORMATION, the heading and the **Ok** button are fixed
app-wide — there's no per-action wording for those, only the explanation changes.

### How does it look?
![preaction-error.png](preaction-error.png)

### What can you customize? (parameters)

| Parameter | Default | Description |
|---|---|---|
| `message` | *"The action cannot be performed"* | The error message explaining why the action is blocked |

Title and **Ok** button label are fixed, same as INFORMATION.

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.error("..."))`. If whether the action is blocked depends on the record,
    compute the message from the current data instead of a constant string — same restriction as INFORMATION:
    there's no `title`/button-label builder here, `preAction` only lets you set the message.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:removeApproved
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## <a id="custom">CUSTOM</a>

Show your own popup instead of the plain Yes/No dialog — e.g. let the user see or adjust a few fields before
confirming a mass operation, rather than just clicking "Yes". `confirmWithWidget(...)` is itself built on top of
`CUSTOM`.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### What can you customize?

The body of the popup is entirely yours — it's not the fixed Yes/No dialog of the other 3 types at all, it's your
own form (the `Name` field in the screenshot below is just an example; put whatever fields the business process
needs the user to see or fill in before confirming). The heading and the two button labels can be worded per
action too, same as CONFIRMATION (e.g. *"Approve the selected requests?"* / **Approve** / **Cancel**, instead of
the form's own default title and the generic Save/Cancel). The one constant, same as every other `preAction` type:
the popup's own **✕ close icon** — standard frontend chrome, not something you word per action.

### How does it look?
![preaction-custom.png](preaction-custom.png)

### What can you customize? (parameters)

| Parameter | Default | Description |
|---|---|---|
| `title` / `cfw.withoutTitle()` | The `title` from the `FormPopup` widget itself | The popup heading |
| `yesText` | *"Ok"* (frontend i18n) | Confirm button label |
| `noText` | *"Cancel"* (frontend i18n) | Cancel button label |
| Widget fields | (the `FormPopup`'s own fields) | Whatever the user sees and fills in before confirming |

The **✕ close icon** is not configurable — fixed frontend chrome.

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.confirmWithWidget(widgetName, cfw -> cfw...))`, where `widgetName` is a
    `*FormPopup.widget.json` on the same view and BC as the button. Set `title`/`yesText`/`noText` the same way as
    `confirm(...)`, or leave `title` out (or call `cfw.withoutTitle()`) to fall back to the `title` already set on
    the `FormPopup` widget itself.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approveSelected
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
