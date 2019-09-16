"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
var __importStar = (this && this.__importStar) || function (mod) {
    if (mod && mod.__esModule) return mod;
    var result = {};
    if (mod != null) for (var k in mod) if (Object.hasOwnProperty.call(mod, k)) result[k] = mod[k];
    result["default"] = mod;
    return result;
};
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = __importDefault(require("express"));
const compression_1 = __importDefault(require("compression")); // compresses requests
const express_session_1 = __importDefault(require("express-session"));
const body_parser_1 = __importDefault(require("body-parser"));
const lusca_1 = __importDefault(require("lusca"));
const connect_mongo_1 = __importDefault(require("connect-mongo"));
const express_flash_1 = __importDefault(require("express-flash"));
const path_1 = __importDefault(require("path"));
const mongoose_1 = __importDefault(require("mongoose"));
const passport_1 = __importDefault(require("passport"));
const bluebird_1 = __importDefault(require("bluebird"));
const secrets_1 = require("./util/secrets");
const MongoStore = connect_mongo_1.default(express_session_1.default);
const userController = __importStar(require("./controllers/user"));
// import UsersController from './controllers/user';
const coupons_1 = __importDefault(require("./controllers/coupons"));
const branch_1 = __importDefault(require("./controllers/branch"));
const batch_1 = __importDefault(require("./controllers/batch"));
const course_1 = __importDefault(require("./controllers/course"));
const credit_1 = __importDefault(require("./controllers/credit"));
const enrollment_1 = __importDefault(require("./controllers/enrollment"));
// import EventController from "./controllers/event";
const notification_1 = __importDefault(require("./controllers/notification"));
const review_1 = __importDefault(require("./controllers/review"));
const categorie_1 = __importDefault(require("./controllers/categorie"));
const student_1 = __importDefault(require("./controllers/student"));
const apiController = __importStar(require("./controllers/api"));
//test
const test_1 = __importDefault(require("./controllers/test"));
//CF controller
const event_1 = __importDefault(require("./controllers/event"));
const participant_1 = __importDefault(require("./controllers/participant"));
const survey_1 = __importDefault(require("./controllers/survey"));
//invite
const invite_1 = __importDefault(require("./controllers/invite"));
// API keys and Passport configuration
const passportConfig = __importStar(require("./config/passport"));
const cfController_1 = __importDefault(require("./controllers/cfController"));
const multer = require("multer");
const cors = require("cors");
// Create Express server
const app = express_1.default();
app.use(cors({
    origin: ["http://localhost", "http://localhost:3000", "http://localhost:3001"],
    optionsSuccessStatus: 200,
    credentials: true
}));
// Connect to MongoDB
const mongoUrl = secrets_1.MONGODB_URI;
mongoose_1.default.Promise = bluebird_1.default;
mongoose_1.default.connect(mongoUrl, { useNewUrlParser: true }).then(() => { }).catch(err => {
    console.log("MongoDB connection error. Please make sure MongoDB is running. " + err);
    // process.exit();
});
// Express configuration
app.set("port", process.env.PORT || 3000);
app.set("views", path_1.default.join(__dirname, "../views"));
app.set("view engine", "ejs");
app.use(compression_1.default());
app.use(body_parser_1.default.json({ limit: "50mb" }));
app.use(body_parser_1.default.urlencoded({ extended: true, limit: "50mb" }));
app.use(express_session_1.default({
    resave: true,
    saveUninitialized: true,
    secret: secrets_1.SESSION_SECRET,
    store: new MongoStore({
        url: mongoUrl,
        autoReconnect: true
    })
}));
app.use(passport_1.default.initialize());
app.use(passport_1.default.session());
app.use(express_flash_1.default());
app.use(lusca_1.default.xframe("SAMEORIGIN"));
app.use(lusca_1.default.xssProtection(true));
app.use((req, res, next) => {
    res.locals.user = req.user;
    next();
});
app.use((req, res, next) => {
    // After successful login, redirect back to the intended page
    if (!req.user &&
        req.path !== "/login" &&
        req.path !== "/signup" &&
        !req.path.match(/^\/auth/) &&
        !req.path.match(/\./)) {
        req.session.returnTo = req.path;
    }
    else if (req.user &&
        req.path == "/account") {
        req.session.returnTo = req.path;
    }
    next();
});
app.use(express_1.default.static(path_1.default.join(__dirname, "public"), { maxAge: 31557600000 }));
/**
 * Primary app routes.
 */
//  app.get("/", homeController.index);
// app.get("/login", userController.getLogin);
// app.post("/login", userController.postLogin);
// app.get("/logout", userController.logout);
// app.get("/forgot", userController.getForgot);
// app.post("/forgot", userController.postForgot);
// app.get("/reset/:token", userController.getReset);
// app.post("/reset/:token", userController.postReset);
// app.get("/signup", userController.getSignup);
// app.post("/signup", userController.postSignup);
// app.get("/contact", contactController.getContact);
// app.post("/contact", contactController.postContact);
// app.get("/account", passportConfig.isAuthenticated, userController.getAccount);
// app.post("/account/profile", passportConfig.isAuthenticated, userController.postUpdateProfile);
// app.post("/account/password", passportConfig.isAuthenticated, userController.postUpdatePassword);
// app.post("/account/delete", passportConfig.isAuthenticated, userController.postDeleteAccount);
// app.get("/account/unlink/:provider", passportConfig.isAuthenticated, userController.getOauthUnlink);
/**
 * api routes
 */
app.post("/login", userController.postLogin);
app.get("/logout", userController.logout);
app.post("/signup", userController.postSignup);
app.post("/forgot", userController.postForgot);
app.post("/reset/:token", userController.postReset);
app.get("/validateToken/:token", userController.validateToken);
app.get("/validateCode/:code", passport_1.default.authenticate("jwt", { session: false }), userController.validateCode);
app.post("/updateprofile", passport_1.default.authenticate("jwt", { session: false }), userController.postUpdateProfile);
app.post("/termAndCondittion", passport_1.default.authenticate("jwt", { session: false }), userController.postTermAndCondittion);
app.post("/account/password", passport_1.default.authenticate("jwt", { session: false }), userController.postUpdatePassword);
app.get("/account/downloadPDF", userController.downloadPDF);
app.get("/account/viewProfile", userController.viewProfile);
app.post("/account/termAndConditionValue", userController.termAndCondition);
//fileupload
var storage = multer.diskStorage({
    destination: function (req, file, callback) {
        callback(null, "src/public/images");
    },
    filename: function (req, file, callback) {
        let extension = file.originalname.split(".").pop();
        callback(null, file.fieldname + "-" + Date.now() + "." + extension);
    }
});
var upload = multer({ storage: storage }).single("image");
app.post("/upload", function (req, res) {
    upload(req, res, function (err) {
        if (err) {
            return res.send({ "msg": "Error uploading file." });
        }
        var response = {
        // url: 'http://localhost:3000/images/'+req.file.filename
        };
        res.send({ "file": response });
    });
});
//user
// const usersController = new UsersController(app);
// app.use(usersController.router);
//invite
const inviteController = new invite_1.default(app);
app.use(inviteController.router);
const testController = new test_1.default(app);
app.use(testController.router);
//Event
const eventsController = new event_1.default(app);
app.use(eventsController.router);
//
const participantsController = new participant_1.default(app);
app.use(participantsController.router);
const SurveysController = new survey_1.default(app);
app.use(SurveysController.router);
const cfController = new cfController_1.default(app);
app.use(cfController.router);
//coupon
const couponsController = new coupons_1.default(app);
app.use(couponsController.router);
//Branch
const branchesController = new branch_1.default(app);
app.use(branchesController.router);
//Batch
const batchesController = new batch_1.default(app);
app.use(batchesController.router);
//Course
const coursesController = new course_1.default(app);
app.use(coursesController.router);
//Course
const creditsController = new credit_1.default(app);
app.use(creditsController.router);
//Enrollment
const enrollmentsController = new enrollment_1.default(app);
app.use(enrollmentsController.router);
//Notification
const notificationsController = new notification_1.default(app);
app.use(notificationsController.router);
//Review
const reviewsController = new review_1.default(app);
app.use(reviewsController.router);
//Categorie
const categoriesController = new categorie_1.default(app);
app.use(categoriesController.router);
//Student
const studentsController = new student_1.default(app);
app.use(studentsController.router);
/**
 * API examples routes.
 */
app.get("/api", apiController.getApi);
app.get("/api/facebook", passportConfig.isAuthenticated, passportConfig.isAuthorized, apiController.getFacebook);
/**
 * OAuth authentication routes. (Sign in)
 */
app.get("/auth/facebook", passport_1.default.authenticate("facebook", { scope: ["email", "public_profile"] }));
app.get("/auth/facebook/callback", passport_1.default.authenticate("facebook", { failureRedirect: "/login" }), (req, res) => {
    res.redirect(req.session.returnTo || "/");
});
exports.default = app;
//# sourceMappingURL=app.js.map