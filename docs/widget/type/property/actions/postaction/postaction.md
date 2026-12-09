# postAction

`postAction` is not declared on the action up front — the `invoker` attaches it to the `ActionResultDTO` it returns,
via `.setAction(...)` (or `.setActions(...)` for more than one). It tells the frontend what to do once the invoker
has finished: reload data, show a message, take the user somewhere else, or hand them a file.

## Which postAction do you need?

* [**refreshBc/refreshParentBc**](/widget/type/property/actions/postaction/refreshbc/refreshbc/) — reload the record or the grid after a
  change the normal save flow didn't already show, for example after a custom action edited data behind the scenes.
  Cascades to child BCs and drops the cursor.
* [**showMessage**](/widget/type/property/actions/postaction/showmessage/showmessage/) — tell the user the result of what
  just happened, without navigating anywhere.
* [**drillDown**](/widget/type/property/actions/postaction/drilldown/drilldown/#drilldown) — take the user to another screen, for
  example the newly created record's own view.
* [**drillDownWithFilter**](/widget/type/property/actions/postaction/drilldown/drilldown/#drilldownwithfilter) — take the user to another screen
  pre-filtered to values from the current record, so the list they land on already shows only relevant rows.
* [**waitUntil and drillDownAndWaitUntil**](/widget/type/property/actions/postaction/drilldownandwaituntil/ddandwaituntil/) —
  the action starts a long-running job; show progress and wait for a field to reach a value before continuing.
* [**exportToExcel**](/widget/type/property/actions/postaction/exporttoexcel/exporttoexcel/) — trigger the same Excel
  export the widget's own export button would.
* [**downloadFile**](/widget/type/property/actions/postaction/downloadfile/downloadfile/) — give the user a file your
  backend produced on the fly (a report, an export) via [File storage](/features/element/filestorage/fileStorage/).
* [**downloadFileByUrl**](/widget/type/property/actions/postaction/downloadfilebyurl/downloadfilebyurl/) — give the user
  a file that already lives somewhere else, by its URL, instead of through File storage.
* [**openPickList**](/widget/type/property/actions/postaction/openpicklist/openpicklist/) — let the user pick an
  existing record from a popup already declared on the same view, e.g. to assign someone to a request.
* [**postDelete**](/widget/type/property/actions/postaction/postdelete/postdelete/) — the record no longer exists:
  the frontend resets the cursor and leaves the record's page or reloads the list. The framework returns it after
  `cancel-create`; use it yourself when you override `onCancel` and want to keep that behavior.
