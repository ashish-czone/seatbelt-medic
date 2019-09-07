import { Test,TestDocument } from "../models/Test";
import { Request, Response, NextFunction, Router } from "express";
import "../config/passport";
import { DocumentQuery, DeepPartial } from "mongoose";
import {Crud} from "./crud";
import { Application } from "express-serve-static-core";


export default class TestController extends Crud<TestDocument>{

    constructor(app: Application) { 
        super(Test, "test");
    }

    
    _create = (req: Request): DeepPartial<TestDocument> => {
        return req.body;
    }

    _update = (req: Request): DeepPartial<TestDocument> => {
        return req.body;
    }  

}

