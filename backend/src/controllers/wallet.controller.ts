import { Request, Response, NextFunction } from 'express';
import prisma from '../config/database';
import { AppError } from '../middlewares/errorHandler';
import { AuthRequest } from '../middlewares/auth';
import { Decimal } from '@prisma/client/runtime/library';

export class WalletController {
    // Get wallet balance
    static async getBalance(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;

            const wallet = await prisma.wallet.findUnique({
                where: { userId },
                select: {
                    balance: true,
                    updatedAt: true,
                }
            });

            if (!wallet) {
                throw new AppError('Wallet not found', 404);
            }

            res.json({
                success: true,
                data: {
                    balance: wallet.balance.toNumber(),
                    lastUpdated: wallet.updatedAt,
                }
            });
        } catch (error) {
            next(error);
        }
    }

    // Recharge wallet
    static async recharge(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const { amount, paymentMethod, paymentRef } = req.body;

            if (!amount || amount <= 0) {
                throw new AppError('Invalid amount', 400);
            }

            // In production, verify payment with payment gateway here
            // For now, we'll simulate successful payment

            const result = await prisma.$transaction(async (tx) => {
                // Update wallet balance
                const wallet = await tx.wallet.update({
                    where: { userId },
                    data: {
                        balance: {
                            increment: amount
                        }
                    }
                });

                // Create transaction record
                const transaction = await tx.transaction.create({
                    data: {
                        userId: userId!,
                        type: 'WALLET_RECHARGE',
                        amount,
                        status: 'COMPLETED',
                        description: `Wallet recharge of ${amount} EGP`,
                        paymentMethod: paymentMethod || 'MOCK',
                        paymentRef: paymentRef || `REF-${Date.now()}`,
                    }
                });

                // Create revenue record
                await tx.revenue.create({
                    data: {
                        source: 'wallet_recharge',
                        amount: amount * 0.02, // 2% commission
                        metadata: {
                            transactionId: transaction.id,
                            userId,
                        }
                    }
                });

                return { wallet, transaction };
            });

            res.json({
                success: true,
                message: 'Wallet recharged successfully',
                data: {
                    newBalance: result.wallet.balance.toNumber(),
                    transaction: {
                        id: result.transaction.id,
                        amount: result.transaction.amount.toNumber(),
                        createdAt: result.transaction.createdAt,
                    }
                }
            });
        } catch (error) {
            next(error);
        }
    }

    // Transfer money
    static async transfer(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const senderId = req.user?.userId;
            const { recipientEmail, amount } = req.body;

            if (!recipientEmail || !amount || amount <= 0) {
                throw new AppError('Recipient email and valid amount are required', 400);
            }

            // Find recipient
            const recipient = await prisma.user.findUnique({
                where: { email: recipientEmail },
                select: { id: true, fullName: true }
            });

            if (!recipient) {
                throw new AppError('Recipient not found', 404);
            }

            if (recipient.id === senderId) {
                throw new AppError('Cannot transfer to yourself', 400);
            }

            // Check sender balance
            const senderWallet = await prisma.wallet.findUnique({
                where: { userId: senderId }
            });

            if (!senderWallet || senderWallet.balance.toNumber() < amount) {
                throw new AppError('Insufficient balance', 400);
            }

            const transferFee = 2; // 2 EGP transfer fee
            const totalAmount = amount + transferFee;

            if (senderWallet.balance.toNumber() < totalAmount) {
                throw new AppError(`Insufficient balance. Need ${totalAmount} EGP (including ${transferFee} EGP fee)`, 400);
            }

            // Perform transfer
            const result = await prisma.$transaction(async (tx) => {
                // Deduct from sender
                await tx.wallet.update({
                    where: { userId: senderId },
                    data: { balance: { decrement: totalAmount } }
                });

                // Add to recipient
                await tx.wallet.update({
                    where: { userId: recipient.id },
                    data: { balance: { increment: amount } }
                });

                // Create sender transaction
                const senderTx = await tx.transaction.create({
                    data: {
                        userId: senderId!,
                        type: 'TRANSFER_SENT',
                        amount: totalAmount,
                        status: 'COMPLETED',
                        description: `Transfer to ${recipient.fullName}`,
                        metadata: {
                            recipientId: recipient.id,
                            transferAmount: amount,
                            fee: transferFee,
                        }
                    }
                });

                // Create recipient transaction
                await tx.transaction.create({
                    data: {
                        userId: recipient.id,
                        type: 'TRANSFER_RECEIVED',
                        amount,
                        status: 'COMPLETED',
                        description: `Transfer from ${req.user?.email}`,
                        metadata: {
                            senderId,
                        }
                    }
                });

                // Create revenue record (transfer fee)
                await tx.revenue.create({
                    data: {
                        source: 'transfer',
                        amount: transferFee,
                        metadata: {
                            transactionId: senderTx.id,
                            senderId,
                            recipientId: recipient.id,
                        }
                    }
                });

                return senderTx;
            });

            res.json({
                success: true,
                message: 'Transfer completed successfully',
                data: {
                    transactionId: result.id,
                    amount,
                    fee: transferFee,
                    recipient: recipient.fullName,
                }
            });
        } catch (error) {
            next(error);
        }
    }

    // Get transaction history
    static async getTransactions(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const { page = 1, limit = 20, type } = req.query;

            const skip = (Number(page) - 1) * Number(limit);

            const where: any = { userId };
            if (type) {
                where.type = type;
            }

            const [transactions, total] = await Promise.all([
                prisma.transaction.findMany({
                    where,
                    orderBy: { createdAt: 'desc' },
                    take: Number(limit),
                    skip,
                    select: {
                        id: true,
                        type: true,
                        amount: true,
                        status: true,
                        description: true,
                        paymentMethod: true,
                        createdAt: true,
                        metadata: true,
                    }
                }),
                prisma.transaction.count({ where })
            ]);

            res.json({
                success: true,
                data: {
                    transactions: transactions.map(tx => ({
                        ...tx,
                        amount: tx.amount.toNumber(),
                    })),
                    pagination: {
                        page: Number(page),
                        limit: Number(limit),
                        total,
                        totalPages: Math.ceil(total / Number(limit)),
                    }
                }
            });
        } catch (error) {
            next(error);
        }
    }
}
