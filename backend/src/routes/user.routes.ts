import { Router } from 'express';
import { authenticate } from '../middlewares/auth';

const router = Router();

// Placeholder - user profile is handled in auth routes
router.use(authenticate);

router.get('/me', (req, res) => {
    res.redirect('/api/v1/auth/profile');
});

export default router;
