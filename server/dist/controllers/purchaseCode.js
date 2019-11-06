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
const PurchaseCode_1 = require("../models/PurchaseCode");
require("../config/passport");
const crud_1 = require("./crud");
class PurchaseCodeController extends crud_1.Crud {
    constructor(app) {
        super(PurchaseCode_1.PurchaseCode, "purchasecode");
    }
    intializeRoutes() {
        this.router.post("/purchasecode", (req, res) => __awaiter(this, void 0, void 0, function* () {
            const purchaseCode = new PurchaseCode_1.PurchaseCode(Object.assign({}, req.body));
            var response = yield purchaseCode.save();
            if (response != null) {
                return res.json({ success: true });
            }
            else {
                return res.json({ message: 'error' });
            }
        }));
        super.intializeRoutes();
    }
}
exports.default = PurchaseCodeController;
//# sourceMappingURL=purchaseCode.js.map