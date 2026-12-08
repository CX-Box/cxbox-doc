# postDelete

Signals that a record was deleted, or a draft creation was cancelled, so the frontend can do its usual cleanup
(remove the row from the grid, clear the selection). The framework attaches it automatically after the reserved
`delete`/`cancel-create` flow — there is no public `PostAction.postDelete()` factory to call from a custom action;
`refreshBc` produces the same visible result (the row disappears) if you need it from one.

[:material-play-circle: Live Sample]({{ external_links.code_samples }}/ui/#/screen/myexample6111/view/myexample6111form){:target="_blank"} ·
[:fontawesome-brands-github: GitHub]({{ external_links.github_ui }}/{{ external_links.github_branch }}/src/main/java/org/demo/documentation/feature/actions/custom){:target="_blank"}

Clicking the standard `Delete` button removes the record — `postDelete` is what tells the frontend to drop the row
rather than try to redraw it with stale data.

## How to add?
You don't — it comes for free with the standard `delete` action:

```java
.delete(dlt -> dlt.text("Delete"))
```
