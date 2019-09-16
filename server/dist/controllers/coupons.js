"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Coupon_1 = require("../models/Coupon");
require("../config/passport");
const crud_1 = require("./crud");
class CouponsController extends crud_1.Crud {
    constructor(app) {
        super(Coupon_1.Coupon, "coupons");
        this._create = (req) => {
            return {
                amount: req.body.amount,
                validUntil: req.body.validUntil,
                select: req.body.select,
                dateRange: req.body.dateRange,
                file: req.body.file,
            };
        };
        this._update = (req) => {
            return {
                amount: req.body.amount,
                validUntil: req.body.validUntil,
                select: req.body.select,
                dateRange: req.body.dateRange,
                file: req.body.file,
            };
        };
    }
    intializeRoutes() {
        //  console.log('coupons*****************'+this._path);
        // console.log('param',this.getParamName())
        this.router.get("/" + this._path, this.index);
        this.router.post("/" + this._path, this.create);
        this.router.get("/" + this._path + "/:" + this.getParamName(), this.show);
        this.router.delete("/" + this._path + "/:" + this.getParamName(), this.delete);
        this.router.put("/" + this._path + "/:" + this.getParamName(), this.update);
    }
}
exports.default = CouponsController;
//# sourceMappingURL=coupons.js.map