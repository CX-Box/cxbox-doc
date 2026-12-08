# openPickList

Open a pick-list popup already declared on the same view — e.g. let the user assign an existing record (a person, a
category) to the one they're working with, from a button rather than a dedicated picklist field.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

!!! info
    This is a rarer mechanism than the [picklist field type](/widget/fields/field/pickList/pickList/#basics)
    (`"type": "pickList"` with `popupBcName`/`pickMap` — see that article's "How to add?" for both), which opens
    its popup on its own when the user clicks the field — `openPickList` is for opening a popup from a button
    instead.

## How to add?
??? Example

    **Step1** Add a `*PickListPopup.widget.json` to the same view as the button.

    ```json
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/myexample6111assigneepicklistpopup.widget.json
       --8<--
    ```

    **Step2** Add `PostAction.openPickList(widgetName)` to the invoker's result, with the popup widget's name.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:assign
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
