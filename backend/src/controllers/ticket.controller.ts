import { Request, Response, NextFunction } from 'express';
import prisma from '../config/database';
import { AppError } from '../middlewares/errorHandler';
import { AuthRequest } from '../middlewares/auth';
import { generateQRCode, calculateTicketPrice, getTicketExpiry } from '../utils/ticket';

export class TicketController {
    // Purchase ticket
    static async purchase(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const { fromStation, toStation, type = 'SINGLE' } = req.body;

            if (!fromStation || !toStation) {
                throw new AppError('From and to stations are required', 400);
            }

            if (fromStation === toStation) {
                throw new AppError('From and to stations cannot be the same', 400);
            }

            // Calculate price
            const price = calculateTicketPrice(fromStation, toStation);
            const commission = price * 0.05; // 5% commission

            // Check wallet balance
            const wallet = await prisma.wallet.findUnique({
                where: { userId }
            });

            if (!wallet || wallet.balance.toNumber() < price) {
                throw new AppError('Insufficient balance', 400);
            }

            // Generate QR code
            const qrCode = generateQRCode();
            const expiresAt = getTicketExpiry(type);

            // Create ticket and update wallet
            const result = await prisma.$transaction(async (tx) => {
                // Deduct from wallet
                await tx.wallet.update({
                    where: { userId },
                    data: { balance: { decrement: price } }
                });

                // Create ticket
                const ticket = await tx.ticket.create({
                    data: {
                        userId: userId!,
                        type,
                        fromStation,
                        toStation,
                        price,
                        qrCode,
                        expiresAt,
                        status: 'ACTIVE',
                    }
                });

                // Create transaction record
                await tx.transaction.create({
                    data: {
                        userId: userId!,
                        type: 'TICKET_PURCHASE',
                        amount: price,
                        status: 'COMPLETED',
                        description: `Ticket from ${fromStation} to ${toStation}`,
                        metadata: {
                            ticketId: ticket.id,
                            type,
                        }
                    }
                });

                // Create revenue record
                await tx.revenue.create({
                    data: {
                        source: 'ticket',
                        amount: commission,
                        metadata: {
                            ticketId: ticket.id,
                            userId,
                        }
                    }
                });

                return ticket;
            });

            res.status(201).json({
                success: true,
                message: 'Ticket purchased successfully',
                data: {
                    id: result.id,
                    type: result.type,
                    fromStation: result.fromStation,
                    toStation: result.toStation,
                    price: result.price.toNumber(),
                    qrCode: result.qrCode,
                    status: result.status,
                    purchasedAt: result.purchasedAt,
                    expiresAt: result.expiresAt,
                }
            });
        } catch (error) {
            next(error);
        }
    }

    // Get user tickets
    static async getTickets(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const { status, page = 1, limit = 20 } = req.query;

            const skip = (Number(page) - 1) * Number(limit);

            const where: any = { userId };
            if (status) {
                where.status = status;
            }

            const [tickets, total] = await Promise.all([
                prisma.ticket.findMany({
                    where,
                    orderBy: { purchasedAt: 'desc' },
                    take: Number(limit),
                    skip,
                    select: {
                        id: true,
                        type: true,
                        fromStation: true,
                        toStation: true,
                        price: true,
                        qrCode: true,
                        status: true,
                        purchasedAt: true,
                        usedAt: true,
                        expiresAt: true,
                    }
                }),
                prisma.ticket.count({ where })
            ]);

            res.json({
                success: true,
                data: {
                    tickets: tickets.map(ticket => ({
                        ...ticket,
                        price: ticket.price.toNumber(),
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

    // Get single ticket
    static async getTicket(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const { id } = req.params;

            const ticket = await prisma.ticket.findFirst({
                where: {
                    id,
                    userId,
                },
                select: {
                    id: true,
                    type: true,
                    fromStation: true,
                    toStation: true,
                    price: true,
                    qrCode: true,
                    status: true,
                    purchasedAt: true,
                    usedAt: true,
                    expiresAt: true,
                }
            });

            if (!ticket) {
                throw new AppError('Ticket not found', 404);
            }

            res.json({
                success: true,
                data: {
                    ...ticket,
                    price: ticket.price.toNumber(),
                }
            });
        } catch (error) {
            next(error);
        }
    }

    // Validate ticket (for station gates)
    static async validate(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const { qrCode } = req.body;

            if (!qrCode) {
                throw new AppError('QR code is required', 400);
            }

            const ticket = await prisma.ticket.findUnique({
                where: { qrCode },
                include: {
                    user: {
                        select: {
                            fullName: true,
                            email: true,
                        }
                    }
                }
            });

            if (!ticket) {
                throw new AppError('Invalid ticket', 404);
            }

            // Check if already used
            if (ticket.status === 'USED') {
                throw new AppError('Ticket already used', 400);
            }

            // Check if expired
            if (ticket.status === 'EXPIRED' || new Date() > ticket.expiresAt) {
                await prisma.ticket.update({
                    where: { id: ticket.id },
                    data: { status: 'EXPIRED' }
                });
                throw new AppError('Ticket has expired', 400);
            }

            // Mark as used
            const updatedTicket = await prisma.ticket.update({
                where: { id: ticket.id },
                data: {
                    status: 'USED',
                    usedAt: new Date(),
                }
            });

            res.json({
                success: true,
                message: 'Ticket validated successfully',
                data: {
                    ticket: {
                        id: updatedTicket.id,
                        type: updatedTicket.type,
                        fromStation: updatedTicket.fromStation,
                        toStation: updatedTicket.toStation,
                        usedAt: updatedTicket.usedAt,
                    },
                    user: {
                        name: ticket.user.fullName,
                        email: ticket.user.email,
                    }
                }
            });
        } catch (error) {
            next(error);
        }
    }
}
