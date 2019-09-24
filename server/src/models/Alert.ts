import mongoose from "mongoose";

export type AlertDocument = mongoose.Document & {
    
    userId: String;
};

const AlertSchema = new mongoose.Schema({
    userId: String,
    
}, { timestamps: true , strict: false, toJSON: { virtuals: true }});

AlertSchema.virtual('user',{
    ref: 'User',
    localField: 'userId',
    foreignField: '_id',
    justOne: true
});

AlertSchema.virtual('contact',{
    ref: 'User',
    localField: 'email',
    foreignField: 'email',
    justOne: true
});


export const Alert = mongoose.model<AlertDocument>("Alert", AlertSchema);
