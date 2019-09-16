import { Invite,InviteDocument } from "../models/Invite";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport.2";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class InviteController extends Crud<InviteDocument>{

    constructor(app: Application) { 
        super(Invite, "invite");
    }
    
    _create = (req: Request): DeepPartial<InviteDocument> => {
        return req.body;
    }

    _update = (req: Request): DeepPartial<InviteDocument> => {
        return req.body;
    }

}

