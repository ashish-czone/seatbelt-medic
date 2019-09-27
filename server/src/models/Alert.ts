import mongoose from "mongoose";

export type AlertDocument = mongoose.Document & {
    userId: String;
    location:{
        lat: String,
        long: String
    }
};

const AlertSchema = new mongoose.Schema({
    userId: String,
    location:{
        lat: String,
        long: String
    }
}, { timestamps: true , strict: false, toJSON: { virtuals: true }});

AlertSchema.virtual('user',{
    ref: 'User',
    localField: 'userId',
    foreignField: '_id',
    justOne: true
});




export const Alert = mongoose.model<AlertDocument>("Alert", AlertSchema);
