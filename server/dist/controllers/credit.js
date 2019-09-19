"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Credit_1 = require("../models/Credit");
require("../config/passport");
const crud_1 = require("./crud");
class CreditController extends crud_1.Crud {
    constructor(app) {
        super(Credit_1.Credit, "credits");
        this._create = (req) => {
            return {
                student: req.body.student,
                date: req.body.date,
                amount: req.body.amount,
                txnType: req.body.txnType
            };
        };
        this._update = (req) => {
            return {
                student: req.body.student,
                date: req.body.date,
                amount: req.body.amount,
                txnType: req.body.txnType
            };
        };
    }
}
exports.default = CreditController;
//# sourceMappingURL=credit.js.map