# refreshBc/refreshParentBc

Reload the BC's data after the invoker changed something the frontend wouldn't otherwise know about — a custom
action rarely returns the full picture of what changed, so telling the frontend to refetch is the simplest way to
make sure the screen matches the database. `refreshParentBc(bc)` does the same for the parent BC instead.

Either way, the refresh cascades down: it reloads the data of the BC you named **and of its own child BCs**, and it
drops the current selection (cursor) on that BC — so if a child widget was showing data for the previously selected
record, it reloads too, as if the user had re-selected it. `refreshParentBc(bc)` is exactly `refreshBc` called on
`bc`'s parent — it cascades the same way, just starting one level up.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## How does it look?
=== "Before"
    ![refreshbc-before.png](refreshbc-before.png)
=== "After"
    ![refreshbc-after.png](refreshbc-after.png)

The `Approve` button sets the status and, since its own `invoker` only returns the updated record for the one row it
touched, adds `refreshBc` so the screen is guaranteed to be in sync.

## How to add?
??? Example

    **Step1** Add `PostAction.refreshBc(bc)` to the invoker's result.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approve
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
