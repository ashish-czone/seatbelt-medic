import { PurchaseCode, PurchaseCodeDocument } from "../models/PurchaseCode";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import {Crud} from "./crud";
import passport from "passport";
import { Application } from "express-serve-static-core";


export default class PurchaseCodeController extends Crud<PurchaseCodeDocument>{

    constructor(app: Application) { 
        super(PurchaseCode, "purchasecode");
    }

    public intializeRoutes() {

    this.router.post("/purchasecode", async(req: Request, res: Response) => {
        
        const purchaseCode = new PurchaseCode({
            ...req.body
        })
        var response = await purchaseCode.save();
        
        if(response != null){
            return res.json({ success: true })
        } else {
            return res.json({ message: 'error' })
        }
        
    });

        super.intializeRoutes();

    }
}