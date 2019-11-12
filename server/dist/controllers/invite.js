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
const User_1 = require("../models/User");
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
            let emailStr = yield email.render('invite/html', {
                user: req.user,
                invite: req.body
            });
            const mailOptions = {
                to: req.body.email,
                from: "prevention@seatbeltmedic.com",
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
            const invite = yield this._model.findOne({
                email: req.body.email,
                userId: req.user._id
            })
                .exec();
            if (!invite) {
                try {
                    const Invite = new this._model(req.body);
                    const inviteResponse = yield Invite.save();
                    this.sendEmail(req, res);
                    res.json({ invite: inviteResponse });
                }
                catch (err) {
                    return res.json({ error: err });
                }
            }
            else {
                return res.json({ success: true });
            }
        }));
        this.router.get("/inviteaccept/:inviteId", passport_1.default.authenticate("jwt", { session: false }), (req, res) => {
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
                const inviteUser = yield User_1.User.findById(invite.userId).exec();
                const user = new this._model({
                    userId: req.user._id,
                    email: inviteUser.email,
                    status: "accepted",
                    surName: inviteUser.surName,
                    mobileNumber: inviteUser.mobileNumber,
                    firstName: inviteUser.firstName,
                });
                yield user.save();
                res.json({ success: true, invite: invite });
            }));
        });
        this.router.get("/checkcurrentcontact", passport_1.default.authenticate("jwt", { session: false }), (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                const count = yield this._model.countDocuments({
                    status: 'accepted',
                    userId: req.user._id
                }).exec();
                return res.json({ contacts: count });
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        //5dc932d3a1de1031a9288f8c
        this.router.get("/invite", passport_1.default.authenticate("jwt", { session: false }), (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                const invites1 = yield this._model.find({
                    userId: req.user._id,
                    status: 'accepted'
                })
                    //.populate('user')
                    .populate('contact')
                    .exec();
                const invites2 = yield this._model.find({
                    userId: req.user._id,
                    status: 'pending'
                })
                    //.populate('user')
                    .populate('contact')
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
        this.router.delete("/invite/:inviteId", passport_1.default.authenticate("jwt", { session: false }), (req, res) => __awaiter(this, void 0, void 0, function* () {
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
                const user2 = yield User_1.User.findOne({ email: invite.email }).exec();
                if (user2 != null) {
                    const invite2 = yield Invite_1.Invite.findOne({
                        userId: user2._id,
                        email: req.user.email
                    }).exec();
                    yield Invite_1.Invite.findByIdAndDelete(invite2._id).exec();
                }
                const contactsCount = yield Invite_1.Invite.countDocuments({
                    userId: req.user._id,
                    status: 'accepted'
                })
                    .exec();
                return res.json({ success: true, contactsCount: contactsCount });
            }));
        }));
        super.intializeRoutes();
    }
}
exports.default = InviteController;
//# sourceMappingURL=invite.js.map