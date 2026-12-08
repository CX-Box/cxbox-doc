# Actions

`Actions` let the user act on business data right from the screen: save a record, delete it, approve it, send a
notification, export it to Excel, drill down into a related screen — whatever the business process calls for. Each
action is a button on a [Form](/widget/type/form/form/) widget, in a widget's toolbar, or on a record of a
[List](/widget/type/list/list/) / [Tree](/widget/type/tree/tree/) widget.

There are 2 types of actions:

* [**Standard (CRUD) actions**](#standard-crud-actions) — `create`/`save`/`cancel-create`/`delete`/`associate`,
  reserved keys the frontend treats specially (plus `copy`, a reserved key with no actual special handling —
  see the note in that section).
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

* `"approve"` is the **key**
* `"Approve"` is the **text**
* `ActionScope.RECORD` is the **scope**
* the lambda is the **invoker**
* `PostAction.refreshBc(...)` is the **postAction** the invoker attaches to its result.

This is what the button itself looks like, next to the standard actions:

![example-action-button.png](example-action-button.png)

## Standard (CRUD) actions

The framework reserves 6 keys (`ActionType`), 5 of which the frontend treats specially:

| Key (reserved) | Builder shortcut | Default text / icon | Shown when | Works in |
|---|---|---|---|---|
| `create` | `.create(...)` | *Add* / plus | the BC has a parent record or is top-level| [Form](/widget/type/form/form/#standart_create), [List](/widget/type/list/list/#actions), [Tree](/widget/type/tree/tree/#actions), [GroupingHierarchy](/widget/type/groupinghierarchy/groupinghierarchy/#actions), [CardList](/widget/type/cardlist/cardlist/#actions), [PickListPopup](/widget/type/picklistpopup/picklistpopup/#standart_create), [PickTreePopup](/widget/type/picktreepopup/picktreepopup/#standart_create) |
| `save` | `.save(...)` | *Save* / save | a record is selected | [Form](/widget/type/form/form/#standart_save), [PickListPopup](/widget/type/picklistpopup/picklistpopup/#standart_save), [PickTreePopup](/widget/type/picktreepopup/picktreepopup/#standart_save) |
| `cancel-create` | `.cancelCreate(...)` | *Cancel* / close | a new (unsaved) record is being created | [Form](/widget/type/form/form/#standart_cancel_create), [PickListPopup](/widget/type/picklistpopup/picklistpopup/#standart_cancel_create), [PickTreePopup](/widget/type/picktreepopup/picktreepopup/#standart_cancel_create) |
| `delete` | `.delete(...)` | *Delete* / delete | a record is selected | [Form](/widget/type/form/form/#standart_delete), [CardList](/widget/type/cardlist/cardlist/#actions), [PickListPopup](/widget/type/picklistpopup/picklistpopup/#standart_delete), [PickTreePopup](/widget/type/picktreepopup/picktreepopup/#standart_delete), [AssocListPopup](/widget/type/assoclistpopup/assoclistpopup/#standart_delete), [AssocTreePopup](/widget/type/assoctreepopup/assoctreepopup/#standart_delete) |
| `associate` | `.associate(...)` | *Add* / plus | the BC has a parent record | [AssocListPopup](/widget/type/assoclistpopup/assoclistpopup/#Howtoaddbacis) |

In business terms, each of these means one specific thing to the user, regardless of the application:

* **create** — adds a new, empty record for the user to fill in.
* **save** — stores whatever the user just entered or changed.
* **cancel-create** — discards a record that was never saved.
* **delete** — removes an existing record.
* **associate** — attaches an already-existing record (picked from a popup) to the current one.

!!! info "`copy` is reserved but not actually wired up"
    `ActionType.COPY` (`.action(act -> act.action(ActionType.COPY.getType(), "Copy")...)`, default text *Copy*,
    copy icon, shown when a record is selected) exists in the enum, but — unlike the 5 keys above — it has no
    backend gateway handling (no `doCopyEntity`, nothing like it in `CrudmaGateway`/`*CrudmaService`) and isn't in
    the frontend's reserved operation list (`OperationTypeCrud`: `create`/`save`/`delete`/`associate`/`cancel-create`/
    `file-upload` — no `copy`). Nothing in cxbox-demo or cxbox-code-samples uses it either. In practice, declaring
    `copy` gets you the default icon/text/availability and nothing else — duplicating the record's fields is
    entirely up to your own `invoker`, exactly as if you had declared a plain [custom action](#custom-actions).

### How does it look?
=== "Before"
    ![standardaction-before.png](standardaction-before.png)
=== "After"
    ![standardaction-after.png](standardaction-after.png)

Clicking `Add` (`create`) adds a new record with the default status; `Save` then stores it.

### How to add?
??? Example

    **Step1** Call the matching builder method in `getActions()` — here, `create`/`save`/`cancelCreate`/`delete`.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:standardActions
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## Custom actions

Any key that isn't one of the 6 reserved above is a **custom action** — a button with your own business logic and no
special frontend wiring. Declare it with `.action(...)`: a key, a button text, a [scope](/widget/type/property/actions/scope/scope/), and an `invoker`
that runs your logic and returns the result (and, if needed, a [postAction](/widget/type/property/actions/postaction/postaction/)).

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

`approve` is a plain custom action next to the standard `create`/`save`/`cancel-create`/`delete`: its `invoker` sets
`status` to `APPROVED` and the result tells the frontend to refresh the record ([postAction](/widget/type/property/actions/postaction/postaction/)), the same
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
separately in [waitUntil and drillDownAndWaitUntil](/widget/type/property/actions/postaction/drilldownandwaituntil/ddandwaituntil/).

## <a id="customvsfrontend">Custom action on a CRUD operation vs. a plain custom action</a>

Both are declared exactly the same way — `.action(key, text).scope(...).invoker(...)` — and both always call the
backend (there is no "frontend-only" action, see [Anatomy of an action](#anatomy-of-an-action)). The only thing that
makes a difference is the **key**: the frontend recognizes exactly 5 reserved strings (`create`, `save`,
`cancel-create`, `delete`, `associate`) and wires them into its create/edit flow for free; any other key — including
`copy`, which looks reserved but isn't actually handled specially (see the note under [Standard (CRUD)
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

### Associate

Give the action the reserved key `associate` to get the frontend's own handling of it for free: adding an
already-picked external record to the current BC (see
[AssocListPopup](/widget/type/assoclistpopup/assoclistpopup/) /
[PickListPopup](/widget/type/picklistpopup/picklistpopup/)). A custom action has to build that link itself in its
`invoker` — there is no shortcut for "attach that picked record" outside the reserved key.

### Copy

Unlike the other reserved keys, `copy` is not actually a shortcut for anything — it's a plain custom action in
disguise. Declaring an action with the `copy` key gets you a default icon, text ("Copy") and availability check
(shown when a record is selected) for free, but no duplication behavior: nothing in the frontend or the backend
gateway copies the record's fields for you. Whether you use `ActionType.COPY.getType()` as the key or invent your
own, you have to write the exact same `invoker` — load the source record, build a new one from its fields, save it —
yourself. So there's nothing to "replicate as closely as possible" here: a `copy` action and a custom action with any
other key behave identically once you've written the invoker.

<!--
#### <a id="Actionsgroups">Actions groups</a>
`Actions groups` group subset of available actions into a single button with drop down


##### How does it look?
=== "Form widget"
##### How to add?
??? Example
-->
