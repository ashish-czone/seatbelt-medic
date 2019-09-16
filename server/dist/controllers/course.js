"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Course_1 = require("../models/Course");
require("../config/passport");
const crud_1 = require("./crud");
class CourseController extends crud_1.Crud {
    constructor(app) {
        super(Course_1.Course, "courses");
        this._create = (req) => {
            return {
                url: req.body.url,
                uploadDate: req.body.uploadDate
            };
        };
        this._update = (req) => {
            return {
                url: req.body.url,
                uploadDate: req.body.uploadDate
            };
        };
    }
}
exports.default = CourseController;
//# sourceMappingURL=course.js.map