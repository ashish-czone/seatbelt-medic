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
        super.intializeRoutes();
    }
    

}

