import { Router } from 'express';
import { TicketController } from '../controllers/ticket.controller';
import { authenticate } from '../middlewares/auth';

const router = Router();

// All routes require authentication
router.use(authenticate);

router.post('/purchase', TicketController.purchase);
router.get('/', TicketController.getTickets);
router.get('/:id', TicketController.getTicket);
router.post('/validate', TicketController.validate);

export default router;
