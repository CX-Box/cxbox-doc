# refreshBc/refreshParentBc

Reload a BC's data after the invoker changed something the frontend wouldn't otherwise know about — a custom
action rarely returns the full picture of what changed, so telling the frontend to refetch is the simplest way to
make sure the screen matches the database. Two variants:

* [**refreshBc**](#refreshbc) — reload the BC you name.
* [**refreshParentBc**](#refreshparentbc) — reload that BC's **parent** instead, when the change actually affects
  the parent record (e.g. a computed total on the parent that depends on this child's data).

Either way, the refresh cascades down: it reloads the data of the target BC **and of its own child BCs**, and it
drops the current selection (cursor) on that BC — so if a child widget was showing data for the previously selected
record, it reloads too, as if the user had re-selected it.

## <a id="refreshbc">refreshBc</a>

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### How does it look?

<video controls preload="metadata" width="736" aria-label="Reload the request after approval">
  <source src="/widget/type/property/actions/approve.mp4" type="video/mp4">
</video>

The `Approve` button sets the status and, since its own `invoker` only returns the updated record for the one row it
touched, adds `refreshBc` so the screen is guaranteed to be in sync.

### How to add?
??? Example

    **Step1** Add `PostAction.refreshBc(bc)` to the invoker's result.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approve
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## <a id="refreshparentbc">refreshParentBc</a>

`refreshParentBc(bc)` is exactly `refreshBc` called on `bc`'s parent — it cascades the same way (reloading the
parent and all of the parent's children, dropping the parent's cursor too), just starting one level up. Use it
when a child action changes something the *parent* record itself shows — e.g. a child-record action that updates
a computed total or status that lives on the parent, which the child's own `refreshBc` wouldn't touch.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3160/view/myexample3160form10){:target="_blank"}

### How does it look?

Click **refresh Parent bc** on the child form to change the selected parent record's field. The parent list reloads
and displays the new value. The live sample names the parent directly with `refreshBc(parent)`.
`refreshParentBc(child)` produces the same post-action by resolving the parent from the child BC.

<video controls preload="metadata" width="1020" aria-label="Refresh the parent list after an action on the child form">
  <source src="/widget/type/property/actions/postaction/refreshbc/refresh-parent-bc.mp4" type="video/mp4">
</video>

### How to add?
??? Example

    **Step1** Add `PostAction.refreshParentBc(bc)` to a child BC's invoker's result, naming the child BC — the
    framework resolves its registered parent and refreshes that instead.

    ```java
    .invoker((bc, dto) -> {
        // ... update something that affects the parent record ...
        return new ActionResultDTO<>(entityToDto(bc, entity))
                .setAction(PostAction.refreshParentBc(CxboxMyExample3160Controller.myexample3162));
    })
    ```
