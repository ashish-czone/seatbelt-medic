"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Enrollment_1 = require("../models/Enrollment");
require("../config/passport");
const crud_1 = require("./crud");
class EnrollmentsController extends crud_1.Crud {
    constructor(app) {
        super(Enrollment_1.Enrollment, "enrollment");
        this._create = (req) => {
            return {
                student: req.body.student,
                batch: req.body.batch,
                payment: req.body.payment
            };
        };
        this._update = (req) => {
            return {
                student: req.body.student,
                batch: req.body.batch,
                payment: req.body.payment
            };
        };
    }
}
exports.default = EnrollmentsController;
//# sourceMappingURL=enrollment.js.map