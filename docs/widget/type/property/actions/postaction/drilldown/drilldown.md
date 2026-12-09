# drillDown / drillDownWithFilter

Navigate the user to another screen or view once an action's invoker is done. Two variants:

* [**drillDown**](#drilldown) — navigate to a fixed URL, optionally passing the current record's id to open it
  directly (same formats as a [field drilldown](/features/element/drilldown/drilldown/)).
* [**drillDownWithFilter**](#drilldownwithfilter) — navigate to a URL **pre-filtered** to values from the current
  record, so the screen you land on already shows only the relevant rows.

## <a id="drilldown">drillDown</a>

Navigate the user to another screen or view once the invoker is done — e.g. open the result of a long-running
lookup, or take the user straight to the record they just acted on. This is the same navigation mechanism as a
field-level [drilldown](/features/element/drilldown/drilldown/), just triggered by an action instead of a field
click — see that article for the URL formats (`DrillDownType`) and transition rules in detail.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample32359/view/myexample3235fourthlevelbutton){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/navigation/tab/typestandard/MyExample3235Service.java){:target="_blank"}

### How does it look?

Click **Go to view hidden 2 level** to open the view configured in the action's URL.

<video controls preload="metadata" width="1096" aria-label="Navigate to a configured view with drillDown">
  <source src="/widget/type/property/actions/postaction/drilldown/drilldown-fixed.mp4" type="video/mp4">
</video>

### How to add?
??? Example

    **Step1** Add `PostAction.drillDown(DrillDownType, url)` to the invoker's result.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/navigation/tab/typestandard/MyExample3235Service.java:getActions
       --8<--
    ```

    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/navigation/tab/typestandard/MyExample3235Service.java){:target="_blank"}

## <a id="drilldownwithfilter">drillDownWithFilter</a>

The action version of [drilldown with fields filtration](/features/element/drilldown/drilldown/#to_view_with_fields_filtration):
instead of a constant URL, it builds the target view's URL **with filter query parameters derived from the current
record**, so the screen you land on is already filtered to what's relevant — e.g. clicking "Find CustomField" takes
the user to a list pre-filtered to records matching the field they just entered, instead of landing on an
unfiltered list they'd have to filter by hand.

### How does it look?

Enter a value in **Custom Field Number** and click **Filter**. The action passes the value to the target view and
the result list displays the matching row.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/MyExample4300/view/MyExample4300PostAction){:target="_blank"}

<video controls preload="metadata" width="1086" aria-label="Apply a field value as a drillDownWithFilter result filter">
  <source src="/widget/type/property/actions/postaction/drilldown/drilldown-filtered.mp4" type="video/mp4">
</video>

### How to add?
??? Example

    **Step1** Add `PostAction.drillDownWithFilter(drillDownType, url, fc -> fc.add(bc, dtoClass, fb -> fb...))` to
    the invoker's result. `fb` offers one method per field type (`.input(...)`, `.dictionaryEnum(...)`,
    `.multiValue(...)`, etc.) to turn a field's current value into a filter parameter on the target BC.

    ```java
       --8<--
       {{ external_links.github_raw_doc }}/other/drilldown/option/forfilter/MyExample3424ForFilterService.java:findOut
       --8<--
    ```

    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/other/drilldown/option/forfilter){:target="_blank"}
