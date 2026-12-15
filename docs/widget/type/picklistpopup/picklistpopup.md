# PickListPopup

`PickListPopup` is a component that allows the user to select a value from a Popup list of entities.
 
## Basics
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3067){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/base){:target="_blank"}

### How does it look?
![pickListPopupBasic.gif](pickListPopupBasic.gif)

??? Example
 
    **Step1** Add field with type **pickList** or type **inline-pickList**  see more [Fields](#fields)

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/base/onefield/myexample3079list.widget.json
    --8<--
    ```
 
    **Step2** Add widget and popup widget to corresponding **_.view.json_**.

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/base/onefield/myexample3079list.view.json
    --8<--
    ```
 
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3067){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/base){:target="_blank"}

 
## Title
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3068){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/title){:target="_blank"}

### Title Basic
There are 3 types of titles for a Picklist Popup:

* `constant title`: displays a fixed piece of text which cannot be changed. 
* `constant title empty`: shows no text.
* `calculated title`: displays a dynamic piece of text, meaning it can change based on business logic or data in the application.
 
#### How does it look?
=== "Constant title"
    ![pickListPopupWithTitle.png](pickListPopupWithTitle.png)
=== "Constant title empty"
    ![pickListPopupWithoutTitle.png](pickListPopupWithoutTitle.png)
=== "Calculated title"
    ![pickListPopupCalculatedTitle.png](pickListPopupCalculatedTitle.png)


#### How to add?
??? Example
    === "Constant title"
        **Step1** Add name for **title** to **_.widget.json_**.
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/title/withtitle/myentity3068pickpicklistpopup.widget.json
        --8<--
        ```
 
    === "Constant title empty"
        **Step1** Delete parameter **title** to **_.widget.json_**.
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/title/withouttitle/myentity3069pickpicklistpopup.widget.json
        --8<--
        ```
 
    === "Calculated title"
        <!--родитель??-->
        **Step1** Add ${customField} for **title** to **_.widget.json_**.
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/title/calculatedtitle/myentity3071pickpicklistpopup.widget.json
        --8<--
        ```
 
### Title Color
`Title Color` allows you to specify a color for a title. It can be constant or calculated.

**Constant color**

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3060/view/myexample3060formcolorconst){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/colortitle){:target="_blank"}

*Constant color* is a fixed color that doesn't change. It remains the same regardless of any factors in the application.

**Calculated color**

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3060/view/myexample3060form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/colortitle){:target="_blank"}

*Calculated color* can be used to change a title color dynamically. It changes depending on business logic or data in the application.

!!! info
    Title colorization is **applicable** to the following [fields](/widget/fields/fieldtypes/): date, dateTime, dateTimeWithSeconds, number, money, percent, time, input, text, dictionary, radio, checkbox, pickList, inlinePickList, multivalue, multivalueHover.

#### How does it look?
![pickListPopupColor.png](pickListPopupColor.png)

#### How to add?
??? Example
    === "Calculated color"

        **Step 1**   Add `custom field for color` to corresponding **DataResponseDTO**. The field can contain a HEX color or be null.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/colortitle/MyEntity3061PickDTO.java:colorDTO
        --8<--
        ```  
 
        **Step 2** Add **"bgColorKey"** :  `custom field for color` and  to .widget.json.

        Add in `title` field with `${customField}` 

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/colortitle/myentity3061picklistpopup.widget.json
        --8<--
        ```       
 
    === "Constant color"
 
        Add **"bgColor"** :  `HEX color`  to .widget.json.

        Add in `title` field with `${customField}` 

        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/colortitle/myentity3061picklistpopupcolorconst.widget.json
        --8<--
        ```
 
## <a id="bc">Business component</a>
This specifies the business component (BC) to which this form belongs.
A business component represents a specific part of a system that handles a particular business logic or data.

see more  [Business component](/environment/businesscomponent/businesscomponent/)

## <a id="Showcondition">Show condition</a>


## <a id="fields">Fields</a>
Fields Configuration. The fields array defines the individual fields present within the form.

```json
{
    "title": "Custom Field",
    "key": "customField",
    "type": "input"
}
```

* **"title"**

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
             {{ external_links.github_raw_doc }}/widgets/picklist/base/onefield/picklistpopup/picklist/myentity3079pickpickpicklistpopup.widget.json
             --8<--
          ```
 
## <a id="Fieldslayout">Options layout</a>
**options.layout** - no use in this type.

## Standard Actions
`Actions` show available actions as separate buttons see more [Actions](/features/element/actions/actions).

**Standard Actions**:

* [`Create`](#standart_create): Action to initialize the process of creating a new record
* [`Edit`](#standart_edit): Action to change a record of the popup (inline-form)
* [`Delete`](#standart_delete): Action to remove a record of the popup
* [`Save`](#standart_save): Action to store the data entered or modified
* [`Cancel-create`](#standart_cancel_create): Action to abort the creation of a new record, discarding any input without saving
 

####  <a id="standart_create">Create</a>  
`Create` button enables you to create a new value by clicking the `Add` button. This action can be performed in three different ways, feel free to choose any, depending on your logic of application:

There are three methods to create a record:

* [Inline](#createinline): You can add a line directly.

!!! info
    Pagination won't function until the page is refreshed after adding records.

* [Inline-form](#withwidget): You can add data using a form widget without leaving your current view.

* [With view](#withview): not applicable.

##### <a id="createinline">Inline</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/create){:target="_blank"}

With `Line Addition`, a new empty row is immediately added to the top of the assoc widget when the "Add" button is clicked. This is a quick way to add rows without needing to input data beforehand.
###### How does it look?
![create_inline.gif](create_inline.gif)

###### How to add?
??? Example

    **Step1** Add button `create` to corresponding **VersionAwareResponseService**. 
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/create/inlinepicklist/MyEntity3072InlinePickPickService.java:getActions
    --8<--
    ```

    **Step2** Add button `create` to corresponding **.widget.json**. 
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/create/inlinepicklist/myentity3072inlinepickpicklistpopup2.widget.json
    --8<--
    ```
 
    **Step3** Add **fields.setEnabled** to corresponding **FieldMetaBuilder**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/create/inlinepicklist/MyEntity3072InlinePickPickMeta.java:buildRowDependentMeta
    --8<--
    ```
 
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/create){:target="_blank"}
 
##### <a id="withwidget">Inline-form</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3072listinlineform){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/create){:target="_blank"}

`Create with widget` opens an additional widget when the "Add" button is clicked. The form will appear on the same screen, allowing you to view both the assoc of entities and the form for adding a new row.
After filling the information in and clicking "Save", the new row is added to the assoc.
###### How does it look?
![create_with_widget.gif](create_with_widget.gif)

###### How to add?
??? Example

    **Step1** Add button `create` to corresponding **VersionAwareResponseService**. 
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/create/inlinepicklist/MyEntity3072InlinePickPickService.java:getActions
    --8<--
    ```
    **Step2** Add **fields.setEnabled** to corresponding **FieldMetaBuilder**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/create/inlinepicklist/MyEntity3072InlinePickPickMeta.java:buildRowDependentMeta
    --8<--
    ```
    **Step3** Create widget.json with type `Form` that appears when you click a button
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/create/inlinepicklist/myentity3072inlinepicklistform.widget.json
    --8<--
    ```
 
     **Step4** Add widget.json with type `Form` to corresponding **.view.json**. 
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/create/picklist/myexample3072listinlineform.view.json
    --8<--
    ```
 
     **Step5** Add button `create` and widget with type `Form` to corresponding **.widget.json**.
       
    `options`.`create`: Name widget that appears when you click a button
        
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/create/inlinepicklist/myentity3072inlinepickpicklistpopup.widget.json
    --8<--
    ``` 
 
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3072listinlineform){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/create){:target="_blank"}

##### <a id="withview">With view</a>
_not applicable_

#### <a id="standart_edit">Edit</a>
`Edit` enables you to change the field value. Just like with `Create` button, there are three ways of implementing this Action.

There are three methods to edit a record:

* [Inline](#editline): You can edit a row directly by the pencil of the row.

* [Inline-form](#editwithwidger): You can edit data using a form widget without leaving your current view.

* With view: not applicable

##### <a id="editline">Inline</a>
Available since [v3.0.3](/new/version3003/)

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3092listinlineedit){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/edit){:target="_blank"}

A click on a row of the popup picks the value, so a row cannot be edited by a click, as in a [List](/widget/type/list/list/#editline).
The pencil at the end of a row turns the cells of the row into inputs. The changes are stored by the `Save` action of the popup.
The cross at the place of the pencil drops the changes of the row. The pencil of another row stores the changes of the edited one first, as in a List.

###### How does it look?
![edit_inline.gif](edit_inline.gif)

###### How to add?
??? Example

    **Step1** Add action *save* to corresponding **VersionAwareResponseService**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/edit/picklistpopup/picklist/MyEntity3092PickPickService.java:getActions
    --8<--
    ```

    **Step2** Add **fields.setEnabled** for the editable fields to `buildRowDependentMeta` of corresponding **FieldMetaBuilder**.

    ```java
    fields.setEnabled(MyEntity3092PickPickDTO_.customField);
    ```

    **Step3** Add `options`.`edit`.`style` = `inline` and button `save` to corresponding **.widget.json** of the popup.
    The pencil is shown only for this style, the default popup keeps the click on a row as the pick of the value.

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/edit/picklistpopup/picklist/inline/myentity3092picklistpopupinlineedit.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3092listinlineedit){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/edit){:target="_blank"}

!!! info
    `options.edit.style = "inline"` is not used together with `options.edit.widget` (the [inline-form](#editwithwidger)), and not with `readOnly`.

##### <a id="editwithwidger">Inline-form</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3092listinlineform){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/edit){:target="_blank"}

`Edit with widget` opens an additional widget when clicking on the Edit option from a three-dot menu.

###### How does it look?
![edit_with_widget.gif](edit_with_widget.gif)

###### How to add?
??? Example

    **Step1** Create widget.json with type `Form` that appears when you click a button
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/edit/picklistpopup/picklist/inlineform/myentity3092formforeditpicklistinlineform.widget.json
    --8<--
    ```

    **Step2** Add widget.json with type `Form` to corresponding **.view.json**.
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/edit/myexample3092listinlineform.view.json
    --8<--
    ```

    **Step3** Add button `edit` and widget with type `Form` to corresponding **.widget.json**.

    `options`.`edit`: Name widget that appears when you click a button

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/edit/picklistpopup/picklist/inlineform/myentity3092picklistinlineform.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3092listinlineform){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/edit){:target="_blank"}

##### With view
_not applicable_

#### **<a id="standart_delete">Delete</a>**
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3188form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/delete){:target="_blank"}

`Delete` remove an existing record.

!!! tips
    Please note that the row you are attempting to delete may be referenced by another part of the system or a parent entity. To ensure clarity, you should handle this exception and provide a explanation to the user.

###### How does it look?
![actiondelete.gif](actiondelete.gif)

###### How to add?
??? Example

    **Step1** Add action *delete* to corresponding **VersionAwareResponseService**.

    By default, the access button is available when a record exist.

    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/delete/forpicklistpopup/MyEntity3188PickPickService.java:getActions
    --8<--
    ```
    **Step2** Optional. Add *deleteEntity* to corresponding **VersionAwareResponseService**.

    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/delete/forpicklistpopup/MyEntity3188PickPickService.java:deleteEntity
    --8<--
    ```
    **Step3** Add button or group button to corresponding **.widget.json**.

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/delete/forpicklistpopup/myentity3188pickpickpicklistpopup.widget.json
    --8<--
    ```
    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3188form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/delete){:target="_blank"}

###  **<a id="standart_save">Save</a>**
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3197form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/save){:target="_blank"}

`Save` to store the data entered or modified. see [information on autosave](/features/element/autosave/autosave)
 
###### How does it look?
![create_inline.gif](create_inline.gif)

###### How to add?
??? Example

    **Step1** Add action *save* to corresponding **VersionAwareResponseService**. 

    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/save/forpicklistpopup/MyEntity3197PickPickService.java:getActions
    --8<--
    ```  
    **Step2** Add button or group button to corresponding **.widget.json**.
   
    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/actions/save/forpicklistpopup/myentity3197pickpickpicklistpopup.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3197form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/save){:target="_blank"}


### **<a id="standart_cancel_create">Cancel-create</a>**
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3198form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/cancelcreate/basic){:target="_blank"}

`Cancel-create` abort the creation of a new record, discarding any input without saving
 
###### How does it look?
=== "Basic"
    ![actioncancel.gif](actioncancel.gif)
=== "With drilldown"
    ![actioncanceloncancel.gif](actioncanceloncancel.gif)

###### How to add?
??? Example
    === "Basic"

        **Step1** Add standart action *cancelCreate* to corresponding **VersionAwareResponseService**. 
        The interface displays "cancelCreate" as the default option.

        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/actions/cancelcreate/basic/MyEntity3198PickPickService.java:getActions
        --8<--
        ```
         **Step2** Add action *cancel-create* to corresponding **PickListPopup**. 
 
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/actions/cancelcreate/basic/myentity3198pickpickpicklistpopup.widget.json
        --8<--
        ```
 
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3198form){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/cancelcreate/basic){:target="_blank"}

    === "With postAction"
        **Step1** Add action *cancel* to corresponding **VersionAwareResponseService** with postAction. 
    
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/actions/cancelcreate/postaction/MyEntity3198PickPostActionPickService.java:getActions
        --8<--
        ``` 
 
        **Step2** Add button or group button to corresponding **.widget.json**.
       
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/actions/cancelcreate/postaction/myentity3198pickpostactionpickpicklistpopup.widget.json
        --8<--
        ```
 
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3198formpostaction){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/cancelcreate/postaction){:target="_blank"}

    === "Method onCancel"
        !!! info
            Only for **Inner** Business Component see more [Business Component](/environment/businesscomponent/businesscomponent/)

        **Step1** Add standart action *cancelCreate* to corresponding **VersionAwareResponseService**. 
    
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/actions/cancelcreate/oncancel/MyEntity3198PickOnCancelPickService.java:getActions
        --8<--
        ```
        **Step2** Add method *onCancel* to corresponding **VersionAwareResponseService**. 
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/actions/cancelcreate/oncancel/MyEntity3198PickOnCancelPickService.java:onCancel
        --8<--
        ```
        **Step3** Add button or group button to corresponding **.widget.json**.
       
        ```json
        --8<--
        {{ external_links.github_raw_doc }}/widgets/picklist/actions/cancelcreate/oncancel/myentity3198pickoncancelpickpicklistpopup.widget.json
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3092/view/myexample3198formoncancel){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/actions/cancelcreate/oncancel){:target="_blank"}


### Additional properties
#### <a id="customizationcolumns">Customization of displayed columns</a>
Available since [v2.0.11](/new/version2011/)

The user hides and swaps the columns of the popup by the gear icon above its table, in the same way as on a
[List](/widget/type/list/list/#customization-of-displayed-columns) widget. The settings are personal for the user and are
stored in the *ADDITIONAL_FIELDS* table under the `view` of the popup and the `widget` of its **.widget.json**.

###### How to add?
??? Example
    Add in **options** parameter **additional** to corresponding **.widget.json** of the popup.

    ```
    "additional": {
      "enabled": true
    }
    ```

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/picklist/customizationcolumns/myentity3089pickpickpicklistpopup.widget.json
    --8<--
    ```

    Pre-hidden columns are set by **options**.**additional**.**fields**, as on a
    [List](/widget/type/list/list/#customization-of-displayed-columns).

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3089/view/myexample3089form){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/picklist/customizationcolumns){:target="_blank"}

#### Filtration
##### Basic
see more  [Fields](/widget/type/property/filtration/filtration/)

###### How does it look?
![filtration_picklist.gif](../property/filtration/filtration_picklist.gif)

###### How to add?
??? Example
    The steps are done for the business component of the popup.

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

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3616/view/myexample3614picklistpopup){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/filtration/fulltextsearch/forpicklist){:target="_blank"}

##### FullTextSearch
`FullTextSearch` - when the user types in the full text search input area, then widget filters the rows that match the search query.
see [FullTextSearch](/widget/type/property/filtration/filtration/#by-fulltextsearch)

###### How does it look?
![fulltextsearch_picklist.gif](../property/filtration/fulltextsearch_picklist.gif)

###### How to add?
??? Example
    `Step 1` Add extension file FullTextSearchExt.java
    ```java
    import java.util.Optional;
    import jakarta.persistence.criteria.CriteriaBuilder;
    import jakarta.persistence.criteria.Path;
    import jakarta.persistence.criteria.Predicate;
    import lombok.NonNull;
    import lombok.experimental.UtilityClass;
    import org.apache.commons.lang3.StringUtils;
    import org.cxbox.core.crudma.bc.BusinessComponent;

    @UtilityClass
    public class FullTextSearchExt {

        @NonNull
        public static Optional<String> getFullTextSearchFilterParam(BusinessComponent bc) {
            return Optional.ofNullable(bc.getParameters().getParameter("_fullTextSearch"));
        }

        public static Predicate likeIgnoreCase(String value, CriteriaBuilder cb, Path<String> path) {
            return cb.like(cb.lower(path), StringUtils.lowerCase("%" + value + "%"));
        }

    }
    ```

    `Step 2` Add **specifications** for fulltextsearch fields to corresponding **JpaRepository**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/property/filtration/fulltextsearch/forpicklist/MyEntity3614PickRepository.java
    --8<--
    ```

    `Step 3` Add **getSpecification** to corresponding **VersionAwareResponseService**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/property/filtration/fulltextsearch/forpicklist/MyEntity3614PickPickService.java:getSpecification
    --8<--
    ```

    `Step 4` Add **fullTextSearch** to corresponding **.widget.json**.

    `enabled` true/false

    `placeholder` - description for  fullTextSearch

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/property/filtration/fulltextsearch/forpicklist/myentity3614pickpickpicklistpopup.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3616/view/myexample3614picklistpopup){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/filtration/fulltextsearch/forpicklist){:target="_blank"}

##### Personal filter group
Available since [v2.0.11](/new/version2011/)

A filter the user has filled in the popup can be saved as a personal group and applied again from the select above the
table of the popup, in the same way as on a [List](/widget/type/list/list/#personal-filter-group) widget. The window
"Filter group setting" is opened by the gear icon above the table and is shown above the popup.
see [Personal filter group](/widget/type/property/filtration/filtration/#by-personal-filter-group)

###### How does it look?
![filtergroup_picklist.gif](../property/filtration/filtergroup_picklist.gif)

###### How to add?
??? Example
    The steps are done for the business component of the popup.

    `Step 1` Add **@SearchParameter** to corresponding **DataResponseDTO**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/property/filtration/filtergroup/forpicklist/MyEntity3630PickDTO.java
    --8<--
    ```

    `Step 2` Add **fields.enableFilter** to corresponding **FieldMetaBuilder**.
    ```java
    --8<--
    {{ external_links.github_raw_doc }}/widgets/property/filtration/filtergroup/forpicklist/MyEntity3630PickMeta.java:buildIndependentMeta
    --8<--
    ```

    `Step 3` Add **filterSetting** to the **.widget.json** of the popup.

    `enabled` true/false

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/property/filtration/filtergroup/myentity3630pickpicklistpopup.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3616/view/myexample3616picklistpopup){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/filtration/filtergroup){:target="_blank"}

##### Filter group
Available since [v2.0.11](/new/version2011/)

The filter groups of the **business component of the popup** (**BC_FILTER_GROUPS**) are shown in the select above the
table of the popup. The group of the parent widget is not used: the rows of the popup come from the business component
of the popup, so the group has to be registered for that business component.
see [Filter group](/widget/type/property/filtration/filtration/#by-filter-group)

###### How does it look?
![filter_group_save_picklist.gif](../property/filtration/filter_group_save_picklist.gif)

###### How to add?
??? Example
    Add the business component **of the popup** in **BC_FILTER_GROUPS** TABLE

      `name` - name predefined filter

      `BC` - name business component of the popup

      `filters` - conditions for filtration

      ```csv
        name;bc;filters;ID
        Dictionary = High;myEntity3618PickPick;customFieldDictionary.equalsOneOf=%5B%22High%22%5D;
      ```

    The fields used in `filters` must be filterable in the business component of the popup (`@SearchParameter` in its
    **DataResponseDTO** and `fields.enableFilter` in its **FieldMetaBuilder**), otherwise the group is applied but
    changes nothing.

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3616/view/myexample3618picklistpopup){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/filtration/filtergroupsave){:target="_blank"}

#### Pagination
`Pagination` is the process of dividing content into separate, discrete pages, making it easier to navigate and consume large amounts of information.
see [Pagination](/widget/type/property/pagination/pagination)

#### Export to Excel
Available since [v2.0.11](/new/version2011/)

`Export to Excel` enables users to download a .xlsx file containing the data of the popup. The export is accessible via
the gear icon above the table of the popup, and its menu is shown above the popup.
see [Excel](/widget/type/property/export/excel/excel)

###### How to add?
??? Example
    Add `export` to the **.widget.json** of the popup.

    ```
    "export": {
      "enabled": true,
      "title": "Custom Name"
    }
    ```

    ```json
    --8<--
    {{ external_links.github_raw_doc }}/widgets/property/excel/inner/myentity3134pickpicklistpopupforpickpicklistpopup.widget.json
    --8<--
    ```

    [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3134/view/myexample3134picklist){:target="_blank"} ·
    [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/property/excel/inner){:target="_blank"}
