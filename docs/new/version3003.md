# 3.0.3

* [cxbox/demo 3.0.3 git](https://github.com/CX-Box/cxbox-demo/tree/v.3.0.3), [release notes](https://github.com/CX-Box/cxbox-demo/releases/tag/v.3.0.3)

* [cxbox/core 5.0.3 git](https://github.com/CX-Box/cxbox/tree/cxbox-5.0.3), [release notes](https://github.com/CX-Box/cxbox/releases/tag/cxbox-5.0.3), [maven](https://central.sonatype.com/artifact/org.cxbox/cxbox-starter-parent/5.0.3)

## **Key updates December 2026**

### CXBOX ([Demo](https://demo.cxbox.org))

#### Fixed: RichText - the red frame of a field with a validation error
<!-- CXBOX-1479 -->

A [RichText](https://doc.cxbox.org/widget/fields/field/richtext/) field with a validation error — an empty
mandatory field after Save, for example — kept its usual grey frame, so only the message under the field told
the user that something was wrong. The red frame of a wrong value was declared for `input` elements, and the
RichText editor is a `div`, so no rule matched it. Now the editor takes the error color of the border like every
other field type, both in a Form widget and in the other widgets, where the field shows its error in a popup.
Read-only RichText is not affected.

=== "After"
    The frame around the editor is red, as for the other field types.  
    ![CXBOX-1479-after.png](v3.0.3/CXBOX-1479-after.png)
=== "Before"
    Only the message under the field was red, the frame stayed grey.  
    ![CXBOX-1479-before.png](v3.0.3/CXBOX-1479-before.png)

### CXBOX [documentation](https://doc.cxbox.org/)

#### Added: Filter groups, customization of columns and Excel export of the popup widgets
<!-- CXBOX-760 -->

The articles of the popup widgets said `not applicable` for the properties that the popups do support since
[v2.0.11](/new/version2011/). They are described now, for the business component **of the popup** in every case:

* [AssocListPopup](https://doc.cxbox.org/widget/type/assoclistpopup/assoclistpopup/#customizationcolumns) and
  [PickListPopup](https://doc.cxbox.org/widget/type/picklistpopup/picklistpopup/#customizationcolumns) —
  customization of displayed columns (`options.additional`), the personal filter group (`options.filterSetting`),
  the filter group (**BC_FILTER_GROUPS** of the popup's business component) and the export to Excel (`options.export`);
* [AssocTreePopup](https://doc.cxbox.org/widget/type/assoctreepopup/assoctreepopup/#customizationcolumns) and
  [PickTreePopup](https://doc.cxbox.org/widget/type/picktreepopup/picktreepopup/#customizationcolumns) —
  customization of displayed columns and the personal filter group; the filter group of PickTreePopup.

The windows of these properties (the gear menu, the select of the filter groups, "Filter group setting",
the export menu) are shown above the popup.
