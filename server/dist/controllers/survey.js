"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Survey_1 = require("../models/Survey");
require("../config/passport");
const crud_1 = require("./crud");
class SurveysController extends crud_1.Crud {
    constructor(app) {
        super(Survey_1.Survey, "survey");
        this._create = (req) => {
            return req.body;
        };
        this._update = (req) => {
            return req.body;
        };
    }
}
exports.default = SurveysController;
//# sourceMappingURL=survey.js.map