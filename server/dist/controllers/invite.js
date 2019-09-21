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
Object.defineProperty(exports, "__esModule", { value: true });
const Invite_1 = require("../models/Invite");
require("../config/passport");
const passport_1 = __importDefault(require("passport"));
const crud_1 = require("./crud");
const express_validator_1 = require("express-validator");
const nodemailer_1 = __importDefault(require("nodemailer"));
const email_templates_1 = __importDefault(require("email-templates"));
//Status-> user1 sends invitation to user2
//userId (senderID), status (pending)
//user2 accepts the invitation
//status = accepted
//user2 rejects the invitation
//status = rejected
//user1 cancels the invitation
//delete the invitation
class InviteController extends crud_1.Crud {
    constructor(app) {
        super(Invite_1.Invite, "invite");
    }
    sendEmail(req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            const transporter = nodemailer_1.default.createTransport({
                service: "SendGrid",
                auth: {
                    user: process.env.SENDGRID_USER,
                    pass: process.env.SENDGRID_PASSWORD
                }
            });
            const email = new email_templates_1.default({
                message: {
                    from: 'niftylettuce@gmail.com'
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
            let emailStr = yield email.render('invite/html', {
                user: req.user,
                invite: req.body
            });
            const mailOptions = {
                to: req.body.email,
                from: "express-ts@starter.com",
                subject: "Invited For Emergency Contact",
                html: emailStr
                // text: `Hello,\n\nThis is a confirmation that the password for your account ${user.email} has just been changed.\n`
            };
            transporter.sendMail(mailOptions, (err) => {
                console.log(err);
                console.log('sent');
            });
        });
    }
    intializeRoutes() {
        this.router.get("/sendMail", (req, res) => __awaiter(this, void 0, void 0, function* () {
            this.sendEmail(req, res);
            return res.json({ success: true });
        }));
        this.router.post("/invite", passport_1.default.authenticate("jwt", { session: false }), (req, res) => __awaiter(this, void 0, void 0, function* () {
            express_validator_1.check("email", "Email is not valid").isEmail();
            const errors = express_validator_1.validationResult(req);
            if (!errors.isEmpty()) {
                return res.json(errors);
            }
            req.body.status = 'pending';
            const Invite = new this._model(req.body);
            try {
                const inviteResponse = yield Invite.save();
                this.sendEmail(req, res);
                res.json({ invite: inviteResponse });
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        this.router.get("/inviteaccept/:inviteId", (req, res) => {
            Invite_1.Invite.findOne({
                _id: req.params.inviteId
            })
                .exec((err, invite) => __awaiter(this, void 0, void 0, function* () {
                if (err) {
                    res.json({
                        error: "An error ocurred"
                    });
                    return;
                }
                if (!invite) {
                    res.json({ error: "this invite no longer exists" });
                    return;
                }
                yield Invite_1.Invite.findByIdAndUpdate(invite._id, {
                    status: 'accepted'
                }).exec();
                res.json({ success: true, invite: invite });
            }));
        });
        this.router.get("/invite", passport_1.default.authenticate("jwt", { session: false }), (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                const invites1 = yield this._model.find({
                    userId: req.user._id,
                    status: 'accepted'
                })
                    .populate('user')
                    .exec();
                const invites2 = yield this._model.find({
                    userId: req.user._id,
                    status: 'pending'
                })
                    .populate('user')
                    .exec();
                const invites3 = yield this._model.find({
                    email: req.user.email,
                    status: 'pending'
                })
                    .populate('user')
                    .exec();
                res.json({
                    invites1: invites1,
                    invites2: invites2,
                    invites3: invites3
                });
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        // this.router.get("/emergencysendalert", async (req: Request, res: Response) => {
        //     var admin = require('firebase-admin');
        //     var serviceAccount = require('./google-services.json');
        //     admin.initializeApp({
        //         credential: admin.credential.cert(serviceAccount),
        //         databaseURL: 'https://nimnim-6f18d.firebaseio.com'
        //     });
        //     // Create a list containing up to 100 registration tokens.
        //     // These registration tokens come from the client FCM SDKs.
        //     const registrationTokens = [
        //         'YOUR_REGISTRATION_TOKEN_1',
        //         // …
        //         'YOUR_REGISTRATION_TOKEN_N',
        //     ];
        //     const message = {
        //         notification: {
        //             title: 'Notification',
        //             body: req.body
        //         },
        //         tokens: registrationTokens,
        //     }
        //     admin.messaging().sendMulticast(message)
        //         .then((res:any) => {
        //             res.send({ "notification": "messages were sent successfully" });
        //         });
        //     // res.send('messages were sent successfully')
        // });
        this.router.delete("/invite/:inviteId", (req, res) => __awaiter(this, void 0, void 0, function* () {
            Invite_1.Invite.findOne({
                _id: req.params.inviteId
            })
                //.where("passwordResetExpires").gt(Date.now())
                .exec((err, invite) => __awaiter(this, void 0, void 0, function* () {
                if (err) {
                    res.json({
                        error: "An error ocurred"
                    });
                    return;
                }
                if (!invite) {
                    res.json({ error: "item not delete" });
                    return;
                }
                yield Invite_1.Invite.findByIdAndDelete(invite._id).exec();
                res.json({ success: true });
            }));
        }));
        super.intializeRoutes();
    }
}
exports.default = InviteController;
//alertSenttimeStamp
// export const alertSenttimeStamp = async(req: Request, res: Response, next: NextFunction) => {
//     const errors = validationResult(req);
//     if (!errors.isEmpty()) {
//         res.json({"errors": errors});
//         return;
//     }
//     Invite.findByIdAndUpdate(req., {
//         alertTimeStamp: new Date().toISOString()
//     }, (err, user: InviteDocument) => {
//         if(err){
//             res.json({error: err});
//         }else{
//             res.json({success: true,user:user});
//         }
//     });
// };
//# sourceMappingURL=invite.js.map