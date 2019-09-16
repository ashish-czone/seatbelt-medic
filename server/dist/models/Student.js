"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const bcrypt_nodejs_1 = __importDefault(require("bcrypt-nodejs"));
const crypto_1 = __importDefault(require("crypto"));
const StudentSchema = new mongoose_1.default.Schema({
    name: String,
    email: { type: String, unique: true },
    password: String,
}, { timestamps: true });
/**
 * Password hash middleware
 */
StudentSchema.pre("save", function save(next) {
    const student = this;
    if (!student.isModified("password")) {
        return next();
    }
    bcrypt_nodejs_1.default.genSalt(10, (err, salt) => {
        if (err) {
            return next(err);
        }
        bcrypt_nodejs_1.default.hash(student.password, salt, undefined, (err, hash) => {
            if (err) {
                return next(err);
            }
            student.password = hash;
            next();
        });
    });
});
/**
 * Helper method for getting user's gravatar.
 */
StudentSchema.methods.gravatar = function (size = 200) {
    if (!this.email) {
        return `https://gravatar.com/avatar/?s=${size}&d=retro`;
    }
    const md5 = crypto_1.default.createHash("md5").update(this.email).digest("hex");
    return `https://gravatar.com/avatar/${md5}?s=${size}&d=retro`;
};
exports.Student = mongoose_1.default.model("Student", StudentSchema);
//# sourceMappingURL=Student.js.map