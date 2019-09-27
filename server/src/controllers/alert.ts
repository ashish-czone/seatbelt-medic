import { Alert,AlertDocument } from "../models/Alert";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import passport from "passport";
import { DocumentQuery } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";
import { check, sanitize, validationResult } from "express-validator";
import nodemailer from "nodemailer";
import Email from 'email-templates';
var moment = require('moment');
import mongoose from 'mongoose'

//Status-> user1 sends invitation to user2
//userId (senderID), status (pending)

//user2 accepts the invitation
//status = accepted
//user2 rejects the invitation
//status = rejected
//user1 cancels the invitation
//delete the invitation

export default class AlertController extends Crud<AlertDocument>{

    constructor(app: Application) { 
        super(Alert, "alert");
    }

   

    public intializeRoutes() {

        this.router.get("/alerts", passport.authenticate("jwt", { session: false }), async (req: Request, res: Response) => {
            try{
                mongoose.set('debug', true);
                var olderDate = moment().subtract(5, 'minutes').toDate();
                var alerts:any = await this._model.find({
                    userId: req.user._id,
                    createdAt: {
                        $gt: olderDate
                    },
                    status: {
                        $ne: 'cancelled'
                    }
                })
                .populate('user')
                .populate('contact')
                .sort({
                    createdAt: -1
                })
                .exec();

                return res.json({
                    data: alerts
                });

            } catch(err) {
                res.json({error: err});
            }
        });

        this.router.get("/alerts/history", passport.authenticate("jwt", { session: false }), async (req: Request, res: Response) => {
            try{
                mongoose.set('debug', true);
                var olderDate = moment().subtract(5, 'minutes').toDate();
                var alerts:any = await this._model.find({
                    userId: req.user._id,
                    $or: [
                        {
                            createdAt: {
                                $lt: olderDate
                            }
                        },
                        {
                            status:{
                                $eq: 'cancelled'
                            }
                        }
                    ]
                    
                })
                .populate('user')
                .populate('contact')
                .sort({
                    createdAt: -1
                })
                .exec();

                return res.json({
                    data: alerts
                });

            } catch(err) {
                res.json({error: err});
            }
        });

        this.router.get("/alerts/incoming", passport.authenticate("jwt", { session: false }), async (req: Request, res: Response) => {
            try{
                mongoose.set('debug', true);
                var olderDate = moment().subtract(5, 'minutes').toDate();
                var alerts:any = await this._model.find({
                    "contacts.userId": req.user._id,
                    status:{
                        $ne: 'cancelled'
                    }
                    
                })
                .populate('user')
                .populate('contact')
                .sort({
                    createdAt: -1
                })
                .exec();

                return res.json({
                    data: alerts
                });

            } catch(err) {
                res.json({error: err});
            }
        });

        

        // this.router.get("/emergencysendalert", async (req: Request, res: Response) => {
        //     var admin = require('firebase-admin');
        //     var serviceAccount = require('./google-services.json');
        //     admin.initializeApp({
        //         credential: admin.credential.cert(serviceAccount),
        //         databaseURL: 'https://nimnim-6f18d.firebaseio.com'
        //     });
        //     // Create a list containing up to 100 registration tokens.
        //     // These registration tokens come from the client FCM SDKs.
        //     const registrationTokens = [
        //         'YOUR_REGISTRATION_TOKEN_1',
        //         // …
        //         'YOUR_REGISTRATION_TOKEN_N',
        //     ];

        //     const message = {
        //         notification: {
        //             title: 'Notification',
        //             body: req.body
        //         },
        //         tokens: registrationTokens,
        //     }

        //     admin.messaging().sendMulticast(message)
        //         .then((res:any) => {
        //             res.send({ "notification": "messages were sent successfully" });
        //         });
        //     // res.send('messages were sent successfully')
        // });

        
        super.intializeRoutes();
    }
}


//alertSenttimeStamp


// export const alertSenttimeStamp = async(req: Request, res: Response, next: NextFunction) => {
    
//     const errors = validationResult(req);

//     if (!errors.isEmpty()) {
//         res.json({"errors": errors});
//         return;
//     }
//     Invite.findByIdAndUpdate(req., {
//         alertTimeStamp: new Date().toISOString()
//     }, (err, user: InviteDocument) => {
//         if(err){
//             res.json({error: err});
//         }else{
//             res.json({success: true,user:user});
//         }
//     });
    
// };

