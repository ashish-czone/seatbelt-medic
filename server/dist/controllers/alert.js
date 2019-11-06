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
const Alert_1 = require("../models/Alert");
require("../config/passport");
const passport_1 = __importDefault(require("passport"));
const crud_1 = require("./crud");
var moment = require('moment');
const mongoose_1 = __importDefault(require("mongoose"));
//Status-> user1 sends invitation to user2
//userId (senderID), status (pending)
//user2 accepts the invitation
//status = accepted
//user2 rejects the invitation
//status = rejected
//user1 cancels the invitation
//delete the invitation
class AlertController extends crud_1.Crud {
    constructor(app) {
        super(Alert_1.Alert, "alert");
    }
    intializeRoutes() {
        this.router.get("/alerts", passport_1.default.authenticate("jwt", { session: false }), (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                mongoose_1.default.set('debug', true);
                var olderDate = moment().subtract(5, 'minutes').toDate();
                var alerts = yield this._model.find({
                    userId: req.user._id,
                    createdAt: {
                        $gt: olderDate
                    },
                    status: {
                        $ne: 'cancelled'
                    }
                })
                    .populate('user')
                    .populate('contact')
                    .sort({
                    createdAt: -1
                })
                    .exec();
                return res.json({
                    data: alerts
                });
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        this.router.get("/alerts/history", passport_1.default.authenticate("jwt", { session: false }), (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                mongoose_1.default.set('debug', true);
                var olderDate = moment().subtract(5, 'minutes').toDate();
                var alerts = yield this._model.find({
                    userId: req.user._id,
                    $or: [
                        {
                            createdAt: {
                                $lt: olderDate
                            }
                        },
                        {
                            status: {
                                $eq: 'cancelled'
                            }
                        }
                    ]
                })
                    .populate('user')
                    .populate('contact')
                    .sort({
                    createdAt: -1
                })
                    .exec();
                return res.json({
                    data: alerts
                });
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        this.router.get("/alerts/incoming", passport_1.default.authenticate("jwt", { session: false }), (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                mongoose_1.default.set('debug', true);
                var olderDate = moment().subtract(5, 'minutes').toDate();
                var alerts = yield this._model.find({
                    "contacts.userId": req.user._id,
                    status: {
                        $ne: 'cancelled'
                    }
                })
                    .populate('user')
                    .populate('contact')
                    .sort({
                    createdAt: -1
                })
                    .exec();
                return res.json({
                    data: alerts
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
        super.intializeRoutes();
    }
}
exports.default = AlertController;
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
//# sourceMappingURL=alert.js.map