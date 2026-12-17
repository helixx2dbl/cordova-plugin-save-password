var exec = require('cordova/exec');

// Offer to save (or update) a login in the device's password manager.
//
//   SavePassword.save("example.com", "me@mail.com", "secret", onDone, onFail)
//
// domain   - the site the login belongs to.  On iOS it must be one of the app's
//            `webcredentials:` associated domains or the system refuses it.
// onDone   - called with "saved" once the system is finished.  iOS does not say whether the
//            person tapped Save or Not Now, and shows nothing at all when that exact login is
//            already stored.
// onFail   - called with a message (bad arguments, or the system refused the domain).
module.exports = {
    save: function (domain, username, password, onDone, onFail) {
        exec(onDone || function () {}, onFail || function () {}, 'SavePassword', 'save', [domain, username, password]);
    }
};
