"use strict";
var __awaiter = (this && this.__awaiter) || function (thisArg, _arguments, P, generator) {
    return new (P || (P = Promise))(function (resolve, reject) {
        function fulfilled(value) { try { step(generator.next(value)); } catch (e) { reject(e); } }
        function rejected(value) { try { step(generator["throw"](value)); } catch (e) { reject(e); } }
        function step(result) { result.done ? resolve(result.value) : new P(function (resolve) { resolve(result.value); }).then(fulfilled, rejected); }
        step((generator = generator.apply(thisArg, _arguments || [])).next());
    });
};
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const Event_1 = require("../models/Event");
const Participant_1 = require("../models/Participant");
require("../config/passport");
const crud_1 = require("./crud");
const passport_1 = __importDefault(require("passport"));
class EventsController extends crud_1.Crud {
    constructor(app) {
        super(Event_1.Event, "events");
        this._create = (req) => {
            return req.body;
        };
        this._update = (req) => {
            return req.body;
        };
    }
    intializeRoutes() {
        this.router.get("/events", passport_1.default.authenticate("jwt", { session: false }), (req, res) => __awaiter(this, void 0, void 0, function* () {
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
                let coupons = yield this._model.find(criteria)
                    .sort({ [sortBy]: sortDir })
                    .limit(limit)
                    .skip(limit * page)
                    .exec();
                var response = yield Promise.all(coupons.map((value) => __awaiter(this, void 0, void 0, function* () {
                    var newValue = value.toJSON();
                    newValue.participant = yield Participant_1.Participant.findOne({
                        eventId: value.id,
                        userId: req.user.id
                    })
                        .exec();
                    return newValue;
                })));
                res.json({ data: response });
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        super.intializeRoutes();
    }
}
exports.default = EventsController;
//# sourceMappingURL=event.js.map