# URLs

## Developer DOCs

- https://developer.intuit.com/app/developer/homepage

## QuickBooks URL & Scope Details

- For Sandbox - https://developer.api.intuit.com/.well-known/openid_sandbox_configuration
- For Production - https://developer.api.intuit.com/.well-known/openid_configuration

## Authorization & Authentication

- https://developer.intuit.com/app/developer/qbo/docs/develop/authentication-and-authorization/oauth-2.0

### Redirect users to the authorization Server

- Authorization Request

https://appcenter.intuit.com/connect/oauth2?
    client_id=Q3ylJatCvnkYqVKLmkxxxxxxxxxxxxxxxkYB36b5mws7HkKUEv9aI
    &response_type=code&
    scope=com.intuit.quickbooks.accounting&
    redirect_uri=https://www.mydemoapp.com/oauth-redirect&
    state=security_token%3D138r5719ru3e1%26url%3Dhttps://www.mydemoapp.com/oauth-redirect

- Authorization Response

https://www.mydemoapp.com/oauth-redirect?
    code=4/P7q7W91a-oMsCeLvIaQm6bTrgtp7&
    state=security_token%3D138r5719ru3e1%26url%3Dhttps://www.mydemoapp.com/oauth-redirect&
    realmId=1231434565226279

### Exchange the authorization code for access tokens

POST https://oauth.platform.intuit.com/oauth2/v1/tokens/bearer
Authorization: Basic UTM0dVBvRDIwanp2OUdxNXE1dmlMemppcTlwM1d2
    NzRUdDNReGkwZVNTTDhFRWwxb0g6VEh0WEJlR3dheEtZSlVNaFhzeGxma1l
    XaFg3ZlFlRzFtN2szTFRwbw==

Headers: 

Content-Type: application/x-www-form-urlencoded
Host: oauth.platform.intuit.com
x-include-refresh-token-hard-expires-in: true
Accept: application/json

Body: 

grant_type=authorization_code
&code=L3114709614564VSU8JSEiPkXx1xhV8D9mv4xbv6sZJycibMUI
&redirect_uri=https://www.mydemoapp.com/oauth-redirect
&client_id=your_client_id_here
&client_secret=your_client_secret_here

## API Details 

 - Content type:application/json
 - Production Base URL:https://quickbooks.api.intuit.com
 - Sandbox Base URL:https://sandbox-quickbooks.api.intuit.com