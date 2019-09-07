import mongoose from "mongoose";

export type TestDocument = mongoose.Document & {
    firstname: string;
    lastname: string;
    number: number;
};

const TestSchema = new mongoose.Schema({
    firstname:String,
    lastname: String,
    number:Number,
}, { timestamps: true, strict:false});


export const Test = mongoose.model<TestDocument>("Test", TestSchema);
