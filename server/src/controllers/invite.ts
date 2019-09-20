import { Invite,InviteDocument } from "../models/Invite";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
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
              user: req.body
          });
          const mailOptions = {
            to: 'shahid.ahmad@czonetechnologies.com',
            from: "express-ts@starter.com",
            subject: "Your password has been changed",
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
        })

        this.router.post("/invite", async (req: Request, res: Response) => {
        req.body.status = 'Pending';
        const Invite = new this._model(req.body);
        
            try{
                const inviteResponse = await Invite.save();
                
                res.json({invite: inviteResponse});
            } catch(err) {
                res.json({error: err});
            }    
        });

        this.router.get("/invite", async (req: Request, res: Response) => {
            try{
                const invitesReceived = await this._model.find({status:'accepted'})
                .populate('user')
                .exec();

                const acceptedPending = await this._model.find({status:'Pending'})
                .populate('user')
                .exec();

                const acceptedInvites = await this._model.find({status:'Invites'})
                .populate('user')
                .exec();
               
                res.json({invites_received: invitesReceived, accepted_pending: acceptedPending, accepted_invites: acceptedInvites});

            } catch(err) {
                res.json({error: err});
            }
        });

        this.router.get("/emergencysendalert", async (req: Request, res: Response) => {
            var admin = require('firebase-admin');
            var serviceAccount = require('./google-services.json');
            admin.initializeApp({
                credential: admin.credential.cert(serviceAccount),
                databaseURL: 'https://nimnim-6f18d.firebaseio.com'
            });
            // Create a list containing up to 100 registration tokens.
            // These registration tokens come from the client FCM SDKs.
            const registrationTokens = [
                'YOUR_REGISTRATION_TOKEN_1',
                // …
                'YOUR_REGISTRATION_TOKEN_N',
            ];

            const message = {
                notification: {
                    title: 'Notification',
                    body: req.body
                },
                tokens: registrationTokens,
            }

            admin.messaging().sendMulticast(message)
                .then((res:any) => {
                    res.send({ "notification": "messages were sent successfully" });
                });
            // res.send('messages were sent successfully')
        });

        this.router.delete("/invite", async (req: Request, res: Response) => {

            try{
                const document = await this._model
                    .findByIdAndDelete(req.body.id)
                    .exec()
                ;
                res.json({success: true});
            } catch(err){
                res.json({error: err});
            }      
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

