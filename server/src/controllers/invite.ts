import { Invite,InviteDocument } from "../models/Invite";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import passport from "passport";
import { DocumentQuery } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";
import { check, sanitize, validationResult } from "express-validator";
import nodemailer from "nodemailer";
import Email from 'email-templates';
//Status-> user1 sends invitation to user2
//userId (senderID), status (pending)

//user2 accepts the invitation
//status = accepted
//user2 rejects the invitation
//status = rejected
//user1 cancels the invitation
//delete the invitation

export default class InviteController extends Crud<InviteDocument>{

    constructor(app: Application) { 
        super(Invite, "invite");
    }

    public async sendEmail(req: Request, res: Response){
        const transporter = nodemailer.createTransport({
            service: "SendGrid",
            auth: {
                user: process.env.SENDGRID_USER,
                pass: process.env.SENDGRID_PASSWORD
            }
        });
        const email = new Email({
            message: {
              from: 'niftylettuce@gmail.com'
            },
            // uncomment below to send emails in development/test env:
            // send: true
            transport: transporter,
            views: {
                options: {
                  extension: 'ejs' // <---- HERE
                }
              }
          });
          let emailStr = await email.render('invite/html', {
              user: req.user,
              invite: req.body
          });
          const mailOptions = {
            to: req.body.email,
            from: "express-ts@starter.com",
            subject: "Invited For Emergency Contact",
            html: emailStr
            // text: `Hello,\n\nThis is a confirmation that the password for your account ${user.email} has just been changed.\n`
        };
        transporter.sendMail(mailOptions, (err) => {
            console.log(err)
            console.log('sent')
        });
          
          
    }

    public intializeRoutes() {

        this.router.get("/sendMail", async (req: Request, res: Response) => {
            this.sendEmail(req, res);
            return res.json({success: true});
        });


        this.router.post("/invite", passport.authenticate("jwt", { session: false }),async (req: Request, res: Response) => {
        check("email", "Email is not valid").isEmail();
        const errors = validationResult(req);

        if (!errors.isEmpty()) {
            return res.json(errors);
        }

        req.body.status = 'pending';
        const Invite = new this._model(req.body);

            try{
                const inviteResponse = await Invite.save();
                this.sendEmail(req, res);
                res.json({invite: inviteResponse});
            } catch(err) {
                res.json({error: err});
            }    
        });

        this.router.get("/inviteaccept/:inviteId", (req: Request, res: Response) => {

            Invite.findOne({
                _id: req.params.inviteId 
            })
            .exec(async (err, invite) => {
                if (err) { 
                    res.json({
                        error: "An error ocurred"
                    });
                    return;
                }
                if (!invite) {
                    res.json({ error: "this invite no longer exists" });
                    return;
                }
                await Invite.findByIdAndUpdate(invite._id, {
                    status: 'accepted'
                }).exec();
                res.json({success: true, invite: invite});
            });

        });

        this.router.get("/invite", passport.authenticate("jwt", { session: false }), async (req: Request, res: Response) => {
            try{
                const invites1 = await this._model.find({
                    userId: req.user._id,
                    status:'accepted'
                })
                .populate('user')
                .exec();

                const invites2 = await this._model.find({
                    userId: req.user._id,
                    status:'pending'
                })
                .populate('user')
                .exec();

                const invites3 = await this._model.find({
                    email: req.user.email,
                    status:'pending'
                })
                .populate('user')
                .exec();
               
                res.json({
                    invites1: invites1,
                    invites2: invites2, 
                    invites3: invites3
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

        this.router.delete("/invite/:inviteId", async (req: Request, res: Response) => {

            Invite.findOne({
                _id: req.params.inviteId 
            })
            //.where("passwordResetExpires").gt(Date.now())
            .exec(async (err, invite) => {
                if (err) { 
                    res.json({
                        error: "An error ocurred"
                    });
                    return;
                }
                if (!invite) {
                    res.json({ error: "item not delete" });
                    return;
                }
                await Invite.findByIdAndDelete(invite._id).exec();
                res.json({success: true});
            }); 
        })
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

