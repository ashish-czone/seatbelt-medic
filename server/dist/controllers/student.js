"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Student_1 = require("../models/Student");
require("../config/passport");
const crud_1 = require("./crud");
class StudentController extends crud_1.Crud {
    constructor(app) {
        super(Student_1.Student, "students");
        this._create = (req) => {
            return {
                name: req.body.name,
                email: req.body.email,
                password: req.body.password
            };
        };
        this._update = (req) => {
            return {
                name: req.body.name,
                email: req.body.email,
                password: req.body.password
            };
        };
    }
}
exports.default = StudentController;
//# sourceMappingURL=student.js.map