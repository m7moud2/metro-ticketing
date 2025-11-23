import { Router } from 'express';
import { AdminController } from '../controllers/admin.controller';
import { authenticate, authorize } from '../middlewares/auth';

const router = Router();

// All admin routes require authentication and ADMIN role
router.use(authenticate);
router.use(authorize('ADMIN'));

router.get('/stats', AdminController.getStats);
router.get('/revenue/weekly', AdminController.getWeeklyRevenue);
router.get('/users', AdminController.getUsers);
router.post('/users/:id/suspend', AdminController.suspendUser);
router.post('/users/:id/activate', AdminController.activateUser);

export default router;
