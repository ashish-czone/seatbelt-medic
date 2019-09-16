"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const Notification_1 = require("../models/Notification");
require("../config/passport");
const crud_1 = require("./crud");
class NotificationsController extends crud_1.Crud {
    constructor(app) {
        super(Notification_1.Notification, "notifications");
    }
}
exports.default = NotificationsController;
//# sourceMappingURL=notification.js.map