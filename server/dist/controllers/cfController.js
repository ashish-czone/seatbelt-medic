"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const CfModel_1 = require("../models/CfModel");
require("../config/passport");
const crud_1 = require("./crud");
const mongoose_1 = __importDefault(require("mongoose"));
class CfController extends crud_1.Crud {
    constructor(app) {
        super(CfModel_1.CfModel, "cfroute");
        this._create = (req) => {
            return req.body;
        };
        this._update = (req) => {
            return req.body;
        };
    }
    _setModel(table) {
        const CfModelSchema = new mongoose_1.default.Schema({ any: {} }, { timestamps: true, strict: false });
        const model = mongoose_1.default.model(table, CfModelSchema);
        super.setModel(model);
    }
    intializeRoutes() {
        // console.log('param',this.getParamName())
        this.router.get("/gen/:table", (req, res) => {
            this._setModel(req.params.table);
            this.index(req, res);
        });
        this.router.post("/gen/:table", (req, res) => {
            this._setModel(req.params.table);
            this.create(req, res);
        });
        this.router.get("/:table/:id", this.show);
        this.router.delete("/:table/:id", this.delete);
        this.router.put("/:table/:id", this.update);
    }
}
exports.default = CfController;
//# sourceMappingURL=cfController.js.map