import prisma from '../config/database';
import { hashPassword, comparePassword } from '../utils/password';
import { generateToken } from '../utils/jwt';
import { AppError } from '../middlewares/errorHandler';

export class AuthService {
    static async register(data: any) {
        const { email, phone, password, fullName } = data;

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

        return { user, token };
    }

    static async login(data: any) {
        const { email, password } = data;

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

        return { user: userWithoutPassword, token };
    }

    static async getProfile(userId: string) {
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

        return user;
    }

    static async updateProfile(userId: string, data: any) {
        const { fullName, phone, dateOfBirth, avatar } = data;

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

        return updatedUser;
    }

    static async changePassword(userId: string, data: any) {
        const { currentPassword, newPassword } = data;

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

        return true;
    }
}
