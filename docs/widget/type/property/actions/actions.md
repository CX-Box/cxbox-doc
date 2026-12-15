# Actions

`Actions` let the user act on business data right from the screen: save a record, delete it, approve it, send a
notification, export it to Excel, drill down into a related screen — whatever the business process calls for. Each
action is a button on a [Form](/widget/type/form/form/) widget, in a widget's toolbar, or on a record of a
[List](/widget/type/list/list/) / [Tree](/widget/type/tree/tree/) widget.

There are 2 types of actions:

* [**Standard (CRUD) actions**](#standard-crud-actions) — [`create`](#standard-create)/[`save`](#standard-save)/
  [`cancel-create`](#standard-cancel-create)/[`delete`](#standard-delete)/[`associate`](#standard-associate), reserved keys the frontend
  treats specially.
* [**Custom actions**](#custom-actions) — any other key, with your own business logic.

## Basic
Every action — standard or custom — is described by the same set of properties:

* **key** (`type`) — the action's identifier. A handful of keys are *reserved* for the standard CRUD actions
  (see [Standard (CRUD) actions](#standard-crud-actions)); any other string is a fully
  [custom action](#custom-actions).
* **text** — (optional, can be an empty string) static button label.
* **icon** — (optional) static button icon, `withIcon(icon, showOnlyIcon)`.
* **availability condition** — (optional) `available(bc -> ...)`, a function of the current `BusinessComponent`
  deciding whether the button is shown.
* [**scope**](/widget/type/property/actions/scope/scope/) — (required) `BC`, `RECORD` or `MASS` — whether the action applies to the whole BC, to one
  selected record, or to several records at once.
* [**preAction**](/widget/type/property/actions/preaction/preaction/) — (optional) what happens on the frontend **before** the backend is called:
  a confirmation / information / error dialog, or a custom one.
* **invoker** — the business logic that runs when the button is clicked (the standard CRUD actions use
  `doCreateEntity`/`doUpdateEntity`/`deleteEntity` instead, see [Standard (CRUD) actions](#standard-crud-actions)).
  It receives the BC and the current record, can change data, and returns an `ActionResultDTO` — the updated record
  and, optionally, one or more [postActions](/widget/type/property/actions/postaction/postaction/).
* [**postAction**](/widget/type/property/actions/postaction/postaction/) — (optional) what happens on the frontend **after** the invoker has run: refresh the
  BC, download a file, navigate to another screen, show a message, etc. It is not declared up front together with the
  other properties — the invoker attaches it to its result at the moment the action runs.

Custom actions invoke the [custom-action API](/basic/frontbackinteraction/#customactionapi). Standard actions use
the request and UI flow for their reserved key, as shown below.

!!! tips
    We recommend always giving an action its own `text` with a string. If `text` is not specified, localized text
    will be used by default, see more [Localization](/features/locale/locale).

??? Example
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
    
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approve
    --8<--
    ```
    
      * `"approve"` is the **key**
      * `"Approve"` is the **text**
      * `ActionScope.RECORD` is the **scope**
      * the lambda is the **invoker**
      * `PostAction.refreshBc(...)` is the **postAction** the invoker attaches to its result.

## Standard (CRUD) actions

The framework reserves 5 keys (`ActionType`) that the frontend treats specially (the sixth, `copy`, is deprecated, see the note below the table):

| Key (reserved) | Builder shortcut | Default text / icon | Shown when | Works in |
|---|---|---|---|---|
| `create` | `.create(...)` | *Add* / :material-plus: | the BC has a parent record or is top-level| [Form](/widget/type/form/form/#standart_create), [List](/widget/type/list/list/#actions), [Tree](/widget/type/tree/tree/#actions), [GroupingHierarchy](/widget/type/groupinghierarchy/groupinghierarchy/#actions), [CardList](/widget/type/cardlist/cardlist/#actions), [PickListPopup](/widget/type/picklistpopup/picklistpopup/#standart_create), [PickTreePopup](/widget/type/picktreepopup/picktreepopup/#standart_create) |
| `save` | `.save(...)` | *Save* / :material-content-save-outline: | a record is selected | [Form](/widget/type/form/form/#standart_save), [PickListPopup](/widget/type/picklistpopup/picklistpopup/#standart_save), [PickTreePopup](/widget/type/picktreepopup/picktreepopup/#standart_save) |
| `cancel-create` | `.cancelCreate(...)` | *Cancel* / :material-close: | a new (unsaved) record is being created | [Form](/widget/type/form/form/#standart_cancel_create), [PickListPopup](/widget/type/picklistpopup/picklistpopup/#standart_cancel_create), [PickTreePopup](/widget/type/picktreepopup/picktreepopup/#standart_cancel_create) |
| `delete` | `.delete(...)` | *Delete* / :material-delete-outline: | a record is selected | [Form](/widget/type/form/form/#standart_delete), [CardList](/widget/type/cardlist/cardlist/#actions), [PickListPopup](/widget/type/picklistpopup/picklistpopup/#standart_delete), [PickTreePopup](/widget/type/picktreepopup/picktreepopup/#standart_delete), [AssocListPopup](/widget/type/assoclistpopup/assoclistpopup/#standart_delete), [AssocTreePopup](/widget/type/assoctreepopup/assoctreepopup/#standart_delete) |
| `associate` | `.associate(...)` | *Add* / :material-plus: | the BC has a parent record | [AssocListPopup](/widget/type/assoclistpopup/assoclistpopup/#Howtoaddbacis) |

!!! warning "Deprecated: `ActionType.COPY`"
    The sixth reserved key, `copy` (`ActionType.COPY`), is deprecated since core 5.0.5 and is not in the table above.
    The frontend does not handle it specially: it is a plain custom action with a default text, icon and availability
    (a record is selected), and nothing copies the record for you. Declare a custom action with your own key and write
    the `invoker` yourself, see [Custom action vs. a plain custom action](#customvsfrontend).

### Create { #standard-create }

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3300){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

Click **Add** to start a new record. In the inline form, the widget loads field metadata for the draft and opens
empty fields for input. The user can then choose **Save** to store the record or **Cancel** to discard the draft.

### How to add?
??? Example

    ```java
    .create(crt -> crt.text("Add"))
    ```

### How does it look?

<video controls preload="metadata" width="730" aria-label="Create a draft with Add">
  <source src="/widget/type/property/actions/crud-create.mp4" type="video/mp4">
</video>

### Save { #standard-save }

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3300){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

Enter a value in the form and click **Save**. The widget validates the changes and submits them. On success, it
applies the returned data to the record and clears its unsaved changes. The same button saves edits to an existing
record.

### How to add?
??? Example

    ```java
    .save(sv -> sv.text("Save"))
    ```

### How does it look?

<video controls preload="metadata" width="730" aria-label="Save a record after entering a field value">
  <source src="/widget/type/property/actions/crud-save.mp4" type="video/mp4">
</video>

### Cancel-create { #standard-cancel-create }

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3300){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

Click **Cancel** while creating a record to discard the draft and its unsaved field values. The widget exits
creation mode and returns to the previous record or the empty form. A service can use `onCancel` for additional
cleanup or navigation.

### How to add?
??? Example

    ```java
    .cancelCreate(ccr -> ccr.text("Cancel"))
    ```

### How does it look?

<video controls preload="metadata" width="730" aria-label="Cancel a draft and clear unsaved input">
  <source src="/widget/type/property/actions/crud-cancel-create.mp4" type="video/mp4">
</video>

### Delete { #standard-delete }

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3300){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

Click **Delete** on a saved record to remove it. The standard action invokes `deleteEntity`. When the server
confirms the deletion, the widget removes the record and clears the selection or selects another row.

### How to add?
??? Example

    ```java
    .delete(dlt -> dlt.text("Delete"))
    ```

### How does it look?

<video controls preload="metadata" width="730" aria-label="Delete a saved record from the form">
  <source src="/widget/type/property/actions/crud-delete.mp4" type="video/mp4">
</video>

### Associate { #standard-associate }

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3053/view/myexample3053list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

Click **Add** to open the association picker. Select existing records and click **Save** in the popup. The widget
passes the selected IDs to `doAssociate` and displays the resulting links. The sample labels its picker button
**Popup Assoc** and displays each association as a row in the list.

### How to add?
??? Example

    ```java
    .associate(ast -> ast.text("Popup Assoc"))
    ```

### How does it look?

<video controls preload="metadata" width="1066" aria-label="Pick an existing record and save its association">
  <source src="/widget/type/property/actions/crud-associate.mp4" type="video/mp4">
</video>

## Custom actions

Any key that isn't one of the 5 reserved above is a **custom action** — a button with your own business logic and no
special frontend wiring. Declare it with `.action(...)`: a key, a button text, a [scope](/widget/type/property/actions/scope/scope/), and an `invoker`
that runs your logic and returns the result (and, if needed, a [postAction](/widget/type/property/actions/postaction/postaction/)).

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

`approve` is a plain custom action next to the standard `create`/`save`/`cancel-create`/`delete`: its `invoker` sets
`status` to `APPROVED` and the result tells the frontend to refresh the record ([postAction](/widget/type/property/actions/postaction/postaction/)), the same
way `Save` would.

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
separately in [waitUntil and drillDownAndWaitUntil](/widget/type/property/actions/postaction/drilldownandwaituntil/ddandwaituntil/).

<div class="result" markdown>

<video controls preload="metadata" width="736" aria-label="Approve a request">
  <source src="/widget/type/property/actions/approve.mp4" type="video/mp4">
</video>

</div>

## <a id="customvsfrontend">Custom action on a CRUD operation vs. a plain custom action</a>

Both can be declared with `.action(key, text).scope(...).invoker(...)`. The property that
makes a difference is the **key**: the frontend recognizes exactly 5 reserved strings (`create`, `save`,
`cancel-create`, `delete`, `associate`) and wires them into its create/edit flow for free; any other key — including
`copy` (`ActionType.COPY`, deprecated since core 5.0.5), which looks reserved but isn't actually handled specially (see the note under [Standard (CRUD)
actions](#standard-crud-actions)) — is a plain button that only does what its `invoker` and `preAction`/`postAction`
tell it to. Below is, for each reserved action, what the standard button does automatically, how to get a custom action as close to it as possible, and what
you genuinely cannot reproduce with a custom key.

### Save

**Standard**: validates the changed fields, calls the backend, merges the returned record into the row, and — because
the key is literally `save` — exits edit mode and clears the row's "changed" state.

**Custom**: give your action its own key and an `invoker` that persists the change and returns the updated record;
add `.withAutoSaveBefore()` if the action should also save whatever fields the user is currently editing first, and
return `PostAction.refreshBc(...)` (or another postAction) for what should visibly happen afterwards — none of that
is automatic for a custom key. The demo's meeting screen shows exactly this, for the very same "save the record"
scenario as the real `Save` button:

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

**Standard**: the inline flow starts a draft in the UI and requests its field metadata. Clicking **Save** submits
the record to the backend.

**Custom**: the `invoker` runs on the backend when the button is clicked. It can create a record with defaults and
`PostAction.refreshBc(...)` to show it, or `PostAction.drillDown(...)` to a form for it:

=== "Standard: create"
    ```java
    .create(crt -> crt.text("Add")) // starts a draft for the user to fill in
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
via the `onCancel` hook instead of a real delete). The result is `PostAction.postDelete()` — see
[postDelete](/widget/type/property/actions/postaction/postdelete/postdelete/).

**Custom**: not meaningful. `cancel-create` only makes sense for the draft row that the reserved `create` produces —
once you are not using that reserved key, there is no unsaved draft to discard. A custom action that "undoes" a
record necessarily means deleting an already-persisted one, which is really [Delete](#delete), not Cancel-create.

**What won't work the same**: "undo, as if it never happened." By the time a custom button runs, the record it acts
on is already saved — so a custom "cancel" button is really a delete, not a true undo of something that was never
stored in the first place.

### Delete

**Standard**: calls `deleteEntity`, which deletes the entity and returns an empty `ActionResultDTO` — no postAction
is attached (`PostAction.postDelete()` belongs to [Cancel-create](#cancel-create), not to Delete).

**Custom**: this is the one that *can* be reproduced almost exactly — call the repository yourself and refresh:

=== "Standard: delete"
    ```java
    .delete(dlt -> dlt.text("Delete")) // calls deleteEntity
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

### Associate

Give the action the reserved key `associate` to get the frontend's own handling of it for free: adding an
already-picked external record to the current BC (see
[AssocListPopup](/widget/type/assoclistpopup/assoclistpopup/) /
[PickListPopup](/widget/type/picklistpopup/picklistpopup/)). A custom action has to build that link itself in its
`invoker` — there is no shortcut for "attach that picked record" outside the reserved key.

<!--
### Copy

Unlike the other reserved keys, `copy` is not actually a shortcut for anything — it's a plain custom action in
disguise. Declaring an action with the `copy` key gets you a default icon, text ("Copy") and availability check
(shown when a record is selected) for free, but no duplication behavior: nothing in the frontend or the backend
gateway copies the record's fields for you. Whether you use `ActionType.COPY.getType()` as the key or invent your
own, you have to write the exact same `invoker` — load the source record, build a new one from its fields, save it —
yourself. So there's nothing to "replicate as closely as possible" here: a `copy` action and a custom action with any
other key behave identically once you've written the invoker.


#### <a id="Actionsgroups">Actions groups</a>
`Actions groups` group subset of available actions into a single button with drop down


##### How does it look?
=== "Form widget"
##### How to add?
??? Example
-->
