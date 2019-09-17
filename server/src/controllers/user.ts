import async from "async";
import crypto from "crypto";
import nodemailer from "nodemailer";
import passport from "passport";
import { User, UserDocument, AuthToken } from "../models/User";
import { Request, Response, NextFunction, json } from "express";
import { IVerifyOptions } from "passport-local";
import { WriteError } from "mongodb";
import { check, sanitize, validationResult } from "express-validator";
import "../config/passport";
import * as jwt from "jsonwebtoken";
import { JWT_SECRET } from "../util/secrets";
import fs from "fs";
import puppeteer from "puppeteer";
/**
 * GET /login
 * Login page.
 */
export const getLogin = (req: Request, res: Response) => {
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
export const postLogin = (req: Request, res: Response, next: NextFunction) => {
    //check("email", "Email is not valid").isEmail();
    check("password", "Password cannot be blank").isLength({min: 1});
    // eslint-disable-next-line @typescript-eslint/camelcase
    //sanitize("email").normalizeEmail({ gmail_remove_dots: false });

    const errors = validationResult(req);

    if (!errors.isEmpty()) {
        // req.flash("errors", errors.array());
        // return res.redirect("/login");
        return res.json(errors);
    }

    passport.authenticate("local", (err: Error, user: UserDocument, info: IVerifyOptions) => {
        if (err) { return next(err); }
        if (!user) {
            // req.flash("errors", {msg: info.message});
            // return res.redirect("/login");
            return res.json({error: info.message});
        }
        req.logIn(user, (err) => {
            if (err) { return next(err); }
            //req.flash("success", { msg: "Success! You are logged in." });
            //res.redirect(req.session.returnTo || "/");
            const token = jwt.sign({ email: req.body.email, scope : req.body.scope }, JWT_SECRET);
            res.status(200).send({ user: user, token: token });
        });
    })(req, res, next);
};

/**
 * GET /logout
 * Log out.
 */
export const logout = (req: Request, res: Response) => {
    req.logout();
    res.json({success: true});
};

/**
 * GET /signup
 * Signup page.
 */
export const getSignup = (req: Request, res: Response) => {
    if (req.user) {
        return res.redirect("/");
    }
    res.render("account/signup", {
        title: "Create Account"
    });
};

export const termAndCondition= (req: Request, res: Response, next: NextFunction) => {

    const errors = validationResult(req);

    if (!errors.isEmpty()) {
        res.json({"errors": errors});
        return;
    }
    
    User.findByIdAndUpdate(req.user._id, req.body, (err, user: UserDocument) => {
        if(err){
            res.json({error: err});
        }else{
            res.json({success: true});
        }
    });
};

/**
 * POST /signup
 * Create a new local account.
 */
export const postSignup = (req: Request, res: Response, next: NextFunction) => {
    //check("email", "Email is not valid").isEmail();
    check("password", "Password must be at least 4 characters long").isLength({ min: 4 });
    check("confirmPassword", "Passwords do not match").equals(req.body.password);
    // // eslint-disable-next-line @typescript-eslint/camelcase
    //sanitize("email").normalizeEmail({ gmail_remove_dots: false });
    const errors = validationResult(req);

    if (!errors.isEmpty()) {
        return res.json(errors);        
    }
    req.body.purchaseCode = getRandomInt(100000, 999999);
    const user = new User(req.body);

    User.findOne({ email: req.body.email }, (err, existingUser) => {
        if (err) { return next(err); }
        if (existingUser) {
            res.json({ error: "Account with that email already exists." });
            return;
        }
        
        user.save((err) => {
            if (err) { return next(err); }
            const token = jwt.sign({email: req.body.email }, JWT_SECRET);
            res.status(200).send({ user: user , token: token });           
        });
    });
};


/**
 * POST /account/profile
 * Update profile information.
 */
export const postUpdateProfile = async(req: Request, res: Response, next: NextFunction) => {
    //check("email", "Please enter a valid email address.").isEmail();
    // eslint-disable-next-line @typescript-eslint/camelcase
    sanitize("email").normalizeEmail({ gmail_remove_dots: false });

    const errors = validationResult(req);

    if (!errors.isEmpty()) {
        res.json({"errors": errors});
        return;
    }

    if(req.body.avatar){
        var img = req.body.avatar;
        var realFile = Buffer.from(img,"base64");
        var lowerCase = img.toLowerCase();
        var extension = undefined;
        if (lowerCase.indexOf("png") !== -1) extension = "png";
        else if (lowerCase.indexOf("jpg") !== -1 || lowerCase.indexOf("jpeg") !== -1)
            extension = "jpg";
        var name = (new Date()).toISOString()+"."+extension;
        req.body.avatar = "images/"+name;
        await fs.writeFile("./src/public/images/"+name, realFile, function(err: any) {
            if(!err){
                req.body.avatar = name;
            }
        });
    }
    
    User.findByIdAndUpdate(req.user._id, req.body, (err, user: UserDocument) => {
        if(err){
            res.json({error: err});
        }else{
            res.json({user:user});
        }
    }).exec();
    
};

//postTermAndCondittion


export const postTermAndCondittion = async(req: Request, res: Response, next: NextFunction) => {
    
    const errors = validationResult(req);

    if (!errors.isEmpty()) {
        res.json({"errors": errors});
        return;
    }

    
    

    User.findByIdAndUpdate(req.user._id, {
        termsAccepted: new Date().toISOString()
    }, (err, user: UserDocument) => {
        if(err){
            res.json({error: err});
        }else{
            res.json({success: true,user:user});
        }
    });
    
};



/**
 * POST /account/password
 * Update current password.
 */
export const postUpdatePassword = (req: Request, res: Response, next: NextFunction) => {
    check("password", "Password must be at least 4 characters long").isLength({ min: 4 });
    check("confirmPassword", "Passwords do not match").equals(req.body.password);

    const errors = validationResult(req);

    if (!errors.isEmpty()) {
        res.json({"error": errors});
    }

    User.findById(req.user.id, (err, user: UserDocument) => {
        if (err) { return next(err); }
        user.password = req.body.password;
        user.save((err: WriteError) => {
            if (err) { 
                res.json({error: err});
            }
            res.json({ success: "Password has been changed." });
        });
    });
};

/**
 * POST /account/delete
 * Delete user account.
 */
export const postDeleteAccount = (req: Request, res: Response, next: NextFunction) => {
    User.remove({ _id: req.user.id }, (err) => {
        if (err) { return next(err); }
        req.logout();
        req.flash("info", { msg: "Your account has been deleted." });
        res.redirect("/");
    });
};

/**
 * GET /account/unlink/:provider
 * Unlink OAuth provider.
 */
export const getOauthUnlink = (req: Request, res: Response, next: NextFunction) => {
    const provider = req.params.provider;
    User.findById(req.user.id, (err, user: any) => {
        if (err) { return next(err); }
        user[provider] = undefined;
        user.tokens = user.tokens.filter((token: AuthToken) => token.kind !== provider);
        user.save((err: WriteError) => {
            if (err) { return next(err); }
            req.flash("info", { msg: `${provider} account has been unlinked.` });
            res.redirect("/account");
        });
    });
};

/**
 * GET /reset/:token
 * Reset Password page.
 */
export const getReset = (req: Request, res: Response, next: NextFunction) => {
    if (req.isAuthenticated()) {
        return res.redirect("/");
    }
    User
        .findOne({ passwordResetToken: req.params.token })
        .where("passwordResetExpires").gt(Date.now())
        .exec((err, user) => {
            if (err) { return next(err); }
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
export const validateToken = (req: Request, res: Response, next: NextFunction) => {
    User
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
            res.json({success: true, user: user});
        });
};

/**
 * GET /validateCode/:code
 * Process the reset password request.
 */
export const validateCode = (req: Request, res: Response, next: NextFunction) => {
    User
    
        .findOne({ 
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
            User.findByIdAndUpdate(user._id, {
                purchaseCodeValidated: dt
            }).exec();
            res.json({success: true, user: user});
        });
};

/**
 * POST /reset/:token
 * Process the reset password request.
 */
export const postReset = (req: Request, res: Response, next: NextFunction) => {
    check("password", "Password must be at least 4 characters long.").isLength({ min: 4 });
    check("confirm", "Passwords must match.").equals(req.body.password);

    const errors = validationResult(req);

    if (!errors.isEmpty()) {
        req.flash("errors", errors.array());
        return res.redirect("back");
    }

    async.waterfall([
        function resetPassword(done: Function) {
            User
                .findOne({ passwordResetToken: req.params.token })
                .where("passwordResetExpires").gt(Date.now())
                .exec((err, user: any) => {
                    if (err) { return next(err); }
                    if (!user) {
                        req.flash("errors", { msg: "Password reset token is invalid or has expired." });
                        return res.redirect("back");
                    }
                    user.password = req.body.password;
                    user.passwordResetToken = undefined;
                    user.passwordResetExpires = undefined;
                    user.save((err: WriteError) => {
                        if (err) { return next(err); }
                        req.logIn(user, (err) => {
                            done(err, user);
                        });
                    });
                });
        },
        function sendResetPasswordEmail(user: UserDocument, done: Function) {
            const transporter = nodemailer.createTransport({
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
                // text: `Hello,\n\nThis is a confirmation that the password for your account ${user.email} has just been changed.\n`
            };
            transporter.sendMail(mailOptions, (err) => {
                req.flash("success", { msg: "Success! Your password has been changed." });
                done(err);
            });
        }
    ], (err) => {
        if (err) { return next(err); }
        res.redirect("/");
    });
};

/**
 * GET /forgot
 * Forgot Password page.
 */
export const getForgot = (req: Request, res: Response) => {
    if (req.isAuthenticated()) {
        return res.redirect("/");
    }
    res.render("account/forgot", {
        title: "Forgot Password"
    });
};

export const getRandomInt = (min: number, max: number): any => {
    min = Math.ceil(min);
    max = Math.floor(max);
    return Math.floor(Math.random() * (max - min)) + min; //The maximum is exclusive and the minimum is inclusive
};

/**
 * POST /forgot
 * Create a random token, then the send user an email with a reset link.
 */
export const postForgot = (req: Request, res: Response, next: NextFunction) => {
    check("email", "Please enter a valid email address.").isEmail();
    // eslint-disable-next-line @typescript-eslint/camelcase
    sanitize("email").normalizeEmail({ gmail_remove_dots: false });

    const errors = validationResult(req);

    if (!errors.isEmpty()) {
        // req.flash("errors", errors.array());
        // return res.redirect("/forgot");
        return res.json({error: errors});
    }
    var _this = this;
    async.waterfall([
        function createRandomToken(done: Function) {
            // crypto.randomBytes(16, (err, buf) => {
            //     const token = buf.toString("hex");
            //     done(err, token);
            // });
            done(null, getRandomInt(100000, 999999));
        },
        function setRandomToken(token: AuthToken, done: Function) {
            User.findOne({ email: req.body.email }, (err, user: any) => {
                if (err) { return done(err); }
                if (!user) {
                    // req.flash("errors", { msg: "Account with that email address does not exist." });
                    // return res.redirect("/forgot");
                    return res.json({ error: "Account with that email address does not exist." });
                }
                user.passwordResetToken = token;
                user.passwordResetExpires = Date.now() + 3600000; // 1 hour
                user.save((err: WriteError) => {
                    done(err, token, user);
                });
            });
        },
        function sendForgotPasswordEmail(token: AuthToken, user: UserDocument, done: Function) {
            const transporter = nodemailer.createTransport({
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
        if (err) { return next(err); }
        // res.redirect("/forgot");
        return res.json({success: true});
    });

    
};

export const viewProfile = (req: Request, res: Response, next: NextFunction) => {
    res.render("account/pdf", {
        user: {
            email: "test@test.com"
        }
    });
};

export const downloadPDF = async(req: Request, res: Response, next: NextFunction) => {
    const browser = await puppeteer.launch({ headless: true });
    const page = await browser.newPage();
    await page.goto("http://localhost:3000/account/viewProfile", {waitUntil: "networkidle2"});
    const pdf = await page.pdf({path: "hn.pdf", format: "A4"});

    await browser.close();
    res.set({ "Content-Type": "application/pdf", "Content-Length": pdf.length });
    res.send(pdf);
};

/** Send Email For Invites Contacts
POST /invitesemail
**/
export const postInviteContact = (req: Request, res: Response, next: NextFunction) => {
    check("email", "Please enter a valid email address.").isEmail();
    // eslint-disable-next-line @typescript-eslint/camelcase
    sanitize("email").normalizeEmail({ gmail_remove_dots: false });

    const errors = validationResult(req);

    if (!errors.isEmpty()) {
        // req.flash("errors", errors.array());
        // return res.redirect("/forgot");
        return res.json({error: errors});
    }
    var _this = this;
    async.waterfall([
        function createRandomToken(done: Function) {
            // crypto.randomBytes(16, (err, buf) => {
            //     const token = buf.toString("hex");
            //     done(err, token);
            // });
            done(null, getRandomInt(100000, 999999));
        },
       
        function sendForgotPasswordEmail(token: AuthToken, user: UserDocument, done: Function) {
            const transporter = nodemailer.createTransport({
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
        if (err) { return next(err); }
        // res.redirect("/forgot");
        return res.json({success: true});
    });

    
};


