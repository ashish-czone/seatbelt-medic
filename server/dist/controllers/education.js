"use strict";
var __awaiter = (this && this.__awaiter) || function (thisArg, _arguments, P, generator) {
    return new (P || (P = Promise))(function (resolve, reject) {
        function fulfilled(value) { try { step(generator.next(value)); } catch (e) { reject(e); } }
        function rejected(value) { try { step(generator["throw"](value)); } catch (e) { reject(e); } }
        function step(result) { result.done ? resolve(result.value) : new P(function (resolve) { resolve(result.value); }).then(fulfilled, rejected); }
        step((generator = generator.apply(thisArg, _arguments || [])).next());
    });
};
Object.defineProperty(exports, "__esModule", { value: true });
const Coupon_1 = require("../models/Coupon");
require("../config/passport");
const crud_1 = require("./crud");
// export const index = async (req: Request, res: Response) => {
//         var query = await Coupon.find({});
//     res.json({success: true});
// };
/**
 * Load
 */
class CouponsController extends crud_1.Crud {
    create(req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            const coupon = new Coupon_1.Coupon({
                amount: req.body.amount,
                validUntil: req.body.validUntil
            });
            try {
                const coupons = yield coupon.save();
                res.json(coupons);
            }
            catch (err) {
                res.json(err);
            }
        });
    }
    ;
    update(req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            const couponData = {
                amount: req.body.amount,
                validUntil: req.body.validUntil
            };
            try {
                const coupon = yield Coupon_1.Coupon.findByIdAndUpdate(req.params.couponId, couponData);
                res.json(coupon);
            }
            catch (err) {
                res.json(err);
            }
        });
    }
    ;
    destroy(req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            try {
                const coupon = yield Coupon_1.Coupon.findByIdAndDelete(req.params.couponId);
                res.json(coupon);
                // const coupon:CouponDocument = await Coupon.findById(req.params.couponId).exec();
                // coupon.remove();
                res.json(coupon);
            }
            catch (err) {
                res.json(err);
            }
        });
    }
    ;
    fetchById(req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            try {
                const coupon = yield Coupon_1.Coupon.findById(req.params.couponId).exec();
                res.json(coupon);
            }
            catch (err) {
                res.json(err);
            }
        });
    }
    ;
}
exports.CouponsController = CouponsController;
//# sourceMappingURL=education.js.map