import mongoose from "mongoose";

export type AlertDocument = mongoose.Document & {
    userId: String;
    contacts: [];
};

const AlertSchema = new mongoose.Schema({
    userId: String,
    contacts: Array
}, { timestamps: true , strict: false, toJSON: { virtuals: true }});

AlertSchema.virtual('user',{
    ref: 'User',
    localField: 'userId',
    foreignField: '_id',
    justOne: true
});




export const Alert = mongoose.model<AlertDocument>("Alert", AlertSchema);
