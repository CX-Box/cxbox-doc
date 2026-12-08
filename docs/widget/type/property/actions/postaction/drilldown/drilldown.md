# drillDown

Navigate the user to another screen or view once the invoker is done — e.g. open the result of a long-running
lookup, or take the user straight to the record they just acted on. `DrillDownType.INNER` navigates in place;
`drillDownWithFilter(...)` adds filter parameters built from the current record.

[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/postaction/waituntil/basic){:target="_blank"}

## How to add?
??? Example

    **Step1** Add `PostAction.drillDown(DrillDownType, url)` to the invoker's result.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/postaction/waituntil/basic/MyExample3233Service.java:getActions
       --8<--
    ```

    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/postaction/waituntil/basic){:target="_blank"}
