# Actions

`Actions` let the user act on business data right from the screen: save a record, delete it, approve it, send a
notification, export it to Excel, drill down into a related screen — whatever the business process calls for. Each
action is a button on a [Form](/widget/type/form/form/) widget, in a widget's toolbar, or on a record of a
[List](/widget/type/list/list/) / [Tree](/widget/type/tree/tree/) widget.

There are 2 types of actions:

* [**Standard (CRUD) actions**](#standard-crud-actions) — `create`/`save`/`cancel-create`/`delete`/`copy`/`associate`,
  reserved keys the frontend treats specially.
* [**Custom actions**](#custom-actions) — any other key, with your own business logic.

## Basic

### Anatomy of an action

Unlike most widget elements, actions are not declared in `*.widget.json` — they are declared **in the BC's
`Service`** (`getActions()`). Every action — standard or custom — is described by the same set of properties:

* **key** (`type`) — the action's identifier. A handful of keys are *reserved* for the standard CRUD actions
  (see [Standard (CRUD) actions](#standard-crud-actions)); any other string is a fully
  [custom action](#custom-actions).
* [**text**](#text) — (optional, can be an empty string) static button label.
* **icon** — (optional) static button icon, `withIcon(icon, showOnlyIcon)`.
* **availability condition** — (optional) `available(bc -> ...)`, a function of the current `BusinessComponent`
  deciding whether the button is shown.
* [**scope**](#scope) — (required) `BC`, `RECORD` or `MASS` — whether the action applies to the whole BC, to one
  selected record, or to several records at once.
* [**preAction**](#preaction) — (optional) what happens on the frontend **before** the backend is called:
  a confirmation / information / error dialog, or a custom one.
* **invoker** — the business logic that runs when the button is clicked (the standard CRUD actions use
  `doCreateEntity`/`doUpdateEntity`/`deleteEntity` instead, see [Standard (CRUD) actions](#standard-crud-actions)).
  It receives the BC and the current record, can change data, and returns an `ActionResultDTO` — the updated record
  and, optionally, one or more [postActions](#postaction).
* [**postAction**](#postaction) — (optional) what happens on the frontend **after** the invoker has run: refresh the
  BC, download a file, navigate to another screen, show a message, etc. It is not declared up front together with the
  other properties — the invoker attaches it to its result at the moment the action runs.
* fields validation results, business and other exceptions — the invoker can reject the action the same way
  `doUpdateEntity` does, see [Validation](/advancedCustomization/element/validation/validation/).

Clicking **any** action — standard or custom — always makes the same 3 requests: the action call itself, then
`GET /api/v1/data` and `GET /api/v1/row-meta` to refresh the record, see
[Custom-action](/basic/frontbackinteraction/#customactionapi). There is no action that runs purely on the frontend.

#### Example
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

```java
--8<--
{{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approve
--8<--
```

`"approve"` is the **key**, `"Approve"` is the **text**, `ActionScope.RECORD` is the **scope**, the lambda is the
**invoker**, and `PostAction.refreshBc(...)` is the **postAction** the invoker attaches to its result. There is no
`preAction` or custom `icon` here — both are optional.

## Standard (CRUD) actions

The framework reserves 6 keys (`ActionType`) that the frontend treats specially — it wires them into the standard
create/edit flow (enters/exits edit mode, keeps the row's draft state, feeds `cancel-create`/`save` into autosave,
and so on):

| Key (reserved) | Builder shortcut | Default text / icon | Shown when | How to add |
|---|---|---|---|---|
| `create` | `.create(...)` | *Add* / plus | the BC has a parent record (or is top-level) | [Form — Create](/widget/type/form/form/#standart_create) |
| `save` | `.save(...)` | *Save* / save | a record is selected | [Form — Save](/widget/type/form/form/#standart_save) |
| `cancel-create` | `.cancelCreate(...)` | *Cancel* / close | a new (unsaved) record is being created | [Form — Cancel-create](/widget/type/form/form/#standart_cancel_create) |
| `delete` | `.delete(...)` | *Delete* / delete | a record is selected | [Form — Delete](/widget/type/form/form/#standart_delete) |
| `copy` | `.action(act -> act.action(ActionType.COPY.getType(), "Copy")...)` | *Copy* / copy | a record is selected | [AssocListPopup](/widget/type/assoclistpopup/assoclistpopup/) |
| `associate` | `.associate(...)` | *Add* / plus | the BC has a parent record | [PickListPopup](/widget/type/picklistpopup/picklistpopup/) |

You don't have to add any of them — they only appear once you call the matching builder method in `getActions()`.
You *can* customize them: give `create`/`save`/`cancelCreate`/`delete` their own `text`, `availability condition`,
`preAction` or extra business logic — they keep the reserved key, so the frontend still treats them as the standard
action, with all its automatic wiring.

## Custom actions

Any key that isn't one of the 6 reserved above is a **custom action** — a button with your own business logic and no
special frontend wiring. Declare it with `.action(...)`: a key, a button text, a [scope](#scope), and an `invoker`
that runs your logic and returns the result (and, if needed, a [postAction](#postaction)).

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

`approve` is a plain custom action next to the standard `create`/`save`/`cancel-create`/`delete`: its `invoker` sets
`status` to `APPROVED` and the result tells the frontend to refresh the record ([postAction](#postaction)), the same
way `Save` would.

### How does it look?
=== "Before"
    ![customaction-before.png](customaction-before.png)
=== "After"
    ![customaction-after.png](customaction-after.png)

### How to add?
??? Example

    **Step1** Add a custom action to the corresponding **VersionAwareResponseService**, next to the standard ones.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:getActions
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

A custom action that goes through a longer backend call, shows a progress popup, and navigates away is covered
separately in [waitUntil and drillDownAndWaitUntil](/features/element/actions/postaction/drilldownandwaituntil/ddandwaituntil/).

## <a id="customvsfrontend">Custom action on a CRUD operation vs. a plain custom action</a>

Both are declared exactly the same way — `.action(key, text).scope(...).invoker(...)` — and both always call the
backend (there is no "frontend-only" action, see [Anatomy of an action](#anatomy-of-an-action)). The only thing that
makes a difference is the **key**:

* give it one of the 6 reserved keys (by using `.create(...)`/`.save(...)`/`.cancelCreate(...)`/`.delete(...)`/
  `.associate(...)`, or, for `copy` — which has no dedicated shortcut — `.action(act -> act.action(ActionType.COPY.getType(), "Copy")...)`)
  — and the frontend automatically does, **for free**, whatever it
  always does for that CRUD action: toggles edit mode, treats the record as a draft until it is saved, wires the
  button into autosave, etc. Your own code only has to add the extra business logic.
* give it any other key — and none of that happens automatically. It is a plain button: call the invoker, then apply
  whatever `preAction`/`postAction` the invoker returned. If you want it to *look and behave* like a CRUD action (for
  example, refresh the record the same way `Save` does, or navigate away the same way `Save` normally would), you
  have to reproduce that effect yourself — usually by returning the matching `postAction` and, if the standard action
  would have saved the record first, adding `withAutoSaveBefore()`.

The demo's meeting screen shows both approaches side by side, for the very same "save the record" scenario:

[:fontawesome-brands-github: GitHub](https://github.com/CX-Box/cxbox-demo/blob/main/src/main/java/org/demo/service/cxbox/inner/MeetingWriteService.java#L180-L290){:target="_blank"}

```java
.save(sv -> sv) // reserved key "save" — the frontend exits edit mode and treats the record as saved automatically
...
.action(act -> act
        .action("save-with-validation", "Save") // plain custom action with the reserved action's own text/icon
        .scope(ActionScope.RECORD)
        .invoker((bc, dto) -> {
            MeetingStartAndEndDateValidator.validateStartAndEndDate(bc, dto);
            return new ActionResultDTO<>(dto); // returning the (validated) record is all that happens automatically here
        })
)
...
.action(act -> act
        .scope(ActionScope.RECORD)
        .withAutoSaveBefore() // manually reproduces what the reserved "save" does before running
        .action("saveAndContinue", "Save")
        .withPreAction(PreAction.confirmWithWidget("meetingResultFormPopup", cfw -> cfw
                .title("Approvale?")
                .yesText("Approve and Save")
                .noText("Cancel")
        ))
        .invoker((bc, dto) -> {
            MeetingStartAndEndDateValidator.validateStartAndEndDate(bc, dto);
            return new ActionResultDTO<MeetingDTO>().setAction(
                    PostAction.drillDown(DrillDownType.INNER,
                            "/screen/meeting/view/meetingview/" + CxboxRestController.meeting + "/" + bc.getId()));
        })
)
```

`save-with-validation` and `saveAndContinue` are both **plain custom actions** — nothing in their key tells the
frontend they are related to saving. To make them behave like the real `Save` button, the service adds explicitly
what `Save` would have done anyway: `withAutoSaveBefore()` for the implicit save, and a `postAction`
(`PostAction.drillDown(...)`) for what should happen once the record is saved. The reserved `save` action above needs
none of that — the frontend already knows what a `save` click means.

A smaller, runnable version of the same idea is the `approve` action from [Custom actions](#custom-actions) above:
it is a plain custom action, so it adds `PostAction.refreshBc(...)` itself to refresh the record — the reserved
`save`/`create`/`delete`/`cancel-create` actions on the very same screen never need to, the frontend already does it
for them.

## <a id="text">Text</a>

!!! tips
    We recommend always using text with a string.
    If text is not specified, localized text will be used by default. see more [Localization](/features/locale/locale)

## <a id="scope">Scope</a>

`scope` decides which record(s) the action's `invoker` runs against:

* **`BC`** — the action is not tied to a selected record (a toolbar-level button, e.g. `Create`).
* **`RECORD`** — the action needs one selected row; the `invoker` receives that one record. This is the default.
* **`MASS`** — the action can run against several selected rows at once; it uses `massInvoker` instead of `invoker`
  (which receives the set of selected ids) and `MassActionResultDTO`, so a few rows can fail while the rest succeed.
  See [Mass operations](/widget/type/property/massoperations/massoperations/) for the full description.

[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/massoperations){:target="_blank"}

```java
--8<--
{{ external_links.github_raw_doc }}/feature/massoperations/MyExample6101Service.java:massEdit
--8<--
```

## <a id="preaction">preAction</a>

`preAction` runs **before** the invoker — it can ask the user to confirm the action, just inform them, or show that
the action cannot be run at all. `PreActionType` has 4 values:

### CONFIRMATION
A Yes/No dialog; the invoker only runs if the user confirms. `PreAction.confirm()` shows a generic
"Confirm the '%s' action?" with the default title; `PreAction.confirm(cf -> cf...)` lets you set your own `title`,
`text`, `yesText`, `noText` — or `confirmWithWidget(widgetName, cf -> ...)` to show a custom popup widget (a
`*FormPopup.widget.json` on the same view/BC) instead of the plain text dialog.

=== "confirm"
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/radio/validationconfirm){:target="_blank"}

    ```java
    --8<--
    {{ external_links.github_raw_doc }}/fields/radio/validationconfirm/MyExample30Service.java:getActions
    --8<--
    ```

=== "confirmWithWidget"
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/massoperations){:target="_blank"}

    ```java
    --8<--
    {{ external_links.github_raw_doc }}/feature/massoperations/MyExample6101Service.java:massEditCustomTitle
    --8<--
    ```

### INFORMATION
Shows an informational message before the invoker runs (no yes/no choice — the action proceeds). Default message:
"The '%s' action is being performed", or your own:

```java
.withPreAction(PreAction.info("Looking up external data, this can take a few seconds"))
```

### ERROR
Shows an error-styled message instead of running the invoker at all — use it when the backend already knows, at
meta-build time, that the action cannot be performed right now (this is different from a validation error the
invoker itself raises, see [Validation](/advancedCustomization/element/validation/validation/)):

```java
.withPreAction(PreAction.error("The record is locked by another user"))
```

### CUSTOM
Carries an arbitrary `customParameters` map instead of a fixed message, for a front-end-specific custom pre-action
handler: `PreAction.custom(message, Map.of("key", "value"))`. `confirmWithWidget(...)` above is itself built on top
of `CUSTOM`.

## <a id="postaction">postAction</a>

`postAction` is not declared on the action up front — the `invoker` attaches it to the `ActionResultDTO` it returns,
via `.setAction(...)` (or `.setActions(...)` for more than one). It tells the frontend what to do once the invoker
has finished:

| postAction | What happens on the frontend | See |
|---|---|---|
| `PostAction.refreshBc(bc)` | Reloads the BC's data (the grid or the form). `refreshParentBc(bc)` does the same for the parent BC. | [example](#refreshbc-example) |
| `PostAction.showMessage(type, text)` | Shows a toast/snackbar message. | [example](#showmessage-example) |
| `PostAction.drillDown(type, url)` | Navigates to another screen/view (`DrillDownType.INNER` — in place, or a new tab). `drillDownWithFilter(...)` adds filter parameters built from the current record. | [example](#drilldown-example) |
| `PostAction.waitUntil(field, value)...build()` | Polls a field until it reaches a given value, showing a progress popup. | [waitUntil and drillDownAndWaitUntil](/features/element/actions/postaction/drilldownandwaituntil/ddandwaituntil/) |
| `PostAction.drillDownAndWaitUntil(url, bc, field, value)...build()` | Drills down, then does the same polling on the target screen. | [waitUntil and drillDownAndWaitUntil](/features/element/actions/postaction/drilldownandwaituntil/ddandwaituntil/) |
| `PostAction.exportToExcel()` | Triggers the same Excel export as the widget's export button. | [example](#exporttoexcel-example) |
| `PostAction.downloadFile(fileId)` | Downloads a file already stored by [File storage](/features/element/filestorage/fileStorage/), by its internal id. | — |
| `PostAction.downloadFileByUrl(url)` | Downloads a file by an arbitrary URL instead of a stored file id. | — |
| `PostAction.openPickList(name)` | Opens a pick-list popup by widget name. | — |
| `PostAction.delayedRefreshBC(bc, seconds)` | Same as `refreshBc`, but after a delay — useful when the backend change isn't visible immediately (e.g. an async job). | — |
| `PostAction.postDelete()` | Signals that a record was deleted / a draft creation was cancelled. Attached automatically by the framework's own `delete`/`cancel-create` flow — you normally don't call it yourself. | — |

### <a id="refreshbc-example">refreshBc</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom/MyExample6111Service.java){:target="_blank"}

```java
--8<--
{{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approve
--8<--
```

### <a id="showmessage-example">showMessage</a>
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/massoperations){:target="_blank"}

```java
--8<--
{{ external_links.github_raw_doc }}/feature/massoperations/MyExample6101Service.java:massDelete
--8<--
```

### <a id="drilldown-example">drillDown</a>
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/postaction/waituntil/basic){:target="_blank"}

```java
--8<--
{{ external_links.github_raw_doc }}/feature/postaction/waituntil/basic/MyExample3233Service.java:getActions
--8<--
```

### <a id="exporttoexcel-example">exportToExcel</a>
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/postAction/base){:target="_blank"}

See [Excel export](/widget/type/property/export/excel/excel/) for the full widget-level configuration; `PostAction.exportToExcel()`
lets a custom action trigger the very same export.

<!--
#### <a id="Actionsgroups">Actions groups</a>
`Actions groups` group subset of available actions into a single button with drop down


##### How does it look?
=== "Form widget"
##### How to add?
??? Example
-->
