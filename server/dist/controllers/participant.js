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
const Participant_1 = require("../models/Participant");
require("../config/passport");
const crud_1 = require("./crud");
class ParticipantsController extends crud_1.Crud {
    constructor(app) {
        super(Participant_1.Participant, "participants");
        this._create = (req) => {
            return req.body;
        };
        this._update = (req) => {
            return req.body;
        };
    }
    intializeRoutes() {
        this.router.get("/participants/event", (req, res) => __awaiter(this, void 0, void 0, function* () {
            res.json({ data: yield this._model
                    .find({ eventId: req.query.eventId })
                    .populate("userId")
                    //.populate('eventId')
                    .exec() });
        }));
        this.router.post("/participants/rsvp", (req, res) => __awaiter(this, void 0, void 0, function* () {
            const eventId = req.body.eventId;
            const userId = req.body.userId;
            try {
                var response = yield this._model.findOne({ eventId: eventId, userId: userId }).exec();
                if (response) {
                    try {
                        response.rsvp = req.body.rsvp;
                        yield response.save();
                        res.json({ data: response });
                    }
                    catch (err) {
                        res.json({ error: err });
                    }
                }
                else {
                    const participant = new this._model(req.body);
                    try {
                        const obj = yield participant.save();
                        res.json({ data: obj });
                    }
                    catch (err) {
                        res.json({ error: err });
                    }
                }
            }
            catch (err) {
                res.json({ error: err });
            }
        }));
        super.intializeRoutes();
    }
}
exports.default = ParticipantsController;
//# sourceMappingURL=participant.js.map