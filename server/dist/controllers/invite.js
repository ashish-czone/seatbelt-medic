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
const crud_1 = require("./crud");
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
                user: req.body
            });
            const mailOptions = {
                to: 'shahid.ahmad@czonetechnologies.com',
                from: "express-ts@starter.com",
                subject: "Your password has been changed",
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
        this.router.post("/invite", (req, res) => __awaiter(this, void 0, void 0, function* () {
            req.body.status = 'Pending';
            const Invite = new this._model(req.body);
            try {
                const inviteResponse = yield Invite.save();
                res.json({ invite: inviteResponse });
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        this.router.get("/invite", (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                const invitesReceived = yield this._model.find({ status: 'accepted' })
                    .populate('user')
                    .exec();
                const acceptedPending = yield this._model.find({ status: 'Pending' })
                    .populate('user')
                    .exec();
                const acceptedInvites = yield this._model.find({ status: 'Invites' })
                    .populate('user')
                    .exec();
                res.json({ invites_received: invitesReceived, accepted_pending: acceptedPending, accepted_invites: acceptedInvites });
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        this.router.get("/emergencysendalert", (req, res) => __awaiter(this, void 0, void 0, function* () {
            var admin = require('firebase-admin');
            var serviceAccount = require('./google-services.json');
            admin.initializeApp({
                credential: admin.credential.cert(serviceAccount),
                databaseURL: 'https://nimnim-6f18d.firebaseio.com'
            });
            // Create a list containing up to 100 registration tokens.
            // These registration tokens come from the client FCM SDKs.
            const registrationTokens = [
                'YOUR_REGISTRATION_TOKEN_1',
                // …
                'YOUR_REGISTRATION_TOKEN_N',
            ];
            const message = {
                notification: {
                    title: 'Notification',
                    body: req.body
                },
                tokens: registrationTokens,
            };
            admin.messaging().sendMulticast(message)
                .then((res) => {
                res.send({ "notification": "messages were sent successfully" });
            });
            // res.send('messages were sent successfully')
        }));
        this.router.delete("/invite", (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                const document = yield this._model
                    .findByIdAndDelete(req.body.id)
                    .exec();
                res.json({ success: true });
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        super.intializeRoutes();
    }
}
exports.default = InviteController;
//# sourceMappingURL=invite.js.map