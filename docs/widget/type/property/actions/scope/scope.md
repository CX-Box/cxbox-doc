# scope

`scope` decides which record(s) an action's business logic runs against when the user clicks it: nothing in
particular, exactly one record, or several at once. There are 3 values:

* [**BC**](#bc) — a toolbar-level button, not tied to any record — e.g. "approve every pending request at once".
* [**RECORD**](#record) — acts on exactly one record the user selected — e.g. "approve this one request".
* [**MASS**](#mass) — acts on several records the user picked together — e.g. "approve these 3 requests I just
  reviewed, leave the rest pending".

## <a id="bc">BC</a>

The action isn't tied to any particular record — it's a toolbar-level button, available even when nothing is
selected. Use it for actions that don't act on "this one row": adding a new record (`Create`), refreshing the whole
list, or a bulk operation that applies to everything at once (e.g. "approve every pending request").

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### How does it look?
=== "Before"
    ![scope-bc-before.png](scope-bc-before.png)
=== "After"
    ![scope-bc-after.png](scope-bc-after.png)

### How to add?
??? Example

    **Step1** Add an action with `scope(ActionScope.BC)` — it is shown regardless of whether a row is selected.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approveAll
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## <a id="record">RECORD</a>

The action needs exactly one selected record — the `invoker` receives that record. This is the default, and the
usual case for a business action: "approve *this* request", "send an email about *this* meeting" — something that
only makes sense for one specific record the user picked.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

### How does it look?
=== "Before"
    ![scope-record-before.png](scope-record-before.png)
=== "After"
    ![scope-record-after.png](scope-record-after.png)

### How to add?
??? Example

    **Step1** Add an action with `scope(ActionScope.RECORD)` (or leave `scope` out — it's the default) and an
    `invoker` that works with the selected record.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approve
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

## <a id="mass">MASS</a>

The user ticks several records (checkboxes in a list) and runs the action on all of them at once, with a
`massInvoker` instead of a plain `invoker`. Use it when reviewing records one by one would be tedious but a bulk
action for *everything* ([BC](#bc)) would be too broad — e.g. "approve these 3 requests I just reviewed together,
leave the rest pending". A few rows can fail while the rest still succeed (`MassActionResultDTO`).

There are 2 ways to get a `MASS` action: use one of the ready-made standard mass operations, or write your own.

### <a id="mass-standard">Standard mass operations</a>

For the common cases (change a value on every selected row, with or without asking the user first, delete, sign/encrypt)
cxbox already has a ready-made mechanism — you don't write a `massInvoker` by hand. See:

* [Mass operations — overview](/widget/type/property/massoperations/massoperations/)
* [Without confirmation](/widget/type/property/massoperations/withoutconfirm/)
* [With confirmation](/widget/type/property/massoperations/withconfirm/)
* [Signing and encrypting](/widget/type/property/massoperations/sign/)
* [Delete](/widget/type/property/massoperations/delete/)

### <a id="mass-custom">Custom mass operation</a>

When the standard mechanism doesn't fit, declare the action yourself with `scope(ActionScope.MASS)` and a
`massInvoker` — it receives the set of selected ids instead of one record, and returns a `MassActionResultDTO` so
individual rows can fail independently while the rest still succeed.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

#### How does it look?
=== "Before"
    ![scope-mass-before.png](scope-mass-before.png)
=== "After"
    ![scope-mass-after.png](scope-mass-after.png)

#### How to add?
??? Example

    **Step1** Add an action with `scope(ActionScope.MASS)` and a `massInvoker`.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/feature/actions/custom/MyExample6111Service.java:approveSelected
       --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}
