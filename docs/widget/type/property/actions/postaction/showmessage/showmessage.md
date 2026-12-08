# showMessage

Show a toast/snackbar message — the simplest way to tell the user the outcome of an action without navigating
anywhere or forcing them to close a dialog first, e.g. after a background or mass operation completes.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## How does it look?
![showmessage.png](showmessage.png)

## How to add?
??? Example

    **Step1** Add `PostAction.showMessage(MessageType, text)` to the invoker's (or `massInvoker`'s) result.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approveSelected
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
