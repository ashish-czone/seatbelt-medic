"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Branch_1 = require("../models/Branch");
require("../config/passport");
const crud_1 = require("./crud");
class BranchesController extends crud_1.Crud {
    constructor(app) {
        super(Branch_1.Branch, 'branches');
        this._create = (req) => {
            return {
                location: req.body.location
            };
        };
        this._update = (req) => {
            return {
                location: req.body.location
            };
        };
    }
}
exports.default = BranchesController;
//# sourceMappingURL=branches.js.map