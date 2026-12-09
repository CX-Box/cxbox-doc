# postDelete

Tells the frontend that the record the user was working on no longer exists, so it should forget it:
reset the cursor of the business component (BC) and leave the record's page or reload the list.
In practice it is the result of **cancelling the creation of a record** (the standard `cancel-create` action).

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## When is it used?

The framework returns `postDelete` by itself in the `cancel-create` flow:

* the BC is not an inner BC (the draft was never persisted) — the framework clears the draft state and returns
  `postDelete` right away, the service is not called;
* the BC is an inner BC — the framework calls the `onCancel(bc)` method of the response service. By default
  it returns `postDelete`.

So if you add the standard Cancel button and don't override `onCancel`, `postDelete` is what the user's click produces:

```java
.create(crt -> crt.text("Add"))
.cancelCreate(ccr -> ccr.text("Cancel"))
```

!!! note
    The standard `delete` action does **not** return `postDelete`: `deleteEntity` returns an empty `ActionResultDTO`.
    If you need to control what the user sees after a delete, add a postAction yourself, for example
    [refreshBc](/widget/type/property/actions/postaction/refreshbc/refreshbc/).

## What does the frontend do?

1. Resets the cursor of the BC — there is no selected record anymore.
2. If the user is on the page of this record (the BC is in the current URL), navigates one level up,
   to the parent of the BC.
3. Otherwise reloads the data of the BC, so the draft row disappears from the list.

## How to use it?

### Standard

Nothing to do — add `cancelCreate` and leave `onCancel` as is (see above).

### Override `onCancel` and keep the default result

If an inner BC needs extra work on cancel, call your logic and return `postDelete` yourself.
`PostAction.postDelete()` is a public static method:

```java
@Override
public ActionResultDTO<MyDTO> onCancel(BusinessComponent bc) {
    // your cleanup, e.g. remove files uploaded for the draft
    return new ActionResultDTO<MyDTO>().setAction(PostAction.postDelete());
}
```

### Override `onCancel` and send the user somewhere else

Return another postAction instead. For example, the `Meeting` service of the demo takes the user back to the list:

```java
@Override
public ActionResultDTO<MeetingDTO> onCancel(BusinessComponent bc) {
    return new ActionResultDTO<MeetingDTO>().setAction(
            PostAction.drillDown(DrillDownType.INNER, "/screen/meeting/")
    );
}
```

In this case `postDelete` is not sent and the cursor cleanup above is not done — only the drill-down happens.

!!! warning
    `onCancel` is called only for inner BCs. For other BCs the framework returns `postDelete` without calling the
    service, so an override has no effect there.
