# Multifield

`Multifield` is a logical block containing any number of other field types. All fields in a logical block are readonly.
The typical scenario involves using a common field type (e.g., input, date) for 'main' data and a hint field type for 'secondary' data

## Basics
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample160/view/myexample160list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/multifield/basic){:target="_blank"}

### How does it look?

Logical blocks can be shown in different styles

1) Style 'list' is displaying each entry on its own line

2) Style 'inline' is displaying all data on the same line

=== "List widget"
    ![img_list.png](img_list.png)
=== "Info widget"
    ![img_info.png](img_info.png)
=== "Form widget"
    ![img_form.png](img_form.png)

Block containing with field type hint. `see more` [hint](/widget/fields/field/hint/hint)
=== "List widget"
    ![img_list_hint.png](img_list_hint.png)
=== "Info widget"
    ![img_info_hint.png](img_info_hint.png)
=== "Form widget"
    ![img_form_hint.png](img_form_hint.png)


### How to add?

??? Example
    
    === "List widget"
        Add `fields` and `style` to **_.widget.json_**.
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/fields/multifield/basic/myexample160list.widget.json
        --8<--
        ```     

    === "Info widget"
        Add `fields` and `style` to **_.widget.json_**.

        Multifield key use for to determine the order in which fields are displayed in the interface("options.layout").

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/fields/multifield/basic/myexample160info.widget.json
        --8<--
        ```

    === "Form widget"

        Add `fields` and `style` to **_.widget.json_**.

        Multifield key use for to determine the order in which fields are displayed in the interface("options.layout").

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/fields/multifield/basic/myexample160form.widget.json
        --8<--
        ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample160/view/myexample160list){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/multifield/basic){:target="_blank"}

## Placeholder
_not applicable_

## Color
_not applicable_

## Readonly/Editable
All fields in a logical block are readonly.


## Filtering
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample360){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/multifield/filtration){:target="_blank"}

`Filtering` allows you to search data based on criteria. The filter of a multifield column depends on the type of the fields in the block:

1. **Fields with a list of values** (enumeration): [dictionary](/widget/fields/field/dictionary/dictionary), [multipleSelect](/widget/fields/field/multipleSelect/multipleSelect), [radio](/widget/fields/field/radio/radio) - the user chooses the values from checkboxes. See [Fields with a list of values](#filtering-list).
2. **All other fields** (for example, `input`, `text`) - the user types the text of the filter. See [All other fields](#filtering-other).

### <a id="filtering-list">Fields with a list of values</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample361){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/multifield/filtrationenum){:target="_blank"}

The filter of a multifield column is a text field: the typed text is sent to the backend as is (`.equals`).
When the multifield contains a field with a list of values, for example a [radio](/widget/fields/field/radio/radio) field
that is backed by an enum in the DTO, only the full value of the enum (for example, `High`) filters the list.
Any other text, for example the beginning of the value (`Hi`), is not a value of the enum, so it does not filter the list
and all the records are shown again.

To filter by the values of the list, use the `filterBy` parameter of the multifield. It contains the key of another
column of the same widget, and the multifield column uses the filter of this column.
For a `radio`, `dictionary` or `multipleSelect` column it is a list of checkboxes with the values, and the user chooses the values
instead of typing them. The filter is applied to the field from `filterBy` (`customFieldRadio.equalsOneOf=["High","Low"]`).

#### How does it look?

=== "List widget"
    ![img_filtr_enum.png](img_filtr_enum.png)
=== "Info widget"
    _not applicable_
=== "Form widget"
    _not applicable_

#### How to add?
??? Example
    === "List widget"

        **Step 1** Add **@SearchParameter** with `EnumValueProvider` to the enum field of the corresponding **DataResponseDTO**
        and to the field with the key of the multifield, both with the name of the enum field.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/fields/multifield/filtrationenum/MyExample361DTO.java:searchParameter
        --8<--
        ```

        **Step 2** Add **fields.enableFilter** and **fields.setEnumFilterValues** for the field with the key
        of the multifield to the corresponding **FieldMetaBuilder**. The popup of the filter takes the values from them.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/fields/multifield/filtrationenum/MyExample361Meta.java:buildIndependentMeta
        --8<--
        ```

        **Step 3** Add `filterBy` with the key of the `radio` column to the multifield in **_.widget.json_**.
        The `radio` column has to be in the `fields` of the same widget. If it should not be shown as a separate column,
        add `"hidden": true` to it.
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/fields/multifield/filtrationenum/myexample361list.widget.json
        --8<--
        ```
    === "Info widget"
        _not applicable_
    === "Form widget"
        _not applicable_

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample361){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/multifield/filtrationenum){:target="_blank"}

### <a id="filtering-other">All other fields</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample360){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/multifield/filtration){:target="_blank"}

The filter is a text field: the typed text is sent to the backend as is (`.equals`).

#### How does it look?

=== "List widget"
    ![img_filtr_list.png](img_filtr_list.png)
=== "Info widget"
    _not applicable_
=== "Form widget"
    _not applicable_

Fields of type hint can be filtered as well: the filtering is case-insensitive and retrieves records containing the specified value at any position. `see more` [hint](/widget/fields/field/hint/hint/#filtering)

#### How to add?
??? Example
    === "List widget"

        **Step 1** Add **@SearchParameter** to corresponding **DataResponseDTO**. (Advanced customization [SearchParameter](/advancedCustomization/element/searchparameter/searchparameter))
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/fields/multifield/filtration/MyExample360DTO.java
        --8<--
        ```

        **Step 2**  Add **fields.enableFilter** to corresponding **FieldMetaBuilder**.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/fields/multifield/filtration/MyExample360Meta.java
        --8<--
        ```

        **Step 3**  Add field for block filter in parameter `key`.

        For example, for filtering on field  "customFieldAdditionalMulti" -  "key" = "customFieldAdditionalMulti"

        ```json
        {
          "title": "Custom multifield",
          "key": "customFieldAdditionalMulti",
          "type": "multifield",
          "style": "list",
          "fields": [
            {
              "title": "Custom Field Multi",
              "key": "customFieldMulti",
              "type": "input"
            },
            {
              "title": "New Custom Field Multi",
              "key": "customFieldAdditionalMulti",
              "type": "input"
            }
          ]
        }
        ```
    === "Info widget"
        _not applicable_
    === "Form widget"
        _not applicable_

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample360){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/multifield/filtration){:target="_blank"}

## Drilldown
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/MyExample4300/view/MyExample4300DrilldownKey){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/drilldown/drilldownfilter){:target="_blank"}

Configure [drilldown](/features/element/drilldown/drilldown/) separately for each field inside a multifield.
You can link some values and leave others as plain text. The multifield itself does not support drilldown.

### How does it look?

=== "List widget"
    ![Radio and Money links in Custom Field Multifield](../../../../new/v3.0.3/CXBOX-297-multifield-after.png)

### How to add?
??? Example
    === "List widget"
        **Step 1** Add a URL field to the DTO for each link and populate it for each record.

        **Step 2** In the widget's `.widget.json` file, find the multifield's `fields` array.
        For each value you want to make clickable, set `drillDownKey` to the name of the corresponding URL field in the DTO.

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/feature/drilldown/drilldownfilter/myexample4300withdrilldownkeylist.widget.json
        --8<--
        ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/MyExample4300/view/MyExample4300DrilldownKey){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/drilldown/drilldownfilter){:target="_blank"}

[Advanced customization](/features/element/drilldown/drilldown/#drilldownkey_multifield)

## Validation
_not applicable_

## Sorting
_not applicable_

## Required
_not applicable_