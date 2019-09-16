"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Batch_1 = require("../models/Batch");
require("../config/passport");
const crud_1 = require("./crud");
class BatchesController extends crud_1.Crud {
    constructor(app) {
        super(Batch_1.Batch, 'batches');
        this._create = (req) => {
            return {
                startDate: req.body.startDate,
                days: req.body.days,
                price: req.body.price,
                coures: req.body.coures
            };
        };
        this._update = (req) => {
            return {
                startDate: req.body.startDate,
                days: req.body.days,
                price: req.body.price,
                coures: req.body.coures
            };
        };
    }
}
exports.default = BatchesController;
//# sourceMappingURL=batches.js.map