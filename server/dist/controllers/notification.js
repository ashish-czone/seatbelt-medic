"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Notification_1 = require("../models/Notification");
require("../config/passport");
const crud_1 = require("./crud");
class NotificationsController extends crud_1.Crud {
    constructor(app) {
        super(Notification_1.Notification, "notifications");
        this._create = (req) => {
            return {
                title: req.body.title,
                description: req.body.description,
                date: req.body.date,
                media: req.body.media
            };
        };
        this._update = (req) => {
            return {
                title: req.body.title,
                description: req.body.description,
                date: req.body.date,
                media: req.body.media
            };
        };
    }
}
exports.default = NotificationsController;
//# sourceMappingURL=notification.js.map