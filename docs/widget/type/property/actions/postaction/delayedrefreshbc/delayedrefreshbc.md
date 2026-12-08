# delayedRefreshBC

Same as [refreshBc](/widget/type/property/actions/postaction/refreshbc/refreshbc/), but after a delay — use it when the
invoker only *starts* a change (a background job, an async task) rather than finishing it, so an immediate refresh
would still show the old data.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

The status changes to `Approved` a couple of seconds after the click, once the background job finishes — with no
second click needed.

## How to add?
??? Example

    **Step1** Add `PostAction.delayedRefreshBC(bc, seconds)` to the invoker's result, after kicking off the
    background work (here, an `@Async` method).

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:delayedApprove
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
