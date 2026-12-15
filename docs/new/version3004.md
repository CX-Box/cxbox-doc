# 3.0.4

* [cxbox/demo 3.0.4 git](https://github.com/CX-Box/cxbox-demo/tree/v.3.0.4), [release notes](https://github.com/CX-Box/cxbox-demo/releases/tag/v.3.0.4)

* [cxbox/core 5.0.4 git](https://github.com/CX-Box/cxbox/tree/cxbox-5.0.4), [release notes](https://github.com/CX-Box/cxbox/releases/tag/cxbox-5.0.4), [maven](https://central.sonatype.com/artifact/org.cxbox/cxbox-starter-parent/5.0.4)

## **Key updates December 2026**

### CXBOX ([Demo](https://demo.cxbox.org))

#### Fixed: Basic authorization - Authorization header missing after login
<!-- CXBOX-668 -->

After logging in with HTTP Basic authentication, only the `login` request included the `Authorization: Basic` header.
All subsequent requests (data, notifications, etc.) were sent without the header and received 401, causing the "Session has expired" popup immediately after a successful login.

The backend with `app.auth-basic.enabled=true` does not create a session: it expects the `Authorization` header on every request.
The root cause was two separate issues:

1. **Frontend:** `noSsoSession.authorizeRequest` in `ui/src/auth/platformSession.ts` returned the request config without changes, so post-login requests had no `Authorization` header.
   The new `basicCredentials` helper (`ui/src/auth/basicCredentials.ts`) remembers the header of the successful login and adds it to every subsequent request until logout. `noSsoSession.signOut` now clears the remembered header.

2. **Backend:** `UserService.createUserDetails` did not set the `password` and `username` fields of `CxboxUserDetails`, so Spring Security could not compare the password of the request with the stored one.
   `AuthBasicConfigProperties` now has a `password` property (env `AUTH_BASIC_PASSWORD`, no default value: with `app.auth-basic.enabled=true` the application does not start until it is set), and `UserService` populates `username`/`password` only when `app.auth-basic.enabled=true`.

=== "After"
    All requests after login carry the `Authorization: Basic` header and receive 200.  
    ![CXBOX-668-after.png](v3.0.4/CXBOX-668-after.png)
=== "Before"
    Only `login` had the header; every other request received 401 and the "Session has expired" popup appeared.  
    ![CXBOX-668-before.png](v3.0.4/CXBOX-668-before.png)
