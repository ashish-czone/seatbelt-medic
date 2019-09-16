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
const express_1 = require("express");
const authController_1 = require("../controllers/authController");
class Crud {
    constructor(model, path) {
        this.router = express_1.Router();
        this.index = (req, res) => __awaiter(this, void 0, void 0, function* () {
            const page = (req.query.page > 0 ? req.query.page : 1) - 1;
            // const _id = req.query.item;
            const limit = 10;
            const options = {
                limit: limit,
                page: page,
                sortBy: req.query.sortBy,
                sortDir: req.query.sortDir,
                criteria: {}
            };
            try {
                const criteria = options.criteria || {};
                const page = options.page || 0;
                const limit = options.limit || 10;
                const sortBy = options.sortBy || "created_at";
                const sortDir = options.sortDir || -1;
                const coupons = yield this._model.find(criteria)
                    .sort({ [sortBy]: sortDir })
                    .limit(limit)
                    .skip(limit * page)
                    .exec();
                res.json({ data: coupons });
            }
            catch (err) {
                res.json(err);
            }
        });
        this.create = (req, res) => __awaiter(this, void 0, void 0, function* () {
            const coupon = new this._model(req.body);
            try {
                const coupons = yield coupon.save();
                res.json(coupons);
            }
            catch (err) {
                res.json(err);
            }
        });
        this.delete = (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                const document = yield this._model
                    .findByIdAndDelete(req.params[this.getParamName()])
                    .exec();
                res.json(document);
            }
            catch (err) {
                res.json(err);
            }
        });
        this.update = (req, res, id) => __awaiter(this, void 0, void 0, function* () {
            const documentData = this._update(req);
            try {
                const document = yield this._model
                    .findByIdAndUpdate(req.params[this.getParamName()], documentData)
                    .exec();
                res.json(document);
            }
            catch (err) {
                res.json(err);
            }
        });
        this.show = (req, res) => __awaiter(this, void 0, void 0, function* () {
            try {
                const document = yield this._model.findById(req.params[this.getParamName()]).exec();
                res.json(document);
            }
            catch (error) {
                res.json(error);
            }
        });
        this._model = model;
        this._path = path;
        this.authController = new authController_1.AuthController();
        this.intializeRoutes();
    }
    setModel(model) {
        this._model = model;
    }
    getParamName() {
        return this._path + "Id";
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
exports.Crud = Crud;
//# sourceMappingURL=crud.js.map