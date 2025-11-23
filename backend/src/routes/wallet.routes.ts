import { Router } from 'express';
import { WalletController } from '../controllers/wallet.controller';
import { authenticate } from '../middlewares/auth';

const router = Router();

// All wallet routes require authentication
router.use(authenticate);

router.get('/balance', WalletController.getBalance);
router.post('/recharge', WalletController.recharge);
router.post('/transfer', WalletController.transfer);
router.get('/transactions', WalletController.getTransactions);

export default router;
