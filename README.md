# cordova-plugin-save-password

Offers to save a login to the device's password manager after the app has signed someone in.
A cordova web view never gets the system "Save Password?" prompt on its own.

    SavePassword.save("example.com", "me@mail.com", "secret", onDone, onFail);

iOS only for now (`SecAddSharedWebCredential`). The domain must be listed as a
`webcredentials:` associated domain in the app's entitlements, and the site must serve an
`apple-app-site-association` file naming the app. Android is not implemented yet.
