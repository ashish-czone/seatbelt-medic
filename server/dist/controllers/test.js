"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Test_1 = require("../models/Test");
require("../config/passport");
const crud_1 = require("./crud");
class TestController extends crud_1.Crud {
    constructor(app) {
        super(Test_1.Test, "test");
        this._create = (req) => {
            return req.body;
        };
        this._update = (req) => {
            return req.body;
        };
    }
}
exports.default = TestController;
//# sourceMappingURL=test.js.map