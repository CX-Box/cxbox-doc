# Fuzzy Search

Use `@FuzzySearch` on DTO fields to search one or more text attributes in a database-backed [suggestionPickList](../../../widget/fields/field/suggestionpicklist/suggestionPickList.md).
For example, entering `иванов федор` finds `Фёдор Иванов`. On PostgreSQL, you can also let users find a value when they misspell a word.

Enable search once in `application.yml` and annotate the DTO fields of the business component (BC) that supplies the suggestions. The standard JPA list and count operations apply the same search restriction for a nonblank `query` parameter.

!!! important "Search applies to the entire BC"
    All widgets using the same BC search the same annotated fields. A field can match even if the current widget hides it. Widget visibility and `pickMap` do not restrict the search. Only annotate data that users of the BC may search. Use separate BCs if two dropdowns need different search fields.

## Choose a search mode

| Mode | `enabled` | `typo-enabled` | PostgreSQL | Oracle |
| --- | --- | --- | --- | --- |
| Standard | `false` | Ignored | Existing BC behavior | Existing BC behavior |
| Normalized | `true` | `false` | All query tokens, in any order | All query tokens, in any order |
| Normalized with typo fallback | `true` | `true` | Requires `pg_trgm` and `fuzzystrmatch` | Normalized search only |

Standard and normalized queries require no extensions. The demo project manages its PostgreSQL indexes and extensions separately through Liquibase. Changing the application flags does not run or disable migrations.

## How matching works

### 1. Search for all query tokens

With `enabled: false`, annotations add no conditions. The demo service keeps its original case-insensitive substring search in this mode.

With `enabled: true`, the service applies Unicode NFKC normalization to the query, maps `ё` and `Ё` to `е`, converts the text to lowercase and splits it at characters other than letters and digits. It keeps distinct tokens in input order, subject to the configured limits.

The database lowercases the stored value and maps `ё` to `е`. Every query token must occur as a substring of at least one annotated field. For example, `иванов москва` can match `Иванов` in `fullName` and `Москва` in `address` on the same record. A query with no remaining tokens adds no search restriction. The other BC conditions still apply.

| Query | Stored value | Normalized result |
| --- | --- | --- |
| `  БАНК   «альфа» ` | `АО «Альфа-Банк»` | Match. Word order and separators can differ. |
| `петр фед` | `Фёдоров Пётр` | Match. Both substrings occur. |
| `альфабанк` | `Альфа-Банк` | No match. The single token spans a hyphen. |
| `банк москва` | `Альфа-Банк` | No match. The second token is missing. |
| `федров` | `Фёдоров` | No match at this stage. The query omits a letter. |

### 2. Decide whether to check spelling

On PostgreSQL, when both flags are enabled and at least one token qualifies, the service checks for up to `typo-fallback-below` normalized matches within the supplied BC scope. If it finds enough rows, it returns the normalized search predicate. Otherwise it builds a broader query that also accepts spelling errors.

!!! example "Why a misspelled name can still be missing"
    Suppose the only available names are `Федров Алексей` and `Фёдоров Иван`. Typing `федров` already matches the first name. With the default threshold of `1`, the search stops there.

    Set `typo-fallback-below: 5` to try spelling variants whenever fewer than five rows match. This makes the second name eligible for consideration. The threshold is independent of the requested page size (`_limit`).

### 3. Filter and rank spelling variants

Each token must still match. A substring match costs zero edits. For any other eligible token, PostgreSQL checks both conditions below.

1. The token passes the `pg_trgm` word similarity test (`token <% normalized_value`) against the field.
2. At least one word in the field is within the allowed Levenshtein distance, calculated by `levenshtein_less_equal` from `fuzzystrmatch`. Words longer than 255 characters are skipped for this check.

The service orders fallback results by the sum of the minimum edit distances, lowest first. Equal scores have no guaranteed order in the service. Passing the distance check alone does not guarantee a match or a place in the first five results.

| Query token | Stored word | Edits | Distance check with default settings |
| --- | --- | --- | --- |
| `федров` | `федоров` | 1 deletion | Pass |
| `феддоров` | `федоров` | 1 insertion | Pass |
| `федаров` | `федоров` | 1 substitution | Pass |
| `мосвка` | `москва` | 2 substitutions | Pass |
| `бнак` | `банк` | 2 substitutions | Fail. Four letters allow one edit. |
| `AB123` | `AB124` | 1 substitution | Ineligible. Tokens containing digits require a substring match. |

Levenshtein distance counts a swap of two different adjacent letters as two edits. The service does not transliterate text or switch keyboard layouts.

## How to configure

### Annotate DTO fields

The following example limits the search to `clientSuggestion`. Other BCs that reuse the same DTO keep their existing behavior. Fields declared on a DTO superclass are included.

```java
import org.cxbox.core.util.filter.FuzzySearch;
import org.cxbox.core.util.filter.SearchParameter;

@FuzzySearch(bc = "clientSuggestion")
@SearchParameter(name = "fullName")
private String fullName;

@FuzzySearch(bc = "clientSuggestion")
@SearchParameter(name = "address")
private String address;
```

| Annotation | Scope and mapping |
| --- | --- |
| `@FuzzySearch` | All BCs using the DTO. The DTO and entity field names must match. |
| `@FuzzySearch(bc = "clientSuggestion")` | Only the named BC. Use the popup BC name, not the name of the form BC. |
| `@FuzzySearch(bc = {"buyers", "sellers"}, name = "fullName")` | Both named BCs search the entity attribute `fullName`, even if the DTO field has a different name. |

The `name` parameter identifies a direct string attribute on the JPA entity. SQL columns, nested paths and computed DTO values are unsupported. External data sources need their own search implementation.

### How search interacts with column filters

`@FuzzySearch` only controls free-text search. It does not enable a column filter or change how `@SearchParameter` maps a filter to the entity. The two annotations can coexist on a field.

| Request parameters | Behavior |
| --- | --- |
| `fullName.contains=иванов` | Uses the existing column filter. No spelling correction. |
| `query=иванов` | Searches all annotated fields of the BC. |
| `query=иванов&address.contains=Москва` | Requires both the free-text match and the ordinary address filter. |
| Empty or missing `query` | Adds no free-text restriction. |

Parent and BC restrictions still apply. The spelling fallback checks the BC scope before the DAO adds ordinary column filters. A column filter can therefore remove the normalized results without triggering a second spelling check.

When migrating from a manual call to `FuzzySearchService.contains`, remove the duplicate search condition from `getSpecification` while the annotation is enabled. Keep any unrelated restrictions and any legacy behavior needed when the feature is disabled.

### Dictionary and MultipleSelect

In the demo, the login response publishes `cxbox.search.fuzzy` in `featureSettings` under `fuzzySearch`. The UI applies those settings to displayed dictionary values locally. No DTO annotation is needed for local options. If settings are missing or disabled, the dropdown keeps its standard filtering. Sign in again after changing the settings.

With typo search enabled, the browser applies the shared limits for triggering fallback, tokenizing the query, checking edit distance and approximating PostgreSQL trigram matching. An approximate token must also pass Fuse.js. Set `dictionary-fuse-threshold` to adjust that check. Lower values make Fuse.js stricter, while higher `typo-threshold` values make the trigram check stricter. The browser sorts by edit distance and keeps the original option order at equal distances. Results can differ between the browser and the BC.

On Oracle the BC uses normalized search only. Leave `typo-enabled` off to keep both dropdowns in normalized mode.

### Prepare PostgreSQL for typo search

Skip this step for Oracle or normalized search alone. Before enabling typo search, check the extensions in the application database.

```sql
SELECT extname, extversion
FROM pg_extension
WHERE extname IN ('pg_trgm', 'fuzzystrmatch');
```

If either extension is missing, have a role with the required privileges install it. For a large table, create a GIN index on the same expression as the query.

```sql
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS fuzzystrmatch;

CREATE INDEX IF NOT EXISTS client_full_name_norm_trgm_idx
    ON client USING gin (translate(lower(full_name), 'Ёё', 'ее') gin_trgm_ops);
```

!!! warning "Missing PostgreSQL extensions"
    Calling the typo stage without the required extensions causes a database error. In the demo changelog `0000101_pg_trgm.xml`, installing `fuzzystrmatch` requires the explicit Liquibase context `fuzzy-search-typos`. The normalized GIN index and `pg_trgm` change sets run independently of that context.

### Set the application properties

The following `application.yml` example enables both stages on PostgreSQL. For normalized search alone, set `typo-enabled: false`.

```yaml
cxbox:
  search:
    fuzzy:
      enabled: true
      typo-enabled: true
      typo-threshold: 0.35
      dictionary-fuse-threshold: 0.35
      typo-max-distance: 2
      typo-fallback-below: 1
      min-typo-token-length: 3
      max-tokens: 10
      max-token-length: 64
```

All properties below use the prefix `cxbox.search.fuzzy`.

| Property | Default | Effect |
| --- | --- | --- |
| `enabled` | `false` | Enables normalized token search. Required for typo search. |
| `typo-enabled` | `false` | Allows the PostgreSQL spelling fallback when normalized matches are insufficient. |
| `typo-threshold` | `0.35` | Sets `pg_trgm.word_similarity_threshold` for the transaction and the approximate trigram threshold in the browser. Clamped to 0–1. Lower values admit more candidates. |
| `dictionary-fuse-threshold` | `0.35` | Fuse.js threshold for browser dropdowns. Clamped to 0–1. Lower values are stricter. |
| `typo-max-distance` | `2` | Maximum edits per eligible token. Zero or a negative value disables edit matching. Short tokens have a stricter limit. |
| `typo-fallback-below` | `1` | Runs the fallback when the normalized row count is below this number. Minimum 1. |
| `min-typo-token-length` | `3` | Minimum length for spelling checks. Minimum 1. Only letters qualify, up to 255 characters. |
| `max-tokens` | `10` | Number of distinct query tokens to keep. Further tokens are ignored. Minimum 1. |
| `max-token-length` | `64` | Truncates each query token before deduplication and matching. Minimum 1. |

The edit limit depends on `min-typo-token-length`. From that length up to twice that length (exclusive), the service permits at most one edit. From twice that length onward, it uses `typo-max-distance`. With the defaults, 1–2 letters require a substring match, 3–5 letters allow one edit, and 6 or more letters allow two.
