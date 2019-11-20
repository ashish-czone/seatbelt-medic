"use strict";
var __awaiter = (this && this.__awaiter) || function (thisArg, _arguments, P, generator) {
    return new (P || (P = Promise))(function (resolve, reject) {
        function fulfilled(value) { try { step(generator.next(value)); } catch (e) { reject(e); } }
        function rejected(value) { try { step(generator["throw"](value)); } catch (e) { reject(e); } }
        function step(result) { result.done ? resolve(result.value) : new P(function (resolve) { resolve(result.value); }).then(fulfilled, rejected); }
        step((generator = generator.apply(thisArg, _arguments || [])).next());
    });
};
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
var __importStar = (this && this.__importStar) || function (mod) {
    if (mod && mod.__esModule) return mod;
    var result = {};
    if (mod != null) for (var k in mod) if (Object.hasOwnProperty.call(mod, k)) result[k] = mod[k];
    result["default"] = mod;
    return result;
};
Object.defineProperty(exports, "__esModule", { value: true });
const async_1 = __importDefault(require("async"));
const nodemailer_1 = __importDefault(require("nodemailer"));
const passport_1 = __importDefault(require("passport"));
const User_1 = require("../models/User");
const PurchaseCode_1 = require("../models/PurchaseCode");
const Invite_1 = require("../models/Invite");
const Alert_1 = require("../models/Alert");
const express_validator_1 = require("express-validator");
require("../config/passport");
const jwt = __importStar(require("jsonwebtoken"));
const secrets_1 = require("../util/secrets");
const fs_1 = __importDefault(require("fs"));
const email_templates_1 = __importDefault(require("email-templates"));
const puppeteer_1 = __importDefault(require("puppeteer"));
const moment_1 = __importDefault(require("moment"));
const _ = require('lodash');
var serviceAccount = {
    "type": "service_account",
    "project_id": "seatbeltmedic-bfb99",
    "private_key_id": "4f26a2f2a5cf3c2ef1726ed1e3912be6233d1215",
    "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC5HUHZNT1N6oQU\n2Cicpk5ZXW9Pfs4UW7cFzSTl7B/SUMqtg150tyokXHZSSC8aFRATcG1kBdouWHgs\nRJwHf3B6odhmEfNwprRUpxHx0b7zHiW1KWzwzKeClMGO79Z7Dnas5UmZqkw43X7x\n4rbmallA9VK+9fUi03DLZgTG6WQ+Mne0AEWDWcR6/w+e7lAlaM/sXlj+x8QEDYVU\nCW4PSXPyOeATmu3sZ+d8fX2HBEOOA+Y3ueK5BJ7+kswdUvrTmL/UYfWoEeW1syE8\nnO1XD6wNCwzQ0r/ExwisJzPAh3N8Tm4nJnZXTBjjTV4IXql0P3o0A7kbe7FlLyR+\nzK/YXi4xAgMBAAECggEACk0df/fdfHuDdCF/SRBcJc70Rck5sJpV+gWrevwD3VFP\npg48cGRM/Q8EKpoHvPzVEy/bdoh41sFnlpcO07/8w2ZEQ5HWKTutp1RQxFM2vBK+\naHFwtYm9/J9Ikiq4lcp9QivUR6/ZZAS3bsB+Cx557wp321aWmKSJj1gTBfqw8GEI\nO1QxDghTiN3j7rYLpfkklHSWxOZrLghWxpNyuskeR05hfV+J3n2kTqi3TXgRv9Si\n+E0zNeU5D1XoQ4ge9BCQb25H5XaO2ZODyTZPkhomX5MZfASbJy1eqUXp76kxLyDD\nNJGOMg1LObrcdzp90ct5cCKQzpaGLqUsb2Bv+3COnQKBgQDxIPmdn3vMTDhPAUnS\nFy4VP8zI3PC9lRdZji2mJsAzUNlSTXNFUY9LLbR9kEnWySejIdiG1uNH4Q2Ewgwm\nwee6Lv7pHGx1ujWGYgcrBxVdnTwrEasSt+pj3r60p1QgcY23Vsaweig4OvPH4zSH\nMaeA+sG6U4ZCndNWGnGmIbZZXwKBgQDEh+fQPH8GxQiJ9kzLRLcTSbj/JVYkX/lF\n5Cq6fBiV4xpxkrNCQkt2l5NNufvUu/0gjdTCFH/lSmCYVJTH15qqQL9m+WYZkDUj\neMwI5jbH5JQx5pkZPEbcEhaigaQjW3r8xlpibO9IQ2dmr/FF1CgjFkzzHjRp2m01\neCjS1HNSbwKBgQCFwLXVsj6Yj3r4kA1jxUnhrZcpoCzF7KqcGZrGvF4G2QUDe0TC\nocArgnnI4L2kr8YV3lNeUFqYZ4T5LC5TXWHty93IbuTW1OiV11CElJRMbkiO12ke\no/gXV9pPGTY4HOTwWukxwUEIF+Nb8HMVvvxcNjw539TspOEytM5vyel9XwKBgDa+\nIH0pjLyG/6TmPWfVYSV3QJeZf9AsB5RHRPui+3oswz3lfhczvi9vczGQX6xXHOAH\ngb751NI6kIN9899imAtac7YsPBtcxuB1kmfcMGAntHvd3sFfv+EnDLUBZYYPwkdM\nvPpzm4dGdzPsSEmKGhAD8zU5MaJWnFrreHuZf/HzAoGBALjFtBcrQOPsUPMXDmI9\n21bpzLzOJsT35JLJmyX2ooA5Ln6liPYnl5b6lLgRKXV3qfsPzowydB2U/dDvyIkl\n/BufShKd0rCyMCfl77HS1OUiq5AtQwD+1MjnaXaDt+2ATJ4Hfo+3vkbaxW/2Arte\nh2XT5Pqt6pOBy+01tTuz1S5J\n-----END PRIVATE KEY-----\n",
    "client_email": "firebase-adminsdk-kmgno@seatbeltmedic-bfb99.iam.gserviceaccount.com",
    "client_id": "100982044481240810058",
    "auth_uri": "https://accounts.google.com/o/oauth2/auth",
    "token_uri": "https://oauth2.googleapis.com/token",
    "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
    "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-kmgno%40seatbeltmedic-bfb99.iam.gserviceaccount.com"
};
var admin = require('firebase-admin');
admin.initializeApp({
    credential: admin.credential.cert(serviceAccount),
    databaseURL: "https://seatbeltmedic-bfb99.firebaseio.com",
});
/**
 * GET /login
 * Login page.
 */
exports.getLogin = (req, res) => {
    if (req.user) {
        return res.redirect("/");
    }
    res.render("account/login", {
        title: "Login"
    });
};
/**
 * POST /login
 * Sign in using email and password.
 */
exports.postLogin = (req, res, next) => {
    //check("email", "Email is not valid").isEmail();
    express_validator_1.check("password", "Password cannot be blank").isLength({ min: 1 });
    // eslint-disable-next-line @typescript-eslint/camelcase
    //sanitize("email").normalizeEmail({ gmail_remove_dots: false });
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        // req.flash("errors", errors.array());
        // return res.redirect("/login");
        return res.json(errors);
    }
    passport_1.default.authenticate("local", (err, user, info) => {
        if (err) {
            return next(err);
        }
        if (!user) {
            // req.flash("errors", {msg: info.message});
            // return res.redirect("/login");
            return res.json({ error: info.message });
        }
        req.logIn(user, (err) => __awaiter(this, void 0, void 0, function* () {
            if (err) {
                return next(err);
            }
            //req.flash("success", { msg: "Success! You are logged in." });
            //res.redirect(req.session.returnTo || "/");
            const contactsCount = yield Invite_1.Invite.countDocuments({
                userId: user._id,
                status: 'accepted'
            })
                .exec();
            const token = jwt.sign({ email: req.body.email, scope: req.body.scope }, secrets_1.JWT_SECRET);
            res.status(200).send({ user: user, contactsCount: contactsCount, token: token });
        }));
    })(req, res, next);
};
exports.socialSignup = (req, res) => __awaiter(this, void 0, void 0, function* () {
    let user = yield User_1.User.findOne({
        'socialAccount.accountId': req.body.socialAccount.accountId,
        'socialAccount.type': req.body.socialAccount.type
    })
        .exec();
    if (user) {
        const contactsCount = yield Invite_1.Invite.countDocuments({
            userId: user._id,
            status: 'accepted'
        })
            .exec();
        const token = jwt.sign({ socialAccountId: req.body.socialAccount.accountId, scope: req.body.scope }, secrets_1.JWT_SECRET);
        res.status(200).send({ user: user, contactsCount: contactsCount, token: token });
    }
    else {
        req.body.purchaseCode = exports.getRandomInt(100000, 999999);
        const user = new User_1.User(Object.assign({}, req.body, { alertTimer: 5, isReceivingAlertEnabled: true, isSendingAlertEnabled: true, isImpactDetectionEnabled: false, isVibrationEnabled: true }));
        yield user.save();
        const token = jwt.sign({ socialAccountId: req.body.socialAccount.accountId, scope: req.body.scope }, secrets_1.JWT_SECRET);
        res.status(200).send({ user: user, token: token });
    }
});
/**
 * GET /logout
 * Log out.
 */
exports.logout = (req, res) => {
    req.logout();
    res.json({ success: true });
};
/**
 * GET /signup
 * Signup page.
 */
exports.getSignup = (req, res) => {
    if (req.user) {
        return res.redirect("/");
    }
    res.render("account/signup", {
        title: "Create Account"
    });
};
exports.termAndCondition = (req, res, next) => {
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        res.json({ "errors": errors });
        return;
    }
    User_1.User.findByIdAndUpdate(req.user._id, req.body, (err, user) => {
        if (err) {
            res.json({ error: err });
        }
        else {
            res.json({ success: true });
        }
    });
};
/**
 * POST /signup
 * Create a new local account.
 */
exports.postSignup = (req, res, next) => {
    //check("email", "Email is not valid").isEmail();
    express_validator_1.check("password", "Password must be at least 4 characters long").isLength({ min: 4 });
    express_validator_1.check("confirmPassword", "Passwords do not match").equals(req.body.password);
    // // eslint-disable-next-line @typescript-eslint/camelcase
    //sanitize("email").normalizeEmail({ gmail_remove_dots: false });
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        return res.json(errors);
    }
    // req.body.purchaseCode = getRandomInt(100000, 999999);
    const user = new User_1.User(Object.assign({}, req.body, { alertTimer: 5, isReceivingAlertEnabled: true, isSendingAlertEnabled: true, isImpactDetectionEnabled: false, isVibrationEnabled: true }));
    // const purchaseCode = new PurchaseCode({
    //     purchaseCode: getRandomInt(100000, 999999)  
    // });
    // purchaseCode.save((err) => {
    //     if (err) { return next(err); }
    //     res.status(200).send({ success: true });           
    // });
    User_1.User.findOne({ email: req.body.email }, (err, existingUser) => {
        if (err) {
            return next(err);
        }
        if (existingUser) {
            res.json({ error: "Account with that email already exists." });
            return;
        }
        user.save((err) => {
            if (err) {
                return next(err);
            }
            const token = jwt.sign({ email: req.body.email }, secrets_1.JWT_SECRET);
            res.status(200).send({ user: user, token: token });
        });
    });
};
//send-notification
exports.sendNotification = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        return res.json(errors);
    }
    let invites = yield Invite_1.Invite
        .find({ userId: req.user._id, status: "accepted" })
        .populate('contact')
        .exec();
    let tokens = [];
    let contacts = [];
    yield Promise.all(invites.map((invite) => { var invite; return __awaiter(this, void 0, void 0, function* () {
        invite = invite.toJSON();
        contacts.push({
            email: invite.email,
            firstName: invite.firstName,
            surName: invite.surName,
            avatar: invite.contact.avatar,
            mobileNumber: invite.contact.mobileNumber,
            userId: invite.contact._id
        });
        var user = yield User_1.User.findOne({
            _id: invite.contact._id,
            isReceivingAlertEnabled: true
        }).exec();
        if (user != null) {
            if (invite.contact && invite.contact.devices) {
                for (var i = 0; i < invite.contact.devices.length; i++) {
                    tokens.push(invite.contact.devices[i].fcm_token);
                }
            }
        }
    }); }));
    // return res.json(tokens)
    // Create a list containing up to 100 registration tokens.
    // These registration tokens come from the client FCM SDKs.
    //const registrationTokens = 
    //'fMYEZc6gCPA:APA91bHDfSq8KcMpTSHXei8iEE7oVOv_-KFozlWgQdQF1zxQkHxTD2lv7Qaj4pOrN7p4AkllEPPsKna76PZmmnM-pSs39D2dXKA4STTdU9-ORubWPchxvhjm3pOHt5SwYF_Nqa9Y70Eg'
    //'YOUR_REGISTRATION_TOKEN_N',
    //;
    var alert = new Alert_1.Alert({
        userId: req.user._id,
        location: {
            lat: req.body.latitude,
            long: req.body.longitude
        },
        contacts: contacts
    });
    yield alert.save();
    var alertData = yield Alert_1.Alert.findById(alert._id).populate('user')
        .exec();
    const message = {
        notification: {
            title: 'PREVENTION SEATBELT MEDIC',
            body: alertData.user.firstName + ' ' + alertData.user.surName + ' sent an alert'
        },
        data: {
            type: 'alert',
            id: alertData.id,
            alert: JSON.stringify(alertData.toJSON()),
            message: alertData.user.firstName + ' ' + alertData.user.surName + ' sent an alert',
        },
        // Apple specific settings
        apns: {
            headers: {
                'apns-priority': '10',
            },
            payload: {
                aps: {
                    sound: 'default',
                }
            },
        },
        android: {
            priority: 'high',
            notification: {
                sound: 'default',
            }
        },
        tokens: tokens,
    };
    console.log(tokens.join(","));
    if (tokens.length > 0) {
        admin.messaging().sendMulticast(message)
            .then((response) => {
            if (response.failureCount > 0) {
                response.responses.forEach((resp, idx) => {
                    const failedTokens = [];
                    if (!resp.success) {
                        console.log(resp.error);
                        failedTokens.push(tokens[idx]);
                    }
                    console.log('List of tokens that caused failures: ' + failedTokens);
                });
            }
            console.log('Successfully sent message:', response);
            res.json({
                alert: alert
            });
        }).catch((error) => {
            console.log('Error sending message:', error);
            res.json({
                error: error
            });
        });
    }
    else {
        return res.json({
            alert: alert
        });
    }
});
//cancel notification
exports.cancelNotification = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    try {
        yield Alert_1.Alert.findByIdAndUpdate(req.body.id, {
            status: 'cancelled'
        }).exec();
        var alert = yield Alert_1.Alert.findOne({
            _id: req.body.id
        })
            .populate('user')
            .exec();
        alert = alert.toJSON();
        alert.type = 'cancelled';
        var cancelledAlert = new Alert_1.Alert({
            userId: alert.userId,
            location: alert.location,
            contacts: alert.contacts,
            type: 'cancelled'
        });
        yield cancelledAlert.save();
        let tokens = [];
        for (var i = 0; i < alert.contacts.length; i++) {
            var contact = alert.contacts[i];
            var user = yield User_1.User.findOne({
                email: contact.email
            }).exec();
            if (user && user.devices) {
                for (var j = 0; j < user.devices.length; j++) {
                    tokens.push(user.devices[j].fcm_token);
                }
            }
        }
        const message = {
            notification: {
                title: 'PREVENTION SEATBELT MEDIC',
                body: "An alert sent to you at by " +
                    alert.user.firstName + " " + alert.user.surName + " was sent by mistake. Please ignore it.",
            },
            data: {
                type: 'Cancel alert',
                id: alert.id + "_cancelled",
                alert: JSON.stringify(alert),
                message: "An alert sent to you at by " +
                    alert.user.firstName + " " + alert.user.surName + " was sent by mistake. Please ignore it.",
                click_action: 'FLUTTER_NOTIFICATION_CLICK'
            },
            apns: {
                headers: {
                    'apns-priority': '10',
                },
                payload: {
                    aps: {
                        sound: 'default',
                    }
                },
            },
            android: {
                priority: 'high',
                notification: {
                    sound: 'default',
                }
            },
            tokens: tokens,
        };
        console.log(tokens.join(","));
        admin.messaging().sendMulticast(message)
            .then((response) => {
            if (response.failureCount > 0) {
                response.responses.forEach((resp, idx) => {
                    const failedTokens = [];
                    if (!resp.success) {
                        console.log(resp.error);
                        failedTokens.push(tokens[idx]);
                    }
                    console.log('List of tokens that caused failures: ' + failedTokens);
                });
            }
            console.log('Successfully sent message:', response);
        }).catch((error) => {
            console.log('Error sending message:', error);
        });
        res.json({ success: true });
    }
    catch (err) {
        res.json({ error: err });
    }
});
/**
 * POST /account/profile
 * Update profile information.
 */
exports.postUpdateProfile = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    //check("email", "Please enter a valid email address.").isEmail();
    // eslint-disable-next-line @typescript-eslint/camelcase
    express_validator_1.sanitize("email").normalizeEmail({ gmail_remove_dots: false });
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        res.json({ "errors": errors });
        return;
    }
    if (req.body.email) {
        var existingUser = yield User_1.User.findOne({
            email: req.body.email,
            _id: {
                $ne: req.user
            }
        });
        if (existingUser) {
            res.json({ error: "Account with that email already exists." });
            return;
        }
    }
    if (req.body.avatar) {
        var img = req.body.avatar;
        var realFile = Buffer.from(img, "base64");
        var lowerCase = img.toLowerCase();
        var extension = undefined;
        if (lowerCase.indexOf("png") !== -1)
            extension = "png";
        else if (lowerCase.indexOf("jpg") !== -1 || lowerCase.indexOf("jpeg") !== -1)
            extension = "jpg";
        var name = (new Date()).toISOString() + "." + extension;
        req.body.avatar = "images/" + name;
        yield fs_1.default.writeFile("./dist/public/images/" + name, realFile, function (err) {
            if (!err) {
                req.body.avatar = name;
            }
        });
    }
    User_1.User.findByIdAndUpdate(req.user._id, req.body, { new: true }, (err, user) => {
        if (err) {
            res.json({ error: err });
        }
        else {
            res.json({ user: user });
        }
    }).exec();
});
//postTermAndCondittion
exports.postTermAndCondittion = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        res.json({ "errors": errors });
        return;
    }
    User_1.User.findByIdAndUpdate(req.user._id, {
        termsAccepted: new Date().toISOString()
    }, { new: true }, (err, user) => {
        if (err) {
            res.json({ error: err });
        }
        else {
            res.json({ success: true, user: user });
        }
    });
});
/**
 * POST /account/password
 * Update current password.
 */
exports.postUpdatePassword = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    express_validator_1.check("password", "Password must be at least 4 characters long").isLength({ min: 4 });
    express_validator_1.check("confirmPassword", "Passwords do not match").equals(req.body.password);
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        res.json({ "error": errors });
    }
    // await User.find({email: req.body.email, token: req.body.token}, async(err, user: UserDocument) => {
    //     if (err) { return next(err); }
    //     user.password = req.body.password;
    //     await user.save((err: WriteError) => {
    //         if (err) { 
    //             res.json({error: err});
    //         }
    //         res.json({ success: "Password has been changed." });
    //     });
    // }).exec();
    const user = yield User_1.User.findOne({ email: req.body.email, passwordResetToken: req.body.token }).exec();
    if (user) {
        user.password = req.body.password;
        yield user.save((err) => {
            if (err) {
                res.json({ error: err });
            }
            res.json({ success: "Password has been changed." });
        });
    }
    else {
        return res.send({ error: 'error' });
    }
});
/**
 * POST /account/delete
 * Delete user account.
 */
exports.postDeleteAccount = (req, res, next) => {
    User_1.User.remove({ _id: req.user._id }, (err) => {
        if (err) {
            return next(err);
        }
        req.logout();
        req.flash("info", { msg: "Your account has been deleted." });
        res.redirect("/");
    });
};
/**
 * GET /account/unlink/:provider
 * Unlink OAuth provider.
 */
exports.getOauthUnlink = (req, res, next) => {
    const provider = req.params.provider;
    User_1.User.findById(req.user._id, (err, user) => {
        if (err) {
            return next(err);
        }
        user[provider] = undefined;
        user.tokens = user.tokens.filter((token) => token.kind !== provider);
        user.save((err) => {
            if (err) {
                return next(err);
            }
            req.flash("info", { msg: `${provider} account has been unlinked.` });
            res.redirect("/account");
        });
    });
};
/**
 * GET /reset/:token
 * Reset Password page.
 */
exports.getReset = (req, res, next) => {
    if (req.isAuthenticated()) {
        return res.redirect("/");
    }
    User_1.User
        .findOne({ passwordResetToken: req.params.token })
        .where("passwordResetExpires").gt(Date.now())
        .exec((err, user) => {
        if (err) {
            return next(err);
        }
        if (!user) {
            req.flash("errors", { msg: "Password reset token is invalid or has expired." });
            return res.redirect("/forgot");
        }
        res.render("account/reset", {
            title: "Password Reset"
        });
    });
};
/**
 * GET /validateToken/:token
 * Process the reset password request.
 */
exports.validateToken = (req, res, next) => {
    User_1.User
        .findOne({ passwordResetToken: req.params.token })
        //.where("passwordResetExpires").gt(Date.now())
        .exec((err, user) => {
        if (err) {
            return res.json({
                error: "An error ocurred"
            });
        }
        if (!user) {
            return res.json({ error: "Password reset token is invalid or has expired." });
        }
        return res.json({ success: true, user: user });
    });
};
/**
 * GET /validateCode/:code
 * Process the reset password request.
 */
exports.validateCode = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    PurchaseCode_1.PurchaseCode.findOne({
        purchaseCode: req.params.code,
        is_claimed: false
    })
        //.where("passwordResetExpires").gt(Date.now())
        .exec((err, code) => __awaiter(this, void 0, void 0, function* () {
        if (err) {
            res.json({
                error: "An error ocurred"
            });
            return;
        }
        if (!code) {
            res.json({ error: "Purchase code is invalid." });
            return;
        }
        yield PurchaseCode_1.PurchaseCode.findByIdAndUpdate(code._id, {
            is_claimed: true
        });
        var dt = new Date().toISOString();
        let user = yield User_1.User.findByIdAndUpdate(req.user._id, {
            purchaseCodeValidated: dt,
            purchaseCode: code.purchaseCode
        }, { new: true }).exec();
        res.json({ success: true, user: user });
    }));
});
exports.addDevice = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    // const user = User.load({criteria: {_id:req.user.id}, select: 'first_name last_name _id devices'});
    const user = yield User_1.User.findOne({ _id: req.user._id })
        .select('devices')
        .exec();
    if (user) {
        let data = _.find(user.devices, (device) => {
            return device.fcm_token == req.body.fcm_token;
        });
        if (!data) {
            user.devices.push({
                fcm_token: req.body.fcm_token,
            });
            try {
                user.save();
                res.json(user);
            }
            catch (err) {
                res.json({
                    errors: err
                });
            }
        }
        else {
            res.json({
                "error": "Device already registered"
            });
        }
    }
});
/**
 * POST /reset/:token
 * Process the reset password request.
 */
exports.postReset = (req, res, next) => {
    express_validator_1.check("password", "Password must be at least 4 characters long.").isLength({ min: 4 });
    express_validator_1.check("confirm", "Passwords do not match.").equals(req.body.password);
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        req.flash("errors", errors.array());
        return res.redirect("back");
    }
    async_1.default.waterfall([
        function resetPassword(done) {
            User_1.User
                .findOne({ passwordResetToken: req.params.token })
                .where("passwordResetExpires").gt(Date.now())
                .exec((err, user) => {
                if (err) {
                    return next(err);
                }
                if (!user) {
                    req.flash("errors", { msg: "Password reset token is invalid or has expired." });
                    return res.redirect("back");
                }
                user.password = req.body.password;
                user.passwordResetToken = undefined;
                user.passwordResetExpires = undefined;
                user.save((err) => {
                    if (err) {
                        return next(err);
                    }
                    req.logIn(user, (err) => {
                        done(err, user);
                    });
                });
            });
        },
        function sendResetPasswordEmail(user, done) {
            const transporter = nodemailer_1.default.createTransport({
                host: 'smtp.seatbeltmedic.com',
                port: 587,
                auth: {
                    user: 'prevention@seatbeltmedic.com',
                    pass: 'PrevSBM2019'
                },
                ignoreTLS: true,
                secure: false
            });
            // const transporter = nodemailer.createTransport({
            //     service: "SendGrid",
            //     auth: {
            //         user: process.env.SENDGRID_USER,
            //         pass: process.env.SENDGRID_PASSWORD
            //     }
            // });
            const mailOptions = {
                // to: user.email,
                from: "prevention@seatbeltmedic.com",
                subject: "Your password has been changed",
            };
            transporter.sendMail(mailOptions, (err) => {
                req.flash("success", { msg: "Success! Your password has been changed." });
                done(err);
            });
        }
    ], (err) => {
        if (err) {
            return next(err);
        }
        res.redirect("/");
    });
};
/**
 * GET /forgot
 * Forgot Password page.
 */
exports.getForgot = (req, res) => {
    if (req.isAuthenticated()) {
        return res.redirect("/");
    }
    res.render("account/forgot", {
        title: "Forgot Password"
    });
};
exports.getRandomInt = (min, max) => {
    min = Math.ceil(min);
    max = Math.floor(max);
    return Math.floor(Math.random() * (max - min)) + min; //The maximum is exclusive and the minimum is inclusive
};
/**
 * POST /forgot
 * Create a random token, then the send user an email with a reset link.
 */
exports.postForgot = (req, res, next) => {
    express_validator_1.check("email", "Please enter a valid email address.").isEmail();
    // eslint-disable-next-line @typescript-eslint/camelcase
    express_validator_1.sanitize("email").normalizeEmail({ gmail_remove_dots: false });
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        // req.flash("errors", errors.array());
        // return res.redirect("/forgot");
        return res.json({ error: errors });
    }
    var _this = this;
    async_1.default.waterfall([
        function createRandomToken(done) {
            // crypto.randomBytes(16, (err, buf) => {
            //     const token = buf.toString("hex");
            //     done(err, token);
            // });
            done(null, exports.getRandomInt(100000, 999999));
        },
        function setRandomToken(token, done) {
            User_1.User.findOne({ email: req.body.email }, (err, user) => {
                if (err) {
                    return done(err);
                }
                if (!user) {
                    // req.flash("errors", { msg: "Account with that email address does not exist." });
                    // return res.redirect("/forgot");
                    return res.json({ error: "Account with that email address does not exist." });
                }
                user.passwordResetToken = token;
                user.passwordResetExpires = Date.now() + 3600000; // 1 hour
                user.save((err) => {
                    done(err, token, user);
                });
            });
        },
        // async function sendEmail(req: Request, res: Response){
        //     const transporter = nodemailer.createTransport({
        //         host: 'smtp.seatbeltmedic.com',
        //         port: 587,
        //         auth: {
        //            user: 'prevention@seatbeltmedic.com',
        //            pass: 'PrevSBM2019'
        //         },
        //         ignoreTLS: true,
        //         secure: false
        //     });
        //     const email = new Email({
        //         message: {
        //           from: 'prevention@seatbeltmedic.com'
        //         },
        //         // uncomment below to send emails in development/test env:
        //         // send: true
        //         transport: transporter,
        //         views: {
        //             options: {
        //               extension: 'ejs' // <---- HERE
        //             }
        //           }
        //       });
        //       let emailStr = await email.render('resetPassword/reset_password', {
        //           user: req.user
        //       });
        //       const mailOptions = {
        //         to: req.body.email,
        //         from: "prevention@seatbeltmedic.com",
        //         subject: "Reset Password",
        //         html: emailStr
        //         // text: `Hello,\n\nThis is a confirmation that the password for your account ${user.email} has just been changed.\n`
        //     };
        //     transporter.sendMail(mailOptions, (err) => {
        //         console.log(err)
        //         console.log('sent')
        //     });
        // }
        function sendForgotPasswordEmail(token, user, done) {
            return __awaiter(this, void 0, void 0, function* () {
                const transporter = nodemailer_1.default.createTransport({
                    host: 'smtp.seatbeltmedic.com',
                    port: 587,
                    auth: {
                        user: 'prevention@seatbeltmedic.com',
                        pass: 'PrevSBM2019'
                    },
                    ignoreTLS: true,
                    secure: false
                });
                const email = new email_templates_1.default({
                    message: {
                        from: 'prevention@seatbeltmedic.com'
                    },
                    // uncomment below to send emails in development/test env:
                    // send: true
                    transport: transporter,
                    views: {
                        options: {
                            extension: 'ejs' // <---- HERE
                        }
                    }
                });
                let emailStr = yield email.render('resetPassword/reset_password', {
                    user: user
                });
                // const transporter = nodemailer.createTransport({
                //     service: "SendGrid",
                //     auth: {
                //         user: process.env.SENDGRID_USER,
                //         pass: process.env.SENDGRID_PASSWORD
                //     }
                // });
                const mailOptions = {
                    to: user.email,
                    from: "prevention@seatbeltmedic.com",
                    subject: "Reset your password ",
                    //         text: `You are receiving this email because you (or someone else) have requested the reset of the password for your account.\n\n
                    //   Please click on the following link, or paste this into your browser to complete the process:\n\n
                    //   http://${req.headers.host}/reset/${token}\n\n
                    //   If you did not request this, please ignore this email and your password will remain unchanged.\n`
                    html: emailStr
                };
                transporter.sendMail(mailOptions, (err) => {
                    // req.flash("info", { msg: `An e-mail has been sent to ${user.email} with further instructions.` });
                    done(err);
                });
            });
        }
    ], (err) => {
        if (err) {
            return next(err);
        }
        // res.redirect("/forgot");
        return res.json({ success: true });
    });
};
exports.viewProfile = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    var user = yield User_1.User.findById(req.query.user_id).exec();
    var obj = user.toJSON();
    obj.age = moment_1.default().diff(obj.dob, 'years');
    const invites = yield Invite_1.Invite.find({
        userId: req.query.user_id,
        status: 'accepted'
    })
        //.populate('user')
        .populate('contact')
        .exec();
    res.render("account/pdf", {
        user: obj,
        invites: invites
    });
});
exports.downloadPDF = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    const browser = yield puppeteer_1.default.launch({ headless: true });
    const page = yield browser.newPage();
    yield page.goto("http://localhost:3000/account/viewProfile?user_id=" + req.query.user_id, { waitUntil: "networkidle2" });
    var user = yield User_1.User.findById(req.query.user_id).exec();
    const pdf = yield page.pdf({ path: "hn.pdf", format: user.country == 'North America' ? 'Letter' : "A4" });
    yield browser.close();
    res.set({ "Content-Type": "application/pdf", "Content-Length": pdf.length });
    res.send(pdf);
});
// const calculateAge = (birthday:any) => { 
//     console.log(birthday)
//     var ageDifMs = Date.now() - birthday.getTime();
//     var ageDate = new Date(ageDifMs); 
//     var age= Math.abs(ageDate.getUTCFullYear() - 1970);
//     return age;
// }
//# sourceMappingURL=user.js.map