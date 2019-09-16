"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Categorie_1 = require("../models/Categorie");
require("../config/passport");
const crud_1 = require("./crud");
class ReviewsController extends crud_1.Crud {
    constructor(app) {
        super(Categorie_1.Categorie, "categories");
        this._create = (req) => {
            return {
                title: req.body.title,
                media: req.body.media
            };
        };
        this._update = (req) => {
            return {
                title: req.body.title,
                media: req.body.media
            };
        };
    }
}
exports.default = ReviewsController;
//# sourceMappingURL=categorie.js.map