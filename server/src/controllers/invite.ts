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
import { User } from "../models/User";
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
            host: 'smtp.seatbeltmedic.com',
            port: 587,
            auth: {
               user: 'prevention@seatbeltmedic.com',
               pass: 'PrevSBM2019'
            },
            ignoreTLS: true,
            secure: false
        });
        
        const email = new Email({
            message: {
              from: 'prevention@seatbeltmedic.com'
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
            from: "prevention@seatbeltmedic.com",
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
        const invite = await this._model.findOne({
            email: req.body.email,
            userId: req.user._id
        })
        .exec()

        if(!invite){
            try{
                const Invite = new this._model(req.body);
                

                const inviteResponse = await Invite.save();
                this.sendEmail(req, res);
                res.json({invite: inviteResponse});
            } catch(err) {
               return res.json({error: err});
            }
        }else {
            return res.json({success: true})
        }
        });

        this.router.get("/inviteaccept/:inviteId", passport.authenticate("jwt", { session: false }), (req: Request, res: Response) => {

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

                const inviteUser = await User.findById(invite.userId).exec();

                const user = new this._model({
                    userId: req.user._id,
                    email: inviteUser.email,
                    status: "accepted",
                    surName:inviteUser.surName,
                    mobileNumber: inviteUser.mobileNumber,
                    firstName: inviteUser.firstName,
                    
                })
                await user.save();
                res.json({success: true, invite: invite});
            });

        });

        this.router.get("/checkcurrentcontact", passport.authenticate("jwt", { session: false }), async (req: Request, res: Response) => {
            try{
                const count = await this._model.countDocuments({ 
                    status:'accepted',
                    userId: req.user._id
                }).exec()
                return res.json({contacts: count})   
            } catch(err) {
                res.json({error: err});
            }
        });

        //5dc932d3a1de1031a9288f8c

        this.router.get("/invite", passport.authenticate("jwt", { session: false }), async (req: Request, res: Response) => {
            try{
                const invites1 = await this._model.find({
                    userId: req.user._id,
                    status:'accepted'
                })
                //.populate('user')
                .populate('contact')
                .exec();

                const invites2 = await this._model.find({
                    userId: req.user._id,
                    status:'pending'
                })
                //.populate('user')
                .populate('contact')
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

        this.router.delete("/invite/:inviteId", passport.authenticate("jwt", { session: false }), async (req: Request, res: Response) => {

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

                const user2 = await User.findOne({email: invite.email}).exec()
                if(user2 != null){
                    const invite2 = await Invite.findOne({
                        userId: user2._id,
                        email: req.user.email
                    }).exec()
                    await Invite.findByIdAndDelete(invite2._id).exec()
                }
                

                const contactsCount = await Invite.countDocuments({
                    userId: req.user._id,
                    status:'accepted'
                })
                
                .exec();
                return res.json({success: true, contactsCount: contactsCount});
            }); 
        })
        super.intializeRoutes();
    }
}