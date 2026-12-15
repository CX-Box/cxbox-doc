# GroupingHierarchy
 
`GroupingHierarchy`  widget presents shared information across multiple records, enabling rows to be grouped by one or more specified fields.


The availability of this function depends on the type:

This function is available for: MultivalueHover, Hint, Multivalue, MultipleSelect, Inline, PickList, Radio, Money, Number, Dictionary, DateTimeWithSeconds, Date, Checkbox, DateTime, Text, FileUpload.

See more [field types](/widget/fields/fieldtypes/)

## Basics
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3121){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/base){:target="_blank"}

`Grouping Hierarchy` mode features :

!!! Attention
    This widget is not recommended for large datasets because selected rows are stored in memory.
    The recommended maximum number of rows is less than 1000.

* All data should be sourced from the backend (e.g., with a backend page size set to 1000), 
    grouping is handled in-memory on the front end.

    If the backend indicates that the total line count exceeds the page size, the widget will switch to List mode, and the mode-switching icon will be highlighted in red. 
    Hovering over the icon will display the message `Warning!Rows were fetched from backend - limit for Grouping Hierarhical mode is ...(1000). Only GroupingHierarchy mode is available.`
    see more [Default limit page](/widget/type/property/defaultlimitpage/defaultlimitpage)

* The number of nesting levels is unlimited.

* Fields containing either a single element or no elements are displayed in their expanded form by default.The line is expanded by default if the expanded branch occupies the same amount of space as it does when collapsed.

* This widget is essentially a List widget with an added "grouping" feature, allowing users to toggle between a standard table view and a "grouping hierarchy" view.

* The query results are automatically ordered by the grouped fields. Custom sorting is not supported in this case.

### How does it look?
=== "Basic"
    ![groupinghierarhy.gif](groupinghierarhy.gif)
=== "Groupinghierarhy to List"
    ![groupinghierarhy_list.gif](groupinghierarhy_list.gif)

###  <a id="Howtoaddbacis">How to add?</a> 
??? Example
    **Step1** Create file **_.widget.json_** with type = **"GroupingHierarchy"**

    Add parameter **groupingHierarchy** with field for grouping.
    Fields keys from Fields widget block separated with comma.
    Field order is not important and will be taken from Fields block.

    ```json
     "groupingHierarchy": {
      "fields": [
        "customFieldDictionary"
      ]
    }
    ```

    Add existing field to a GroupingHierarchy widget. see more [Fields](#fields)
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/base/myexample3121gh.widget.json
    --8<--
    ```
 
    **Step2** Add widget to corresponding **_.view.json_**.

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/base/myexample3121gh.view.json
    --8<--
    ```

    **Step3** Add bc to **BC_PROPERTIES.csv**. see more [Default limit page](/widget/type/property/defaultlimitpage/defaultlimitpage)

    ```csv
    ID;BC;PAGE_LIMIT;SORT;FILTER
    1;'myexample';1000;NULL;'""'
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3121){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/base){:target="_blank"}

 
## <a id="Title">Title</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3139){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/title){:target="_blank"}

### Title Basic
`Title` for widget (optional)

There are types of:

* `constant title`: shows constant text.
* `constant title empty`: if you want to visually connect widgets by  them to be placed one under another
 
#### How does it look?
=== "Constant title"
    ![consttitle.png](consttitle.png)
=== "Constant title empty"
    ![empytitle.png](empytitle.png)
 
#### How to add?
??? Example
    === "Constant title"
        **Step1** Add name for **title** to **_.widget.json_**.
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/title/myexample3139gh.widget.json
        --8<--
        ```
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3139){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/title){:target="_blank"}


    === "Constant title empty"

        **Step1** Delete parameter **title** to **_.widget.json_**.
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/title/myexample3139emptytitle.widget.json
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3139){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/title){:target="_blank"}
        

### Title Color
`Title Color` allows you to specify a color for a title. It can be constant or calculated.

**Constant color**

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3133/view/myexample3133colorconst){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/colortitle){:target="_blank"}

*Constant color* is a fixed color that doesn't change. It remains the same regardless of any factors in the application.

**Calculated color**

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3133/view/myexample3133list){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/colortitle){:target="_blank"}

*Calculated color* can be used to change a title color dynamically. It changes depending on business logic or data in the application.

!!! info
    Title colorization is **applicable** to the following [fields](/widget/fields/fieldtypes/): date, dateTime, dateTimeWithSeconds, number, money, percent, time, input, text, dictionary, radio, checkbox, pickList, inlinePickList, multivalue, multivalueHover.

##### How does it look?
![colorwidget.png](colorwidget.png)

##### How to add?
??? Example
    === "Calculated color"

        **Step 1**   Add `custom field for color` to corresponding **DataResponseDTO**. The field can contain a HEX color or be null.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/colortitle/MyExample3133DTO.java
        --8<--
        ```  
 
        **Step 2** Add **"bgColorKey"** :  `custom field for color` and  to .widget.json.

        Add in `title` field with `${customField}` 

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/colortitle/myexample3133list.widget.json
        --8<--
        ``` 

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3133/view/myexample3133list){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/colortitle){:target="_blank"}

    === "Constant color"
 
        Add **"bgColor"** :  `HEX color`  to .widget.json.

        Add in `title` field with `${customField}` 

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/colortitle/myexample3133colorconstlist.widget.json
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3133/view/myexample3133colorconst){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/colortitle){:target="_blank"}

## <a id="bc">Business component</a>
This specifies the business component (BC) to which this form belongs.
A business component represents a specific part of a system that handles a particular business logic or data.

see more  [Business component](/environment/businesscomponent/businesscomponent/)

## <a id="Showcondition">Show condition</a>

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3121){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/base){:target="_blank"}

* `no show condition - recommended`: widget always visible

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3169/view/myexample3171gh){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/showcondition/bycurrententity){:target="_blank"}

* `show condition by current entity`: condition can include boolean expression depending on current entity fields. Field updates will trigger condition recalculation only on save or if field is force active

<!--
  [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3005/view/myexample3007showcondform){:target="_blank"} ·
  [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/form/showcondition/bycurrententity){:target="_blank"}
 
* `show condition by parent entity`: condition can include boolean expression depending on parent entity. Parent field updates will trigger condition recalculation only on save or if field is force active shown on same view
-->
!!! tips
    It is recommended not to use `Show condition` when possible, because wide usage of this feature makes application hard to support.

#### <a id="howdoesitlook">How does it look?</a>
=== "no show condition"
    ![groupinghierarhy.gif](groupinghierarhy.gif)
=== "show condition by current entity"
    ![show_cond_current.gif](show_cond_current.gif)
<!--
=== "show condition by parent entity"
    ![show_cond.gif](show_cond.gif)
-->

#### <a id="howtoadd">How to add?</a>
??? Example

    === "no show condition"
        see [Basic](#Howtoaddbacis)

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3121){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/base){:target="_blank"}

    === "show condition by current entity"
        **Step1** Add **showCondition** to **_.widget.json_**. see more [showCondition](/widget/type/property/showcondition/showcondition)
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/showcondition/bycurrententity/myexample3171showcond.widget.json
        --8<--
        ```
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3169/view/myexample3171gh){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/showcondition/bycurrententity){:target="_blank"}

<!--
    === "show condition by parent entity"
        **Step1** Add **showCondition** to **_.widget.json_**. see more [showCondition](/widget/type/property/showcondition/showcondition)
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/showcondition/byparententity/child/myexample3107.widget.json
        --8<--
        ```
-->

## <a id="fields">Fields</a>
Fields Configuration. The fields array defines the individual fields present within the form.

```json
{
    "label": "Custom Field",
    "key": "customField",
    "type": "input"
}
```

* **"label"**

  Description:  Field Title.
  
  Type: String(optional).
  
* **"key"**
  
    Description: Name field to corresponding DataResponseDTO.
  
    Type: String(required).
  
* **"type"**
  
  Description: [Field types](/widget/fields/fieldtypes/)
  
  Type: String(required).

### How to add?
??? Example

    === "With plugin(recommended)"
        **Step 1** Download plugin
            [download Intellij Plugin](https://doc.cxbox.org/plugin/plugininstalling)
    
        **Step 2** Add existing field to an existing form widget
            ![addfield.gif](addfield.gif)

    === "Example of writing code"
        Add field to **_.widget.json_**.

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/base/myexample3121gh.widget.json
        --8<--
        ```

## <a id="Fieldslayout">Options layout</a>
**options.layout** - no use in this type.


## Actions
`Actions` show available actions as separate buttons see more [Actions](/features/element/actions/actions).

As for GroupingHierarchy widget, there are several actions. 
#### Create 
`Create` button enables you to create a new value by clicking the `Add` button. This action can be performed in three different ways, feel free to choose any, depending on your logic of application:   

There are three methods to create a record:

1. [Inline](#createinline): You can add a line directly.

!!! info
    Pagination won't function until the page is refreshed after adding records.

2. [Inline-form](#withwidget): You can add data using a form widget without leaving your current view.

3. [With view](#withview): You can create a record by navigating to a view.

##### <a id="createinline">Inline</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3148/view/myexample3148gh){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/create/basic){:target="_blank"}

With `Line Addition`, a new empty row is immediately added to the top of the GroupingHierarchy widget when the "Add" button is clicked. This is a quick way to add rows without needing to input data beforehand.
###### How does it look?
![groupinghierarchy_create_basic.gif](groupinghierarchy_create_basic.gif)

###### How to add?
??? Example
    
    **Step1** Add button `create` to corresponding **VersionAwareResponseService**. 
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/basic/MyExample3148Service.java:getActions
    --8<--
    ```
     **Step2** Add button `create` to corresponding **.widget.json**. 
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/basic/myexample3148gh.widget.json
    --8<--
    ```
     **Step3** Add **fields.setEnabled** to corresponding **FieldMetaBuilder**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/basic/MyExample3148Meta.java:buildRowDependentMeta
    --8<--
    ```
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3148/view/myexample3148gh){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/create/basic){:target="_blank"}

##### <a id="withwidget">Inline-form</a> 
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3148/view/myexample3159gh){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/create/withwidget){:target="_blank"}

`Create with widget` opens an additional widget when the "Add" button is clicked. The form will appear on the same screen, allowing you to view both the GroupingHierarchy of entities and the form for adding a new row. 
After filling the information in and clicking "Save", the new row is added to the GroupingHierarchy. 
###### How does it look?
![groupinghierarchy_create_with_widget.gif](groupinghierarchy_create_with_widget.gif)

###### How to add?
??? Example

    **Step1** Add button `create` to corresponding **VersionAwareResponseService**. 
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/withwidget/MyExample3159Service.java:getActions
    --8<--
    ```
    **Step2** Add **fields.setEnabled** to corresponding **FieldMetaBuilder**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/withwidget/MyExample3159Meta.java:buildRowDependentMeta
    --8<--
    ```

     **Step3** Create widget.json with type `Form` that appears when you click a button
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/withwidget/myentity3159createform.widget.json
    --8<--
    ```
 
     **Step4** Add widget.json with type `Form` to corresponding **.view.json**. 
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/withwidget/myexample3159gh.view.json
    --8<--
    ```

     **Step5** Add button `create` and widget with type `Form` to corresponding **.widget.json**.
       
    `options`.`create`: Name widget that appears when you click a button
        
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/withwidget/myexample3159gh.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3148/view/myexample3159gh){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/create/withwidget){:target="_blank"}

##### <a id="withview">With view</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3148/view/myexample3149gh){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/create/newview){:target="_blank"}

With `Create with view`, clicking the "Add" button opens a separate view that displays only the data entry form. After completing the form and saving, the system returns to the GroupingHierarchy of entities with the new row added. 
###### How does it look? 
![groupinghierarchy_create_with_view.gif](groupinghierarchy_create_with_view.gif)

###### How to add?
??? Example

    **Step1** Add button `create` to corresponding **VersionAwareResponseService**. 
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/newview/MyExample3149Service.java:getActions
    --8<--
    ```
     **Step2** Add **PostAction.drillDown** to method **doCreateEntity** to corresponding **VersionAwareResponseService**. 
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/newview/MyExample3149Service.java:doCreateEntity
    --8<--
    ```
    **Step3** Add button `create` to corresponding **.widget.json**.
  
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/create/newview/myexample3149gh.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3148/view/myexample3149gh){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/create/newview){:target="_blank"}


#### Edit 
`Edit` enables you to change the field value. Just like with `Create` button, there are three ways of implementing this Action. 

There are three methods to create a record:

1. [Inline edit](#editline): You can edit a line directly.

2. [Inline-form](#editwithwidget): You can edit data using a form widget without leaving your current view.

3. [With view](#editwithview): You can edit a record by navigating to a view.

##### <a id="editline">Inline edit </a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3166/view/myexample3166gh){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/edit/basic){:target="_blank"}


`Edit Inline` implies inline-edit. Click twice on the value you want to change.
###### How does it look?
![groupinghierarchy_edit_basic.gif](groupinghierarchy_edit_basic.gif)

###### How to add?
??? Example

    **Step1** Add **fields.setEnabled** to corresponding **FieldMetaBuilder**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/edit/basic/MyExample3166Meta.java:buildRowDependentMeta
    --8<--
    ```
 
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3166/view/myexample3166gh){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/edit/basic){:target="_blank"}

##### <a id="editwithwidget">Inline-form</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3166/view/myexample3168gh){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/edit/withwidget){:target="_blank"}

`Edit with widget` opens an additional widget when clicking the edit icon in the row. 

###### How does it look?
![groupinghierarchy_edit_with_widget.gif](groupinghierarchy_edit_with_widget.gif)

###### How to add?
??? Example

    **Step1** Add action `save` to corresponding **VersionAwareResponseService**: the form saves the record with it.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/edit/withwidget/MyExample3168Service.java:getActions
    --8<--
    ```

    **Step2** Add **fields.setEnabled** to corresponding **FieldMetaBuilder**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/edit/withwidget/MyExample3168Meta.java:buildRowDependentMeta
    --8<--
    ```
 
    **Step3**  Create widget.json with type `Form` that appears when you click a button
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/edit/withwidget/myentity3168editform.widget.json
    --8<--
    ```
 
     **Step4** Add widget.json with type `Form` to corresponding **.view.json**. 
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/edit/withwidget/myexample3168gh.view.json
    --8<--
    ```

     **Step5** Add widget with type `Form` to **options**.**edit**.**widget** of corresponding **.widget.json**: the edit icon appears in each row.
       
    `options`.`edit`: Name widget that appears when you click a button
        
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/edit/withwidget/myexample3168gh.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3166/view/myexample3168gh){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/edit/withwidget){:target="_blank"}

##### <a id="editwithview">With view</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3166/view/myexample3167gh){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/edit/newview){:target="_blank"}

With `Edit with view`, you can edit the entity from a separate view that displays only the data entry form. Click on the "Edit" option in the three-dot menu.  

###### How does it look? 
![groupinghierarchy_edit_with_view.gif](groupinghierarchy_edit_with_view.gif)

###### How to add?
??? Example

    **Step1** Add action *edit* to corresponding **VersionAwareResponseService**. 
    
    Add **PostAction.drillDown** to method *edit*

    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/edit/newview/MyExample3167Service.java:getActions
    --8<--
    ```
    **Step2** Add button or group button to corresponding **.widget.json**.
   
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/actions/edit/newview/myexample3167gh.widget.json
    --8<--
    ```
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3166/view/myexample3167gh){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/actions/edit/newview){:target="_blank"}



### Additional properties
#### Customization of displayed columns
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3175){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/customizationcolumns){:target="_blank"}

To customize the columns displayed on a list widget, you can perform two main actions:

* Hide columns
* Swap columns

!!! info
    Currently, table customization data is stored within internal tables, even when microservices are used.

###### Basic
When customizing columns, records are inserted into the ADDITIONAL_FIELDS table.
Table *ADDITIONAL_FIELDS* for store user-specific settings:

* `user_id`:  The user ID for which the columns are being customized.
* `view`: The name of the view where the columns are customized.
* `widget`: The name of the widget where the columns are customized.
* `order_fields`: When configuring swap columns, the field sequence will be updated, and a new comma-separated sequence of fields will be saved.
* `added_to_additional_fields`: User-hidden fields.
* `removed_from_additional_fields`: Contains a list of fields that were initially hidden for the user but were later made visible.
  When the user opens a widget and chooses to display fields that were previously hidden, those fields are recorded in this column.

!!! info
    The columns used for grouping cannot be hidden or rearranged. They are always displayed at the start of the widget, following the order defined in the main Fields section. This restriction also applies when switching to "Table" mode, ensuring the grouping columns remain prominently displayed.

###### How does it look?
=== "Hide columns"
    ![customcolumns.gif](customcolumns.gif)
=== "Swap columns"
    ![customcolumnsswap.gif](customcolumnsswap.gif)
=== "Pre-hidden"
    ![customcolumnshide.gif](customcolumnshide.gif)

###### How to add?
??? Example
    === "Hide and Swap columns"

        Add in **options** parameter **additional** to corresponding **.widget.json**.
            
        ```
        "additional": {
          "enabled": true
        }
        ```
        
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/customizationcolumns/myexample3175gh.widget.json
        --8<--
        ```
        
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3175){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/customizationcolumns){:target="_blank"}
        

    === "Pre-hidden columns"
        
        Can also set columns to be pre-hidden, meaning they will be hidden when the widget opens.
        
        Add in **options** parameter **additional** to corresponding **.widget.json**.
        
        Add in **options** parameter **fields** with list of hidden fields  to corresponding **.widget.json**.
            
        ```
           "additional": {
              "fields": ["customFieldPercent", "customFieldRadio"],
              "enabled": true
            }
        ```
        
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/customizationcolumns/myexample3175ghhiddenfields.widget.json
        --8<--
        ```
        
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3175/view/myexample3175ghhidden){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/customizationcolumns){:target="_blank"}

###### Handling Old Records
`Delete fields with widget`

When fields stored in the additional settings table are deleted from the widget, the functionality will continue to work correctly by ignoring these old fields.

#### Filtration
##### Basic
see more  [Fields](/widget/type/property/filtration/filtration/)

###### How does it look?
![filtration_gh.gif](../property/filtration/filtration_gh.gif)

###### How to add?
??? Example
    `Step 1` Add **@SearchParameter** to corresponding **DataResponseDTO**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/property/filtration/filtergroup/MyExample3616DTO.java
    --8<--
    ```

    `Step 2` Add **fields.enableFilter** to corresponding **FieldMetaBuilder**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/property/filtration/filtergroup/MyExample3616Meta.java:buildIndependentMeta
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3121/view/myexample3121gh){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/base){:target="_blank"}

##### FullTextSearch
`FullTextSearch` - when the user types in the full text search input area, then widget filters the rows that match the search query.
see [FullTextSearch](/widget/type/property/filtration/filtration/#by-fulltextsearch)

#### Pagination
Pagination in the "Grouping Hierarchy" mode is not functioning. It only works when switched to "Table" mode.

see [Pagination](/widget/type/property/pagination/pagination)

#### Sorting
All queries always start with sorting by grouping columns, followed by user-specified sorting
##### How does it look?
 ![sorting.gif](sorting.gif)
 
##### Order of the groups with defaultGroupingHierarchy
The groups of one level are shown in the order of the backend, they are not sorted by the text of the value:

* the groups listed in [defaultGroupingHierarchy()](/environment/meta/buildindependentmeta/defaultgh/defaultgh) go in the order of the `.add(...)` calls, also when it is not alphabetical;
* a group that is not listed but has records goes after the last listed group of the same parent that precedes it in the response of the backend; when there is none, it goes first;
* the descending sorting of a grouping column reverses this order;
* sorting by the other columns works by the text of the value and orders the records inside the groups.

!!! warning
    The order of the listed groups works with cxbox core **5.0.5 and later**. With the older core the order of the `.add(...)` calls is not kept (the values are stored in a `HashSet`), so the listed groups can be shown in a random order.

For example, `Level 1 Middle` is listed before `Level 1 High`, and `Level 1 Low` is not listed and has a record:

![default_groups_order.png](default_groups_order.png)

[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/additional/groupinghierarchyemptygroupsorder){:target="_blank"}

#### Collapse all button
Added a button with the ability to collapse all
##### How does it look?
![collapse_all.gif](collapse_all.gif)
##### How to add?
By default

#### Counter
`Counter` tracks the number of nested elements at each level of a tree.

It operates in three modes:

* none (default): The counter is not displayed.
* collapsed: The counter appears only for grouping fields in their collapsed state. It disappears when the grouping field is expanded.
* always: The counter is shown regardless of the grouping field's state, both when collapsed and expanded.


##### How does it look?
=== "always"
    ![counter_always.gif](counter_always.gif)
=== "collapsed"
    ![counter_collapsed.gif](counter_collapsed.gif)
=== "none"
    ![counter_none.gif](counter_none.gif)

##### How to add?
??? Example
    === "always"
        Add in **groupingHierarchy**  **counterMode** to corresponding **.widget.json**.
            
        ```
        "groupingHierarchy": {
          "counterMode": "always",
          "fields": [

          ]
        }
        ```
        
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/counter/myexample3201ghalways.widget.json
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3201/view/myexample3201ghalways){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/counter){:target="_blank"}
    === "collapsed"
        Add in **groupingHierarchy**  **counterMode** to corresponding **.widget.json**.
            
        ```
        "groupingHierarchy": {
          "counterMode": "collapsed",
          "fields": [

          ]
        }
        ```
        
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/counter/myexample3201ghcollapsed.widget.json
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3201/view/myexample3201ghcollapsed){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/counter){:target="_blank"}

    === "none"
        On default or add in **groupingHierarchy**  **counterMode** to corresponding **.widget.json**.
            
        ```
        "groupingHierarchy": {
          "counterMode": "none",
          "fields": [

          ]
        }
        ```
        
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/counter/myexample3201gh.widget.json
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3201/view/myexample3201gh){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/counter){:target="_blank"}

#### Quick Transition to "Unallocated Rows"
After mass loading, grouping columns are populated by editing individual rows. 
Once a row is updated, the user is automatically "transferred" to the same row within the hierarchy.

To enable quick navigation back to unallocated records, a "floating" icon is displayed above the table on the right. 
Clicking this icon takes the user directly to the unallocated rows. If no unallocated rows are present, the icon remains hidden.

##### How does it look?
![bulk_upload.gif](bulk_upload.gif) 
##### How to add?
By default


#### Default GroupingHierarchy
This function can be used to display the grouping structure in advance, even when no data is available.
The number of nesting levels is unlimited.
The default hierarchy can also be loaded dynamically (from DB, a microservice), see [defaultGroupingHierarchy() with Hierarchy.toHierarchy()](/environment/meta/buildindependentmeta/dynamicdefaultgh/dynamicdefaultgh) and [Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3296){:target="_blank"}.

`Level 1`
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3164){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/onelevel){:target="_blank"}

`Level 2`
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3157){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/twolevel){:target="_blank"}

`Level 3`
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3165){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/threelevel){:target="_blank"}

`Level 4`
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3155){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/fourlevel){:target="_blank"}

`Level 5`
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3158){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/fivelevel){:target="_blank"}

###### How does it look?
=== "Level 1"
    ![level_1.gif](level_1.gif)
=== "Level 2"
    ![level_2.gif](level_2.gif)
=== "Level 3"
    ![level_3.gif](level_3.gif)
=== "Level 4"
    ![level_4.gif](level_4.gif)
=== "Level 5"
    ![level_5.gif](level_5.gif)

###### How to add?
??? Example
    === "Level 1,2,3,4"
    
        `Step 1` Add  **groupingHierarchy** to corresponding **.widget.json**.
            
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/defaultgroupinghierarchy/fourlevel/myexample3155gh.widget.json
        --8<--
        ```
        `Step 2` Add  **defaultGroupingHierarchy** to corresponding `buildIndependentMeta` **FieldMetaBuilder**.
         
         [defaultGroupingHierarchy()](/environment/meta/buildindependentmeta/defaultgh/defaultgh)
 
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/defaultgroupinghierarchy/fourlevel/MyExample3155Meta.java:buildIndependentMeta
        --8<--
        ```
        `Level 1`
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3164){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/onelevel){:target="_blank"}
        
        `Level 2`
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3157){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/twolevel){:target="_blank"}
        
        `Level 3`
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3165){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/threelevel){:target="_blank"}
        
        `Level 4`
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3155){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/fourlevel){:target="_blank"}

    === "Level >=5"

        `Step 1` Add  **groupingHierarchy** to corresponding **.widget.json**.
            
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/defaultgroupinghierarchy/fivelevel/myexample3158gh.widget.json
        --8<--
        ```
        `Step 2` Add  **defaultGroupingHierarchy** to corresponding `buildIndependentMeta` **FieldMetaBuilder**.
         
         [defaultGroupingHierarchy()](/environment/meta/buildindependentmeta/defaultgh/defaultgh)
    
        
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/defaultgroupinghierarchy/fivelevel/MyExample3158Meta.java:buildIndependentMeta
        --8<--
        ```

        `Level 5`
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3158){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/fivelevel){:target="_blank"}


#### <a id="default_expanded ">Default GroupingHierarchy. Default Expanded </a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3203){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/defaultexpanded){:target="_blank"}

only Default GroupingHierarchy

The defaultExpanded parameter determines whether a group in the hierarchy is expanded or collapsed by default.

* true:
  The group is expanded by default, regardless of the number of elements nested in it. All levels are fully visible immediately.
* false:
  Collapsed when the group contains more than one element.
* null or missing:
  Default (same as false)

##### How does it look?
![default_expanded.png](default_expanded.png)

##### How to add?
??? Example

    Add in **groupingHierarchy**  **addWithCfg** to corresponding **FieldMetaBuilder**.

    Add **defaultExpanded** to corresponding **addWithCfg**.

    ```
    .addWithCfg(
                CustomFieldDictionaryEnum.LEVEL_1_HIGH,
                cfg -> cfg.defaultExpanded(true),
    ```
        
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/defaultgroupinghierarchy/defaultexpanded/myexample3203gh.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3203){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/defaultgroupinghierarchy/defaultexpanded){:target="_blank"}

#### Group Display Mode
The `groupMode` setting (`"aggregate"` / `"compact"`) is **not explicitly defined** in the metadata.  
If either the `aggFields` or `aggLevels` parameter is specified, the value of `groupMode` is automatically set to `"aggregate"`.

By default, the value of `groupMode` is `"compact"`.

##### How does it look?
=== "`groupMode: compact` (default mode)"
    ![compact.png](compact.png)
=== "`groupMode: aggregate`"
    ![aggregate.png](aggregate.png)

##### **compact**
  
**By default**, the `compact` mode is used. If the `groupMode` parameter is not specified, this mode is applied automatically.

In this mode, the contents of a group (e.g., rows within a “folder”) are displayed **on the same row** as the group header.

This layout provides a clean and compact visual structure.

`Inline Editing`
    
Inline editing of rows is supported.

When enabled, clicking on a row will activate **edit mode for the entire row**, including group header rows.

##### **aggregate**

This mode is used when aggregated values (e.g., sum, max, min) need to be displayed at the group level.

**Compact display is not possible** in this mode because the group header row is used to show aggregate values.

- The aggregate row is shown directly at the grouping field level, regardless of whether the group is expanded or collapsed.
- If a group does not contain any data rows, no aggregate values are displayed.
- The contents of the group start from the next row
- A grand total row for the entire table is displayed at the very bottom.

`Inline Editing`

Inline editing is not available  for group headers in `aggregate` mode.

This is because those rows are dedicated to displaying aggregate information.

#### Data Aggregation 
You can enable aggregation mode to calculate summary values for groups and for the entire table.
 
Supports **4 standard functions**:

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghsum){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124sumgh.widget.json){:target="_blank"}

`sum` — calculates the **total sum** of the values in the column.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghmin){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124mingh.widget.json){:target="_blank"}

`min` — finds the **minimum value** in the column.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghmax){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124maxgh.widget.json){:target="_blank"}

`max` — finds the **maximum value** in the column.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghavg){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124avggh.widget.json){:target="_blank"}

`avg` — calculates the **average value** of the column.


!!! info "UI behavior"
    The table has some **special display behavior**.
    See [Group Mode = aggregate](#groupmode) for details.

**Appearance customization**  
You can adjust the **color and transparency** of aggregate rows in the settings.

    ..\src\components\widgets\Table\groupingHierarchy\constants\index.ts

!!! info 
    All fields used for aggregation must be present in the interface.
    They can be either visible or hidden.

!!! Attention    
    Field cannot be both a grouping field and an aggregated field

!!! Attention
    Standard functions work only with numeric values: `number`, `money`, `percent`.
    For `date`, `dateTime` and other non-numeric fields the aggregated value is empty.
    See [Supported field types](#supported-field-types).

###### How does it look?
=== "sum"
    ![aggSum.png](aggSum.png) 
=== "min"
    ![aggMin.png](aggMin.png)
=== "max"
    ![aggMax.png](aggMax.png)
=== "avg"
    ![aggAvg.png](aggAvg.png)


###### How to add?
??? Example

    aggFields (array of objects)
            
    Description: Defines which columns will be aggregated and how their values will be calculated.
    
    Each aggFields object contains:
    
    * fieldKey — the column whose values will be aggregated.
                
    * func — the aggregation function. Supported values:
        
        sum — calculates the total sum,
        
        min — the minimum value,
        
        max — the maximum value,
        
        avg — the average value.

    * description (optional) — a text description of the aggregation, displayed in the UI.

    ```json
    "options": {
        "groupingHierarchy": {
          "fields": [
            "customFieldDictionary"
          ],
          "aggFields": [ // array of aggFields objects
            {
              "fieldKey": "customField", //  the column whose values will be aggregated and displayed above it.
              "func": "sum", // aggregation function: sum/min/max/avg
              "description": "My sum" // OPTIONAL. Description for UI
            }
          ]
        }
    }
    ```
    === "sum"
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/aggfields/myexample3124sumgh.widget.json
        --8<--
        ```  

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghsum){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124sumgh.widget.json){:target="_blank"}
        
    === "min"
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/aggfields/myexample3124mingh.widget.json
        --8<--
        ```  

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghmin){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124mingh.widget.json){:target="_blank"}

    === "max"
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/aggfields/myexample3124maxgh.widget.json
        --8<--
        ```  
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghmax){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124maxgh.widget.json){:target="_blank"}

    === "avg"
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/aggfields/myexample3124avggh.widget.json
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghavg){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124avggh.widget.json){:target="_blank"}

             
##### Options
###### Aggregated values in different columns
Options for displaying aggregated values:

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghsum){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124sumgh.widget.json){:target="_blank"}

* **Above the same column** — show the aggregated value directly above the column that is being aggregated.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghsum){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124sumghforoptionalparameter.widget.json){:target="_blank"}

* **Above another column** — show the aggregated value above a different column of your choice.

💡 You can also display **aggregations for multiple fields** either above the same column or above another column.

How does it look?

=== "Above the same column"
    ![sameColumn.png](sameColumn.png)
=== "Above another column"
    ![otherColumn.png](otherColumn.png)

 
You can also define **custom aggregation functions** (see [Custom](#custom-functions)).

How to add?

??? Example 
    === "Above the same column"

        aggFields (array of objects)
                
        Description: Defines which columns will be aggregated and how their values will be calculated.
        
        Each aggFields object contains:
        
        * fieldKey — the column whose values will be aggregated.
                    
        * func — the aggregation function. Supported values:
            
            sum — calculates the total sum,
            
            min — the minimum value,
            
            max — the maximum value,
            
            avg — the average value.

        ```json
        "options": {
            "groupingHierarchy": {
              "fields": [
                "customFieldDictionary"
              ],
              "aggFields": [ // array of aggFields objects
                {
                  "fieldKey": "customField", //  the column whose values will be aggregated and displayed above it.
                  "func": "sum" // aggregation function: sum/min/max/avg
                }
              ]
            }
        }
        ```

        Added `aggFields` to corresponding widget.json.

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/aggfields/myexample3124sumgh.widget.json
        --8<--
        ```  

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghsum){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124sumgh.widget.json){:target="_blank"}

    === "Above another column and aggregations for multiple fields"

        aggFields (array of objects)
                
        Description: Defines which columns will be aggregated and how their values will be calculated.
        
        Each aggFields object contains:
        
        * fieldKey — the column whose values will be aggregated.
                    
        * func — the aggregation function. Supported values:
            
            sum — calculates the total sum,
            
            min — the minimum value,
            
            max — the maximum value,
            
            avg — the average value.
        
        * argFieldKeys (optional) — list of column names whose values will be aggregated.You can also aggregate multiple fields at once by listing them here.
        
        * description (optional) — a text description of the aggregation, displayed in the UI.

        ```json
        "options": {
            "groupingHierarchy": {
              "fields": [
                "customFieldDictionary"
              ],
              "aggFields": [ // array of aggFields objects
                {
                  "fieldKey": "customField", // the column above which the aggregated value will be displayed.
                  "func": "sum", // aggregation function: sum/min/max/avg
                  "argFieldKeys": ["customFieldNumber"], // OPTIONAL. If you need to display an aggregated value not above the column being aggregated,or if you need to aggregate multiple fields at once, list the column names separated by commas.
                  "description": "Sum field customFieldNumber" // OPTIONAL. Description for UI
                }
              ]
            }
        }
        ```

        Added `aggFields` to corresponding widget.json.

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/aggfields/myexample3124sumghforoptionalparameter.widget.json
        --8<--
        ```  
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3124ghsum){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/aggfields/myexample3124sumghforoptionalparameter.widget.json){:target="_blank"}

###### Aggregated Total
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3125agglevelwithouttotal){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/agglevels/myexample3125agglevelswithoutcountgh.widget.json){:target="_blank"}

You can enable or hide the grand total row (aggregation).

By default, if aggregation is enabled, the **Total** row is displayed automatically.

!!! note "Grand Total Row Rule"
    If the table contains no data rows, the grand total row is not displayed.
    As soon as at least one data row appears, the grand total row becomes visible.

How does it look?
=== "Without total"
    ![aggWithoutTotal.png](aggWithoutTotal.png)
=== "With total"
    ![aggWithTotal.png](aggWithTotal.png)

How to add?

??? Example

    To remove the Total row, use the aggLevels parameter.

    It defines which fields are aggregated at each grouping level using the aggFields tag.
    
    * The level number is specified with the level parameter.
    * Levels are numbered starting from 1 and match the order of fields in groupingHierarchy.fields.
    * If you set level = 0, aggregated values will be shown in a separate Total row.
    * If level 0 is not defined, the Total row will not appear.

        ```
         "options": {
            "groupingHierarchy": {
              "fields": [
                "location",
                "object"
              ],
              "aggLevels": [
                {
                  "level": 1,
                  "aggFields": [
                    {
                      "fieldKey": "insuranceValue",
                      "func": "sum",
                      "argFieldKeys": [
                        "annualPremium"
                      ],
                      "description": "sum fields `Annual Premium`"
                    }
                  ]
                },
                {
                  "level": 2,
                  "aggFields": [
                    {
                      "fieldKey": "insuranceAmount",
                      "func": "sum",
                      "argFieldKeys": [
                        "insuranceAmount"
                      ]
                    }
                  ]
                }
              ]
            }
        ```

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/agglevels/myexample3125agglevelswithoutcountgh.widget.json
        --8<--
        ```  

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3125agglevelwithouttotal){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/agglevels/myexample3125agglevelswithoutcountgh.widget.json){:target="_blank"}

###### Aggregated values in different levels
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3125agglevel){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/agglevels/myexample3125agglevelsgh.widget.json){:target="_blank"}

Apply different aggregation standard functions at grouping levels and total level.

How does it look?

![aggDiffLevel.png](aggDiffLevel.png)

How to add?

??? Example  

    The aggLevels parameter defines which fields are aggregated at each grouping level using the aggFields tag.
    
    level — specifies the level number.
    
    Levels are numbered starting from 1 and correspond to the order of fields in groupingHierarchy.fields.
    
    You can specify the level where aggregation is required, and the aggregated data will be displayed at that level.
    
    * aggFields (array of objects)

    Description: Defines which columns will be aggregated and how their values will be calculated.
    
    Each aggFields object contains:
    
    * fieldKey — the column whose values will be aggregated.
                
    * func — the aggregation function. Supported values:
        
        sum — calculates the total sum,
        
        min — the minimum value,
        
        max — the maximum value,
        
        avg — the average value.
    
    * argFieldKeys (optional) — list of column names whose values will be aggregated.You can also aggregate multiple fields at once by listing them here.
    
    * description (optional) — a text description of the aggregation, displayed in the UI. 

        ```
         "options": {
            "groupingHierarchy": {
              "fields": [
                "location",
                "object"
              ],
              "aggLevels": [
                {
                  "level": 0,
                  "aggFields": [
                    {
                      "fieldKey": "insuranceValue",
                      "func": "sum",
                      "argFieldKeys": [
                        "insuranceValue"
                      ],
                      "description": "sum fields `Insured amount`"
                    }
                  ]
                },
                {
                  "level": 1,
                  "aggFields": [
                    {
                      "fieldKey": "insuranceValue", // the column above which the aggregated value will be displayed.
                      "func": "sum",  // aggregation function: sum/min/max/avg
                      "argFieldKeys": [ // OPTIONAL. If you need to display an aggregated value not above the column being aggregated,or if you need to aggregate multiple fields at once, list the column names separated by commas.
                        "annualPremium"
                      ],
                      "description": "sum fields `Annual Premium`" // OPTIONAL. Description for UI
                    }
                  ]
                },
                {
                  "level": 2,
                  "aggFields": [
                    {
                      "fieldKey": "insuranceAmount",
                      "func": "sum",
                      "argFieldKeys": [
                        "insuranceAmount"
                      ]
                    }
                  ]
                }
              ]
            }
        ```

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/agglevels/myexample3125agglevelsgh.widget.json
        --8<--
        ``` 

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3125agglevel){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/agglevels/myexample3125agglevelsgh.widget.json){:target="_blank"}

###### Custom functions
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3126customfunctgh){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/customfunction/myexample3126gh.widget.json){:target="_blank"}

**Custom functions** — define your own aggregation rules when standard ones are not enough.

How does it look?

![aggCustom.png](aggCustom.png)

How to add?

??? Example

    The aggLevels parameter defines which fields are aggregated at each grouping level using the aggFields tag.
    
    level — specifies the level number.
    
    Levels are numbered starting from 1 and correspond to the order of fields in groupingHierarchy.fields.
    
    You can specify the level where aggregation is required, and the aggregated data will be displayed at that level.
    
    * aggFields (array of objects)

    Description: Defines which columns will be aggregated and how their values will be calculated.
    
    Each aggFields object contains:
    
    * fieldKey — the column whose values will be aggregated.
                
    * func — min

    * argFieldKeys (optional) — list of column names whose values will be aggregated.You can also aggregate multiple fields at once by listing them here.
    
    * description (optional) — a text description of the aggregation, displayed in the UI. 

        ```
         "options": {
            "groupingHierarchy": {
              "fields": [
                "object"
              ],
              "aggLevels": [
                {
                  "level": 0,
                  "aggFields": [
                    {
                      "fieldKey": "insuranceAmount",
                      "func": "sum"
                    }
                  ]
                },
                {
                  "level": 1,
                  "aggFields": [
                    {
                      "fieldKey": "insuranceAmount", // the column above which the aggregated value will be displayed
                      "func": "min", // aggregation function: sum/min/max/avg
                      "argFieldKeys": [ // the value is calculated from another column, here a hidden one
                        "percentInsuranceAmount"
                      ],
                      "description": "%" // OPTIONAL. Description for UI
                    }
                  ]
                }
              ]
            }
        ```

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/customfunction/myexample3126gh.widget.json
        --8<--
        ``` 
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3124/view/myexample3126customfunctgh){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/customfunction/myexample3126gh.widget.json){:target="_blank"}

###### Supported field types
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3297/view/myexample3297fieldtypes){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/fieldtypes/myexample3297fieldtypesgh.widget.json){:target="_blank"}

Standard functions (`sum`, `min`, `max`, `avg`) are calculated on the UI from the values of the data rows of the group.
A value is used only if it is a number. Empty values (`null`, `""`) are skipped.
If at least one value of the group is not a number, the aggregated value of the group is empty
(the browser console shows `Error: Some field value for aggregate <fieldKey> contains NaN`).

| Field type                                        | Standard functions                                     | Note                                                                                                    |
|---------------------------------------------------|--------------------------------------------------------|---------------------------------------------------------------------------------------------------------|
| `number`                                          | work                                                   | The result is formatted as the field                                                                    |
| `money`                                           | work                                                   | The result is formatted as the field                                                                    |
| `percent`                                         | work                                                   | The result is shown with `%`. `sum` of percents is a plain sum (`10 % + 30 % = 40 %`)                    |
| `input`, `text`, `hidden`                         | work only if all values are numeric strings (`"200"`)  | Not recommended: use `number`                                                                           |
| `date`, `dateTime`, `dateTimeWithSeconds`, `time` | **do not work**                                        | The value is an ISO string, not a number. The aggregated value is empty                                 |
| `dictionary`, `radio`, `checkbox`, `multivalue`, `pickList` and other | **do not work**                    | Calculate the value on the backend into a hidden numeric field and aggregate it (see [Custom functions](#custom-functions)) |

!!! info
    `fieldKey` and all `argFieldKeys` of one aggregation must have the same field type.
    Otherwise the browser console shows `Error: Aggregate field type for key ... do not match field type ...`.

How does it look?

![aggFieldTypes.png](aggFieldTypes.png)

How to add?

??? Example

    Add `aggFields` with the numeric fields to corresponding **.widget.json**.

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/fieldtypes/myexample3297fieldtypesgh.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3297/view/myexample3297fieldtypes){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/fieldtypes){:target="_blank"}

###### Color and drillDown of aggregated fields
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3297/view/myexample3297colordrilldown){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/fieldtypes/myexample3297colordrilldowngh.widget.json){:target="_blank"}

The aggregated value is shown by the same field component as the data rows, so the field properties are applied to the group and **Total** rows too:

| Property of the aggregated field      | Data row | Group row                                                                                      | Total row                  |
|---------------------------------------|----------|------------------------------------------------------------------------------------------------|----------------------------|
| `bgColor` (constant color)            | works    | works                                                                                          | works                      |
| `bgColorKey` (color from a DTO field) | works    | the color is taken from one of the data rows of the group, it is not calculated for the group  | no color                   |
| `drillDown`                           | works    | **does not work**: the value is shown as a link, a click shows an error                        | **does not work**: the same |

!!! warning
    Do not use `drillDown` on aggregated fields. A click on the aggregated value of a group or of the **Total** row
    requests the row meta with the group id instead of a record id (for example `GET /row-meta/<bc>/Movable%20property`),
    the backend returns an error and the UI shows "System error has been occurred".

    If a link to the record is needed, add `drillDown` to another (not aggregated) field.

!!! tip
    If the aggregated value of a group needs its own color, use the constant `bgColor`
    or change the background of the aggregate rows (see **Appearance customization** in [Data Aggregation](#data-aggregation)).

How does it look?

![aggColorDrillDown.png](aggColorDrillDown.png)

How to add?

??? Example

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/fieldtypes/myexample3297colordrilldowngh.widget.json
    --8<--
    ```

    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/groupinghierarhy/aggregate/fieldtypes/MyExample3297Meta.java:buildRowDependentMeta
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3297/view/myexample3297colordrilldown){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/aggregate/fieldtypes){:target="_blank"}

#### Multi-upload files
We have implemented multi-file upload. You can use a dedicated drag-and-drop zone or a standard button to select your files.

see more [Multi-upload files](/widget/type/property/multiupload/multiupload)
 
