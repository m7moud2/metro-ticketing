import { Request, Response, NextFunction } from 'express';
import prisma from '../config/database';
import { hashPassword, comparePassword } from '../utils/password';
import { generateToken } from '../utils/jwt';
import { AppError } from '../middlewares/errorHandler';
import { AuthRequest } from '../middlewares/auth';

export class AuthController {
    // Register new user
    static async register(req: Request, res: Response, next: NextFunction) {
        try {
            const { email, phone, password, fullName } = req.body;

            // Validation
            if (!email || !password || !fullName) {
                throw new AppError('Email, password, and full name are required', 400);
            }

            // Check if user exists
            const existingUser = await prisma.user.findFirst({
                where: {
                    OR: [
                        { email },
                        ...(phone ? [{ phone }] : [])
                    ]
                }
            });

            if (existingUser) {
                throw new AppError('User with this email or phone already exists', 409);
            }

            // Hash password
            const hashedPassword = await hashPassword(password);

            // Create user and wallet in transaction
            const user = await prisma.$transaction(async (tx) => {
                const newUser = await tx.user.create({
                    data: {
                        email,
                        phone,
                        password: hashedPassword,
                        fullName,
                        role: 'USER',
                        status: 'ACTIVE',
                    },
                    select: {
                        id: true,
                        email: true,
                        fullName: true,
                        phone: true,
                        role: true,
                        isPremium: true,
                        createdAt: true,
                    }
                });

                // Create wallet for user
                await tx.wallet.create({
                    data: {
                        userId: newUser.id,
                        balance: 0,
                    }
                });

                return newUser;
            });

            // Generate token
            const token = generateToken({
                userId: user.id,
                email: user.email,
                role: user.role,
            });

            res.status(201).json({
                success: true,
                message: 'User registered successfully',
                data: {
                    user,
                    token,
                }
            });
        } catch (error) {
            next(error);
        }
    }

    // Login
    static async login(req: Request, res: Response, next: NextFunction) {
        try {
            const { email, password } = req.body;

            if (!email || !password) {
                throw new AppError('Email and password are required', 400);
            }

            // Find user
            const user = await prisma.user.findUnique({
                where: { email },
                select: {
                    id: true,
                    email: true,
                    password: true,
                    fullName: true,
                    phone: true,
                    role: true,
                    status: true,
                    isPremium: true,
                    premiumUntil: true,
                }
            });

            if (!user) {
                throw new AppError('Invalid email or password', 401);
            }

            // Check if user is suspended
            if (user.status === 'SUSPENDED') {
                throw new AppError('Account is suspended. Contact support.', 403);
            }

            if (user.status === 'DELETED') {
                throw new AppError('Account not found', 404);
            }

            // Verify password
            const isPasswordValid = await comparePassword(password, user.password);
            if (!isPasswordValid) {
                throw new AppError('Invalid email or password', 401);
            }

            // Update last login
            await prisma.user.update({
                where: { id: user.id },
                data: { lastLoginAt: new Date() }
            });

            // Generate token
            const token = generateToken({
                userId: user.id,
                email: user.email,
                role: user.role,
            });

            // Remove password from response
            const { password: _, ...userWithoutPassword } = user;

            res.json({
                success: true,
                message: 'Login successful',
                data: {
                    user: userWithoutPassword,
                    token,
                }
            });
        } catch (error) {
            next(error);
        }
    }

    // Get current user profile
    static async getProfile(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;

            const user = await prisma.user.findUnique({
                where: { id: userId },
                select: {
                    id: true,
                    email: true,
                    phone: true,
                    fullName: true,
                    avatar: true,
                    dateOfBirth: true,
                    role: true,
                    status: true,
                    isPremium: true,
                    premiumUntil: true,
                    createdAt: true,
                    lastLoginAt: true,
                    wallet: {
                        select: {
                            balance: true,
                        }
                    }
                }
            });

            if (!user) {
                throw new AppError('User not found', 404);
            }

            res.json({
                success: true,
                data: user,
            });
        } catch (error) {
            next(error);
        }
    }

    // Update profile
    static async updateProfile(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const { fullName, phone, dateOfBirth, avatar } = req.body;

            const updatedUser = await prisma.user.update({
                where: { id: userId },
                data: {
                    ...(fullName && { fullName }),
                    ...(phone && { phone }),
                    ...(dateOfBirth && { dateOfBirth: new Date(dateOfBirth) }),
                    ...(avatar && { avatar }),
                },
                select: {
                    id: true,
                    email: true,
                    phone: true,
                    fullName: true,
                    avatar: true,
                    dateOfBirth: true,
                    role: true,
                    isPremium: true,
                }
            });

            res.json({
                success: true,
                message: 'Profile updated successfully',
                data: updatedUser,
            });
        } catch (error) {
            next(error);
        }
    }

    // Change password
    static async changePassword(req: AuthRequest, res: Response, next: NextFunction) {
        try {
            const userId = req.user?.userId;
            const { currentPassword, newPassword } = req.body;

            if (!currentPassword || !newPassword) {
                throw new AppError('Current password and new password are required', 400);
            }

            if (newPassword.length < 6) {
                throw new AppError('New password must be at least 6 characters', 400);
            }

            // Get user with password
            const user = await prisma.user.findUnique({
                where: { id: userId },
                select: { password: true }
            });

            if (!user) {
                throw new AppError('User not found', 404);
            }

            // Verify current password
            const isPasswordValid = await comparePassword(currentPassword, user.password);
            if (!isPasswordValid) {
                throw new AppError('Current password is incorrect', 401);
            }

            // Hash new password
            const hashedPassword = await hashPassword(newPassword);

            // Update password
            await prisma.user.update({
                where: { id: userId },
                data: { password: hashedPassword }
            });

            res.json({
                success: true,
                message: 'Password changed successfully',
            });
        } catch (error) {
            next(error);
        }
    }
}
