import Foundation
import Security

// A cordova page is not served from the app's website, so the web view never offers to save
// a password the way Safari does.  This hands the login to iOS directly: the system shows
// its own "save this password?" sheet for the domain (which must be one of the app's
// webcredentials: associated domains), offers to UPDATE when the saved password differs,
// and shows nothing when that exact login is already stored.
@objc(SavePassword) class SavePassword : CDVPlugin {

  @objc(save:) func save(_ command: CDVInvokedUrlCommand) {
    let args = command.arguments ?? []
    let domain = (args.count > 0 ? args[0] as? String : nil) ?? ""
    let username = (args.count > 1 ? args[1] as? String : nil) ?? ""
    let password = (args.count > 2 ? args[2] as? String : nil) ?? ""

    // an empty password would DELETE the saved login - never do that from here
    if domain.isEmpty || username.isEmpty || password.isEmpty {
      let result = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: "domain, username and password are required")
      self.commandDelegate.send(result, callbackId: command.callbackId)
      return
    }

    SecAddSharedWebCredential(domain as CFString, username as CFString, password as CFString) { error in
      var result: CDVPluginResult
      if let error = error {
        result = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: CFErrorCopyDescription(error) as String)
      } else {
        result = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: "saved")
      }
      self.commandDelegate.send(result, callbackId: command.callbackId)
    }
  }
}
