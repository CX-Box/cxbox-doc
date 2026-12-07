# preAction

`preAction` runs **before** an action's business logic, so you can check in with the user first: ask them to confirm,
just let them know something is happening, tell them up front that it can't be done right now, or show them a custom
popup of your own. There are 4 values.

## <a id="confirmation">CONFIRMATION</a>

Ask "are you sure?" before doing something that's costly or hard to undo — approving a request, sending an email,
charging a customer. The business logic only runs if the user confirms.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### How does it look?
![preaction-confirmation.png](preaction-confirmation.png)

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.confirm(...))` to the action — set your own `title`/`text`/`yesText`/
    `noText`, or leave it out entirely for a generic "Confirm the action?" dialog.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approve
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## <a id="information">INFORMATION</a>

Let the user know an operation has started and may take a moment — no question asked, the action just proceeds.
Useful for a bulk recalculation, an export, or anything that isn't instant and shouldn't look like the UI froze.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### How does it look?
![preaction-information.png](preaction-information.png)

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.info("..."))` — or `PreAction.info()` with no message for the default
    "The action is being performed" text.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approveAll
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## <a id="error">ERROR</a>

Tell the user up front that an action can't be performed right now, instead of letting them click it and find out
only after the backend rejects it — e.g. a business rule that forbids removing certain records. The business logic
never runs; only the error message is shown.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### How does it look?
![preaction-error.png](preaction-error.png)

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.error("..."))`. If whether the action is blocked depends on the record,
    compute the message from the current data instead of a constant string.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:removeApproved
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## <a id="custom">CUSTOM</a>

Show your own popup instead of the plain Yes/No dialog — e.g. let the user see or adjust a few fields before
confirming a mass operation, rather than just clicking "Yes". `confirmWithWidget(...)` is itself built on top of
`CUSTOM`.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### How does it look?
![preaction-custom.png](preaction-custom.png)

### How to add?
??? Example

    **Step1** Add `withPreAction(PreAction.confirmWithWidget(widgetName, cfw -> ...))`, where `widgetName` is a
    `*FormPopup.widget.json` on the same view and BC as the button.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approveSelected
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
