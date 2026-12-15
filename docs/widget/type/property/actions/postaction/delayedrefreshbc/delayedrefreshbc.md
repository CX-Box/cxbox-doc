# delayedRefreshBC

Instructs the frontend to re-fetch a BC's data after a fixed number of seconds — use it when the invoker only
*starts* an async background job (a long recalculation, a file generation, an external API call) rather than
finishing it, so the screen is refreshed once the result is ready without the user having to click again.

The two parameters are:

* **bc** (`BcIdentifier`) — which BC's data to reload. Same cascade rule as
  [refreshBc](/widget/type/property/actions/postaction/refreshbc/refreshbc/): reloads that BC and all its children,
  and drops the cursor on that BC.
* **seconds** (`Number`) — how long to wait before the reload fires. Set this to roughly the expected runtime of
  the background job (e.g. 3 seconds for a lightweight async task, 10–30 seconds for something heavier). There is
  no retry or polling — the frontend fires exactly one refresh after that delay regardless of whether the job
  finished, so if the job can take variable time, [waitUntil](/widget/type/property/actions/postaction/drilldownandwaituntil/ddandwaituntil/)
  is a better choice.

!!! warning
    `PostAction.delayedRefreshBC` is deprecated in core since 5.0.5 (`@Deprecated`), do not use it in new code.

    `delayedRefreshBC` is also deprecated in `@cxbox-ui/core` and commented out of the frontend's
    `OperationPostInvokeType` enum. The core library's default epic has no `case` for it, so out of the box the
    frontend silently ignores it. The sample works because the status is changed by an `@Async` backend method that
    happens to finish within the delay window — when the user next reloads the form they see the new status. If you
    need a real timed auto-refresh today, consider [waitUntil](/widget/type/property/actions/postaction/drilldownandwaituntil/ddandwaituntil/)
    instead, or implement the `delayedRefreshBC` case yourself in the demo frontend's custom epic.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## How to add?
??? Example

    **Step1** Add `PostAction.delayedRefreshBC(bc, seconds)` to the invoker's result, after kicking off the
    background work (here, an `@Async` method). See the warning above — the frontend must have a handler for
    `delayedRefreshBC` for the auto-refresh to fire; in a fresh project, add it to the custom epic yourself or
    use `waitUntil` instead.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:delayedApprove
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
