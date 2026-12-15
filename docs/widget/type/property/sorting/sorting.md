# Sorting
`Sorting` allows you to sort data in ascending or descending order.

How does it look?

=== "List"
    ![sorting.gif](sorting.gif)
=== "GroupingHierarchy"
    ![sorting_gh.gif](sorting_gh.gif)
=== "Tree"
    ![sorting_tree.gif](sorting_tree.gif)
=== "AssocTreePopup"
    ![sorting_assoctree.gif](sorting_assoctree.gif)
=== "PickTreePopup"
    ![sorting_picktree.gif](sorting_picktree.gif)
=== "Pie1D"
    ![sorting_pie1d.gif](sorting_pie1d.gif)
=== "Column2D"
    ![sorting_column2d.gif](sorting_column2d.gif)

This function is available:

* for widgets: [List](/widget/type/list/list), [GroupingHierarchy](/widget/type/groupinghierarchy/groupinghierarchy), [Tree](/widget/type/tree/tree), [AssocTreePopup](/widget/type/assoctreepopup/assoctreepopup), [PickTreePopup](/widget/type/picktreepopup/picktreepopup), [Pie1D](/widget/type/pie1d/pie1d), [Column2D](/widget/type/column2d/column2d), [Line2D](/widget/type/line2d/line2d) (only in the table mode, see [Charts](#charts)).

* for fields: See more [field types](/widget/fields/fieldtypes/) 

!!! info
    For the tree widgets sorting works **inside a node**: the records are sorted among the children of the same parent, the hierarchy itself is not changed.


The sorting icon is shown only for the sortable fields (see [Type sorting](#type-sorting)).
The icon consists of two arrows: the "up" arrow means ascending order (`asc`), the "down" arrow means descending order (`desc`).

* If the column is not sorted, the icon appears when the cursor is over the column header, both arrows are grey.
* If the column is sorted, the icon is always visible, and the arrow of the current direction is highlighted.

Each click on the icon moves the column to the next state:

| Click  | Result                                                                                                                                                                                      |
|--------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| first  | **Add** sorting: the records are sorted in descending order (`desc`). The user sorting of another column is replaced: in the UI only one sortable column can be sorted at a time.        |
| second | **Change** sorting: the records are sorted in ascending order (`asc`).                                                                                                                    |
| third  | **Remove** sorting: the [default sorting](#default_sort) is restored, if it is set for the business component. If the default sorting is not set, the records are shown without sorting. |

After every click the widget data is requested again with the new sorting.
For a widget with infinite pagination all pages loaded before are requested again.

!!! info
    The user can remove only the sorting applied by the user. The [default sorting](#default_sort) can not be removed: the third click returns it, and only the **first** field of the default sorting is restored.

**GroupingHierarchy widget**

The sorting of the grouping columns is always kept, the sorting of the column chosen by the user is added after it.

* A column is sorted in the order `desc` → `asc` → no sorting, as described above.
* If the column is a part of the [default sorting](#default_sort), its sorting can not be removed: after `asc` the next click returns `desc`.

## Type sorting

`Sorting` can be enabled in two ways:

*  [On the field](#on_field) Sorting must be enabled explicitly at the field level
* `Not recommended.`  [At the application level](#app-default-sort) Sorting is enabled by default for all fields in the application.

!!! info
    Sorting won't function until the page is refreshed after adding or updating records. 

**Please pay attention to the sorting behavior:**

* If the user has not set a sorting option, the default sorting is applied if it is defined.
* If the user has applied a sorting option, it will be preserved when navigating via drill-down or between screens.
* The order of text values depends on the database: Oracle and PostgreSQL can sort the same records differently, see [Sorting of text values: Oracle and PostgreSQL](#db_collation).

### <a id="on_field">On the field</a>
[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/InputSort){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/input/sorting){:target="_blank"}

#### How to add?
??? Example

    **Step 1**  Add `sort-enabled-default` = `false` in application.yml

    If the parameter is not set to true, sorting must be enabled explicitly at the field level.
    ```
        cxbox:
           widget:
               fields: 
                    sort-enabled-default: false
    ```

    **Step 2**  Add **fields.enableSort** to corresponding **FieldMetaBuilder**.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/fields/input/sorting/InputSortMeta.java:buildIndependentMeta
        --8<--
        ```

    The steps are the same for all widgets.

    === "List"
        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/InputSort){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/input/sorting){:target="_blank"}

    === "GroupingHierarchy"
        The records are sorted by the grouping columns first, then by the column chosen by the user.

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3121/view/myexample3121gh){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/groupinghierarhy/base){:target="_blank"}

    === "Tree"
        The records are sorted inside a node.

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3261/view/myexample3281tree){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/tree/base/defaultfields){:target="_blank"}

    === "AssocTreePopup"
        The steps are done for the business component of the popup. The records are sorted inside a node.

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3323/view/myexample3323form){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/multivaluetree/sorting){:target="_blank"}

    === "PickTreePopup"
        The steps are done for the business component of the popup. The records are sorted inside a node.

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample3290/view/myexample3290form){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/fields/picktree/sorting){:target="_blank"}

    === "Pie1D"
        Works only in the [table mode](/widget/type/pie1d/pie1d/#tablemode) of the chart, see [Charts](#charts).

    === "Column2D"
        Works only in the [table mode](/widget/type/column2d/column2d/#tablemode) of the chart, see [Charts](#charts).

### <a id="app-default-sort">At the application level</a>
`Not recommended.`

If the parameter is set to true, sorting is enabled by default for all fields in the application.

#### How to add?
 
??? Example
    Add `sort-enabled-default` in application.yml

      ```
        cxbox:
           widget:
               fields: 
                    sort-enabled-default: true
      ```


## <a id="default_sort">Default sorting</a>
Default sorting sets the sort order of records when the widget is opened. It is set for a business component in the **BC_PROPERTIES** table.
 
 
### How to add?
??? Example

     Add  business component in **BC_PROPERTIES** TABLE

      BC - name business component
      PAGE_LIMIT - limit page default
      SORT - default sorting

      ```csv
      BC;PAGE_LIMIT;SORT;FILTER;ID
      dateSorting;1000;_sort.0.desc=customField;'""';
      ```

## <a id="db_collation">Sorting of text values: Oracle and PostgreSQL</a>
For the business components that read the records from the database, the sorting is done by the database itself:
CXBOX adds `ORDER BY` with the sorted fields to the SQL query and does not compare the values by itself.
Numbers and dates are sorted in the same way in every database. The order of **text** values (letter case, digits and letters,
spaces and punctuation, national letters) is defined by the *collation* of the database, so **the same records can be
shown in a different order in Oracle and in PostgreSQL**. This is not an error of the application: CXBOX does not set the collation.

Example. The text field `customField` of the records `1 row`, `2 row`, `A1 row`, `A2 row`, `Abc row`, `Acb row`
is sorted in ascending order (`order by custom_field, id desc`):

| PostgreSQL | Oracle |
|------------|--------|
| 1 row      | Abc row |
| 2 row      | Acb row |
| A1 row     | A1 row |
| A2 row     | A2 row |
| Abc row    | 1 row |
| Acb row    | 2 row |

In this example PostgreSQL puts the digits before the letters, and Oracle puts the letters before the digits.
The Oracle column was produced with `NLS_SORT=RUSSIAN` (it is set automatically when `NLS_LANGUAGE=RUSSIAN`).
In Oracle with the default `NLS_LANGUAGE=AMERICAN` (`NLS_SORT=BINARY`) the same query returns the order of the PostgreSQL column.
The result depends on the database settings, so it can be different in your environment, too.

Where the order is defined:

* **PostgreSQL** - the collation of the database (set when the database is created, `LC_COLLATE`) or of the column (`COLLATE`).
  For example, the collation `C` compares the values by the byte codes of the characters, and `en_US.UTF-8` or `ru_RU.UTF-8` uses the rules of the language.
* **Oracle** - the parameter `NLS_SORT` of the session or of the database. If it is not set explicitly, it is taken from `NLS_LANGUAGE`
  (`AMERICAN` gives `BINARY`, `RUSSIAN` gives `RUSSIAN`).
  The value `BINARY` compares the values by the codes of the characters, other values (for example `RUSSIAN`, `GENERIC_M`) use the rules of the language.
  For the six values of the example: `BINARY` and `GENERIC_M` give `1 row, 2 row, A1 row, A2 row, Abc row, Acb row`, `RUSSIAN` gives `Abc row, Acb row, A1 row, A2 row, 1 row, 2 row`.
  `NLS_SORT` is used by `ORDER BY`; `NLS_COMP` is about the comparison operators and does not change `ORDER BY`.

!!! info
    If the order of the records must be the same in all environments, use the same collation of the text columns in all databases.
    This is a setting of the database, not of CXBOX.

A business component with a data source other than the database (for example, an AnySource DAO) sorts the records
in its own code, see [Charts](#charts).

## <a id="charts">Charts</a>
Charts show the sorting only in the table mode. When the data of the chart come from an AnySource DAO, the DAO sorts the records itself.

### How to add?
??? Example
    === "Pie1D widget"
        Works only in the [table mode](/widget/type/pie1d/pie1d/#tablemode) of the chart.
        After the switch back to the chart, the chart draws the records in the sorted order.

        **Step 1** Add **fields.enableSort** to corresponding **FieldMetaBuilder**.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/pie1d/sorting/MyExample4267Meta.java:buildIndependentMeta
        --8<--
        ```

        **Step 2** Sort the records in **getList** of the AnySource DAO.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/pie1d/sorting/MyExample4267Dao.java:getList
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample4267){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/pie1d/sorting){:target="_blank"}
    === "Column2D widget"
        Works only in the [table mode](/widget/type/column2d/column2d/#tablemode) of the chart.
        After the switch back to the chart, the chart draws the records in the sorted order.

        **Step 1** Add **fields.enableSort** to corresponding **FieldMetaBuilder**.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/column2d/sorting/MyExample4271Meta.java:buildIndependentMeta
        --8<--
        ```

        **Step 2** Sort the records in **getList** of the AnySource DAO.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/column2d/sorting/MyExample4271Dao.java:getList
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample4271){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/column2d/sorting){:target="_blank"}

    === "Line2D widget"
        Works only in the [table mode](/widget/type/line2d/line2d/#tablemode) of the chart.
        After the switch back to the chart, the chart draws the records in the sorted order.

        **Step 1** Add **fields.enableSort** to corresponding **FieldMetaBuilder**.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/line2d/sorting/MyExample4275Meta.java:buildIndependentMeta
        --8<--
        ```

        **Step 2** Sort the records in **getList** of the AnySource DAO.
        ```java
        --8<--
        {{ external_links.github_raw_doc }}/widgets/line2d/sorting/MyExample4275Dao.java:getList
        --8<--
        ```

        [:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample4275){:target="_blank"} ·
        [:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/widgets/line2d/sorting){:target="_blank"}
