import { Invite,InviteDocument } from "../models/Invite";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class InviteController extends Crud<InviteDocument>{

    constructor(app: Application) { 
        super(Invite, "invite");
    }


    public intializeRoutes() {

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
                const invitesReceived = await this._model.find({status:'Received'}).exec();

                const acceptedPending = await this._model.find({status:'Pending'}).exec();

                const acceptedInvites = await this._model.find({status:'Invites'}).exec();
               
                res.json({invites_received: invitesReceived, accepted_pending: acceptedPending, accepted_invites: acceptedInvites});

            } catch(err) {
                res.json({error: err});
            }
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

