import { Response, NextFunction } from 'express';
import { WalletService } from '../services/wallet.service';
import { AuthRequest } from '../middlewares/auth';

export class WalletController {
    // Get wallet balance
    static async getBalance(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const data = await WalletService.getBalance(userId as string);

            res.json({
                success: true,
                data,
            });
        } catch (error) {
            next(error);
        }
    }

    // Recharge wallet
    static async recharge(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const data = await WalletService.recharge(userId as string, req.body);

            res.json({
                success: true,
                message: 'Wallet recharged successfully',
                data,
            });
        } catch (error) {
            next(error);
        }
    }

    // Transfer money
    static async transfer(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const senderId = req.user?.userId;
            const senderEmail = req.user?.email;

            const data = await WalletService.transfer(
                senderId as string,
                req.body,
                senderEmail
            );

            res.json({
                success: true,
                message: 'Transfer completed successfully',
                data,
            });
        } catch (error) {
            next(error);
        }
    }

    // Get transaction history
    static async getTransactions(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const data = await WalletService.getTransactions(userId as string, req.query);

            res.json({
                success: true,
                data,
            });
        } catch (error) {
            next(error);
        }
    }
}
