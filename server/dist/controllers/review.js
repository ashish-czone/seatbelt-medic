"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Review_1 = require("../models/Review");
require("../config/passport");
const crud_1 = require("./crud");
class ReviewsController extends crud_1.Crud {
    constructor(app) {
        super(Review_1.Review, "reviews");
        this._create = (req) => {
            return {
                rating: req.body.rating,
                comment: req.body.comment,
                date: req.body.date
            };
        };
        this._update = (req) => {
            return {
                rating: req.body.rating,
                comment: req.body.comment,
                date: req.body.date
            };
        };
    }
}
exports.default = ReviewsController;
//# sourceMappingURL=review.js.map