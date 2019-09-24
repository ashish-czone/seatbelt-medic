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
                const alerts = await this._model.find({
                    userId: req.user._id
                })
                .sort({
                    createdAt: -1
                })
                .exec();

                res.json({
                    data: alerts
                });

            } catch(err) {
                res.json({error: err});
            }
        });
        
        super.intializeRoutes();
    }
}
