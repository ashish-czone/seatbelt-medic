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
const express_validator_1 = require("express-validator");
require("../config/passport");
const jwt = __importStar(require("jsonwebtoken"));
const secrets_1 = require("../util/secrets");
const fs_1 = __importDefault(require("fs"));
const puppeteer_1 = __importDefault(require("puppeteer"));
const _ = require('lodash');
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
        req.logIn(user, (err) => {
            if (err) {
                return next(err);
            }
            //req.flash("success", { msg: "Success! You are logged in." });
            //res.redirect(req.session.returnTo || "/");
            const token = jwt.sign({ email: req.body.email, scope: req.body.scope }, secrets_1.JWT_SECRET);
            res.status(200).send({ user: user, token: token });
        });
    })(req, res, next);
};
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
    req.body.purchaseCode = exports.getRandomInt(100000, 999999);
    const user = new User_1.User(req.body);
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
        yield fs_1.default.writeFile("./src/public/images/" + name, realFile, function (err) {
            if (!err) {
                req.body.avatar = name;
            }
        });
    }
    User_1.User.findByIdAndUpdate(req.user._id, req.body, (err, user) => {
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
    }, (err, user) => {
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
exports.postUpdatePassword = (req, res, next) => {
    express_validator_1.check("password", "Password must be at least 4 characters long").isLength({ min: 4 });
    express_validator_1.check("confirmPassword", "Passwords do not match").equals(req.body.password);
    const errors = express_validator_1.validationResult(req);
    if (!errors.isEmpty()) {
        res.json({ "error": errors });
    }
    User_1.User.findById(req.user.id, (err, user) => {
        if (err) {
            return next(err);
        }
        user.password = req.body.password;
        user.save((err) => {
            if (err) {
                res.json({ error: err });
            }
            res.json({ success: "Password has been changed." });
        });
    });
};
/**
 * POST /account/delete
 * Delete user account.
 */
exports.postDeleteAccount = (req, res, next) => {
    User_1.User.remove({ _id: req.user.id }, (err) => {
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
    User_1.User.findById(req.user.id, (err, user) => {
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
            res.json({
                error: "An error ocurred"
            });
        }
        if (!user) {
            res.json({ error: "Password reset token is invalid or has expired." });
        }
        res.json({ success: true, user: user });
    });
};
/**
 * GET /validateCode/:code
 * Process the reset password request.
 */
exports.validateCode = (req, res, next) => {
    User_1.User.findOne({
        purchaseCode: parseInt(req.params.code),
        _id: req.user._id
    })
        //.where("passwordResetExpires").gt(Date.now())
        .exec((err, user) => {
        if (err) {
            res.json({
                error: "An error ocurred"
            });
            return;
        }
        if (!user) {
            res.json({ error: "Purchase code is invalid." });
            return;
        }
        var dt = new Date().toISOString();
        User_1.User.findByIdAndUpdate(user._id, {
            purchaseCodeValidated: dt
        }).exec();
        res.json({ success: true, user: user });
    });
};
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
    express_validator_1.check("confirm", "Passwords must match.").equals(req.body.password);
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
                service: "SendGrid",
                auth: {
                    user: process.env.SENDGRID_USER,
                    pass: process.env.SENDGRID_PASSWORD
                }
            });
            const mailOptions = {
                // to: user.email,
                from: "express-ts@starter.com",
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
        function sendForgotPasswordEmail(token, user, done) {
            const transporter = nodemailer_1.default.createTransport({
                service: "SendGrid",
                auth: {
                    user: process.env.SENDGRID_USER,
                    pass: process.env.SENDGRID_PASSWORD
                }
            });
            const mailOptions = {
                to: user.email,
                from: "hackathon@starter.com",
                subject: "Reset your password on Hackathon Starter",
                text: `You are receiving this email because you (or someone else) have requested the reset of the password for your account.\n\n
          Please click on the following link, or paste this into your browser to complete the process:\n\n
          http://${req.headers.host}/reset/${token}\n\n
          If you did not request this, please ignore this email and your password will remain unchanged.\n`
            };
            transporter.sendMail(mailOptions, (err) => {
                // req.flash("info", { msg: `An e-mail has been sent to ${user.email} with further instructions.` });
                done(err);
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
    // var obj = user.toJSON();
    // obj.age = calculateAge(moment(obj.dob))
    res.render("account/pdf", {
        user: user.toJSON()
    });
});
exports.downloadPDF = (req, res, next) => __awaiter(this, void 0, void 0, function* () {
    const browser = yield puppeteer_1.default.launch({ headless: true });
    const page = yield browser.newPage();
    yield page.goto("http://localhost:3000/account/viewProfile?user_id=" + req.user.id, { waitUntil: "networkidle2" });
    const pdf = yield page.pdf({ path: "hn.pdf", format: "A4" });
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