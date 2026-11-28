import { Router } from 'express';
import { authenticate } from '../middlewares/auth';

const router = Router();

// Placeholder for subscription routes
// Will be implemented when needed

router.use(authenticate);

router.get('/', (_req, res) => {
    res.json({
        success: true,
        message: 'Subscriptions feature coming soon',
        data: []
    });
});

export default router;
