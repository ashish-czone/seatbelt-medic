"use strict";
var __awaiter = (this && this.__awaiter) || function (thisArg, _arguments, P, generator) {
    return new (P || (P = Promise))(function (resolve, reject) {
        function fulfilled(value) { try { step(generator.next(value)); } catch (e) { reject(e); } }
        function rejected(value) { try { step(generator["throw"](value)); } catch (e) { reject(e); } }
        function step(result) { result.done ? resolve(result.value) : new P(function (resolve) { resolve(result.value); }).then(fulfilled, rejected); }
        step((generator = generator.apply(thisArg, _arguments || [])).next());
    });
};
Object.defineProperty(exports, "__esModule", { value: true });
const Invite_1 = require("../models/Invite");
require("../config/passport");
const crud_1 = require("./crud");
class InviteController extends crud_1.Crud {
    constructor(app) {
        super(Invite_1.Invite, "invite");
    }
    intializeRoutes() {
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
                const invitesReceived = yield this._model.find({ status: 'Received' }).exec();
                const acceptedPending = yield this._model.find({ status: 'Pending' }).exec();
                const acceptedInvites = yield this._model.find({ status: 'Invites' }).exec();
                res.json({ invites_received: invitesReceived, accepted_pending: acceptedPending, accepted_invites: acceptedInvites });
            }
            catch (err) {
                res.json({ error: err });
            }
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