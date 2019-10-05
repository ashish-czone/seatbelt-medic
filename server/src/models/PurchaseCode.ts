import mongoose from "mongoose";

export type PurchaseCodeDocument = mongoose.Document & {
    purchaseCode: String,
    is_claimed: Boolean
};

const PurchaseCodeSchema = new mongoose.Schema({
    purchaseCode: String,
    is_claimed: Boolean
}, { timestamps: true ,strict: false});


export const PurchaseCode = mongoose.model<PurchaseCodeDocument>("purchasecode", PurchaseCodeSchema);
