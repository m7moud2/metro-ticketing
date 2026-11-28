import { Response, NextFunction } from 'express';
import { TicketService } from '../services/ticket.service';
import { AuthRequest } from '../middlewares/auth';

export class TicketController {
    // Purchase ticket
    static async purchase(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const data = await TicketService.purchase(userId as string, req.body);

            res.status(201).json({
                success: true,
                message: 'Ticket purchased successfully',
                data,
            });
        } catch (error) {
            next(error);
        }
    }

    // Get user tickets
    static async getTickets(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const data = await TicketService.getTickets(userId as string, req.query);

            res.json({
                success: true,
                data,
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
            const data = await TicketService.getTicket(userId as string, id);

            res.json({
                success: true,
                data,
            });
        } catch (error) {
            next(error);
        }
    }

    // Validate ticket (for station gates)
    static async validate(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const data = await TicketService.validate(req.body);

            res.json({
                success: true,
                message: 'Ticket validated successfully',
                data,
            });
        } catch (error) {
            next(error);
        }
    }
}
