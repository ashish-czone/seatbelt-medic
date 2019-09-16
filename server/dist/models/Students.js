"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const bcrypt_nodejs_1 = __importDefault(require("bcrypt-nodejs"));
const StudentsSchema = new mongoose_1.default.Schema({
    name: String,
    email: { type: String, unique: true },
    password: String,
}, { timestamps: true });
/**
 * Password hash middleware.
 */
StudentsSchema.pre("save", function save(next) {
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
const comparePassword = function (candidatePassword, cb) {
    bcrypt_nodejs_1.default.compare(candidatePassword, this.password, (err, isMatch) => {
        cb(err, isMatch);
    });
};
StudentsSchema.methods.comparePassword = comparePassword;
exports.Students = mongoose_1.default.model("Students", StudentsSchema);
//# sourceMappingURL=Students.js.map