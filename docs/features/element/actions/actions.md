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

Unlike most widget elements, actions are not declared in `*.widget.json` — they are declared **in the BC's
`Service`** (`getActions()`). Every action — standard or custom — is described by the same set of properties:

* **key** (`type`) — the action's identifier. A handful of keys are *reserved* for the standard CRUD actions
  (see [Standard (CRUD) actions](#standard-crud-actions)); any other string is a fully
  [custom action](#custom-actions).
* **text** — (optional, can be an empty string) static button label.
* **icon** — (optional) static button icon, `withIcon(icon, showOnlyIcon)`.
* **availability condition** — (optional) `available(bc -> ...)`, a function of the current `BusinessComponent`
  deciding whether the button is shown.
* [**scope**](/features/element/actions/scope/scope/) — (required) `BC`, `RECORD` or `MASS` — whether the action applies to the whole BC, to one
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

!!! tips
    We recommend always giving an action its own `text` with a string. If `text` is not specified, localized text
    will be used by default, see more [Localization](/features/locale/locale).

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
special frontend wiring. Declare it with `.action(...)`: a key, a button text, a [scope](/features/element/actions/scope/scope/), and an `invoker`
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
makes a difference is the **key**: the frontend recognizes exactly the 6 reserved strings (`create`, `save`,
`cancel-create`, `delete`, `copy`, `associate`) and wires them into its create/edit flow for free; any other key is a
plain button that only does what its `invoker` and `preAction`/`postAction` tell it to. Below is, for each reserved
action, what the standard button does automatically, how to get a custom action as close to it as possible, and what
you genuinely cannot reproduce with a custom key.

### Save

**Standard**: validates the changed fields, calls the backend, merges the returned record into the row, and — because
the key is literally `save` — exits edit mode and clears the row's "changed" state.

**Custom**: give your action its own key and an `invoker` that persists the change and returns the updated record;
add `.withAutoSaveBefore()` if the action should also save whatever fields the user is currently editing first, and
return `PostAction.refreshBc(...)` (or another postAction) for what should visibly happen afterwards — none of that
is automatic for a custom key. The demo's meeting screen shows exactly this, for the very same "save the record"
scenario as the real `Save` button:

[:fontawesome-brands-github: GitHub](https://github.com/CX-Box/cxbox-demo/blob/main/src/main/java/org/demo/service/cxbox/inner/MeetingWriteService.java#L180-L290){:target="_blank"}

=== "Standard: save"
    ```java
    .save(sv -> sv) // the frontend exits edit mode and treats the record as saved automatically
    ```

=== "Custom: saveAndContinue"
    ```java
    .action(act -> act
            .scope(ActionScope.RECORD)
            .withAutoSaveBefore() // manually reproduces what the reserved "save" does before running
            .action("saveAndContinue", "Save")
            .invoker((bc, dto) -> {
                MeetingStartAndEndDateValidator.validateStartAndEndDate(bc, dto);
                return new ActionResultDTO<MeetingDTO>().setAction(
                        PostAction.drillDown(DrillDownType.INNER,
                                "/screen/meeting/view/meetingview/" + CxboxRestController.meeting + "/" + bc.getId()));
            })
    )
    ```

**What won't work the same**: the screen won't automatically leave edit mode and stop showing the record as "changed"
the way it does after a real `Save` click. Your custom button can still reload the data so it *looks* up to date, but
only the real `Save` button reliably clears the "you have unsaved changes" state.

### Create

**Standard**: adds a brand-new, *empty* row directly in the UI, with no backend call at all, and puts it into edit
mode so the user can fill it in; the row only reaches the backend once `save` is clicked.

**Custom**: not fully possible. Every action, custom or not, calls the backend first (see
[Anatomy of an action](#anatomy-of-an-action)) — a custom action's `invoker` runs *after* that call, so the closest
it can get is to create a real, already-persisted record (e.g. with sensible defaults) and
`PostAction.refreshBc(...)` to show it, or `PostAction.drillDown(...)` to a form for it:

=== "Standard: create"
    ```java
    .create(crt -> crt.text("Add")) // empty client-side row, no backend call yet
    ```

=== "Custom: createApproved"
    ```java
    .action(act -> act
            .action("createApproved", "Add approved")
            .scope(ActionScope.BC)
            .withoutAutoSaveBefore()
            .invoker((bc, dto) -> {
                MyEntity entity = new MyEntity();
                entity.setStatus(StatusEnum.APPROVED);
                repository.save(entity); // already persisted — unlike the standard draft row
                return new ActionResultDTO<>().setAction(PostAction.refreshBc(MyController.myBc));
            })
    )
    ```

**What won't work the same**: the user won't get an empty row to fill in before anything is actually saved. A custom
button always saves something to the database first, so there is no "blank draft the user can still walk away from
without a trace" — whatever appears on screen already exists.

### Cancel-create

**Standard**: discards the draft row the reserved `create` made, without ever having persisted it (for an inner BC,
via the `onCancel` hook instead of a real delete).

**Custom**: not meaningful. `cancel-create` only makes sense for the draft row that the reserved `create` produces —
once you are not using that reserved key, there is no unsaved draft to discard. A custom action that "undoes" a
record necessarily means deleting an already-persisted one, which is really [Delete](#delete), not Cancel-create.

**What won't work the same**: "undo, as if it never happened." By the time a custom button runs, the record it acts
on is already saved — so a custom "cancel" button is really a delete, not a true undo of something that was never
stored in the first place.

### Delete

**Standard**: calls `deleteEntity`, removes the row from the client, and the framework itself attaches
`PostAction.postDelete()` for the frontend's generic cleanup.

**Custom**: this is the one that *can* be reproduced almost exactly — call the repository yourself and refresh:

=== "Standard: delete"
    ```java
    .delete(dlt -> dlt.text("Delete")) // deleteEntity + automatic PostAction.postDelete()
    ```

=== "Custom: archive"
    ```java
    .action(act -> act
            .action("archive", "Archive")
            .scope(ActionScope.RECORD)
            .invoker((bc, dto) -> {
                repository.deleteById(bc.getIdAsLong());
                return new ActionResultDTO<>().setAction(PostAction.refreshBc(MyController.myBc));
            })
    )
    ```

**What won't work the same**: nothing, really — a custom button that deletes the record and refreshes the screen
looks and behaves exactly like the real `Delete` button to the user.

### Copy and associate

The same rule applies: give the action the reserved key (`copy`, `associate`) to get the frontend's own handling of
it for free — pre-filling a new row from the source record for `copy`, adding an existing external record to the
current BC for `associate` (see [AssocListPopup](/widget/type/assoclistpopup/assoclistpopup/) /
[PickListPopup](/widget/type/picklistpopup/picklistpopup/)). A custom action has to build that record itself in its
`invoker` — there is no shortcut for "copy this record's fields" or "attach that picked record" outside the reserved
keys.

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
