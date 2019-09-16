"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Invite_1 = require("../models/Invite");
require("../config/passport");
const crud_1 = require("./crud");
class InviteController extends crud_1.Crud {
    constructor(app) {
        super(Invite_1.Invite, "invite");
        this._create = (req) => {
            return req.body;
        };
        this._update = (req) => {
            return req.body;
        };
    }
}
exports.default = InviteController;
//# sourceMappingURL=invite.js.map