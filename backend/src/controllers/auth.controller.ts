import { Request, Response, NextFunction } from 'express';
import { AuthService } from '../services/auth.service';
import { AuthRequest } from '../middlewares/auth';

export class AuthController {
    // Register new user
    static async register(req: Request, res: Response, next: NextFunction) {
        try {
            const data = await AuthService.register(req.body);

            res.status(201).json({
                success: true,
                message: 'User registered successfully',
                data,
            });
        } catch (error) {
            next(error);
        }
    }

    // Login
    static async login(req: Request, res: Response, next: NextFunction) {
        try {
            const data = await AuthService.login(req.body);

            res.json({
                success: true,
                message: 'Login successful',
                data,
            });
        } catch (error) {
            next(error);
        }
    }

    // Get current user profile
    static async getProfile(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const data = await AuthService.getProfile(userId as string);

            res.json({
                success: true,
                data,
            });
        } catch (error) {
            next(error);
        }
    }

    // Update profile
    static async updateProfile(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const data = await AuthService.updateProfile(userId as string, req.body);

            res.json({
                success: true,
                message: 'Profile updated successfully',
                data,
            });
        } catch (error) {
            next(error);
        }
    }

    // Change password
    static async changePassword(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            await AuthService.changePassword(userId as string, req.body);

            res.json({
                success: true,
                message: 'Password changed successfully',
            });
        } catch (error) {
            next(error);
        }
    }
}
