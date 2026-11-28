import prisma from '../config/database';

export class AdminService {
    static async getStats() {
        const [
            totalUsers,
            activeUsers,
            premiumUsers,
            totalRevenue,
            todayRevenue,
            totalTickets,
            activeTickets,
        ] = await Promise.all([
            prisma.user.count(),
            prisma.user.count({ where: { status: 'ACTIVE' } }),
            prisma.user.count({ where: { isPremium: true } }),
            prisma.revenue.aggregate({ _sum: { amount: true } }),
            prisma.revenue.aggregate({
                _sum: { amount: true },
                where: {
                    date: {
                        gte: new Date(new Date().setHours(0, 0, 0, 0))
                    }
                }
            }),
            prisma.ticket.count(),
            prisma.ticket.count({ where: { status: 'ACTIVE' } }),
        ]);

        return {
            users: {
                total: totalUsers,
                active: activeUsers,
                premium: premiumUsers,
            },
            revenue: {
                total: totalRevenue._sum.amount?.toNumber() || 0,
                today: todayRevenue._sum.amount?.toNumber() || 0,
            },
            tickets: {
                total: totalTickets,
                active: activeTickets,
            }
        };
    }

    static async getWeeklyRevenue() {
        const sevenDaysAgo = new Date();
        sevenDaysAgo.setDate(sevenDaysAgo.getDate() - 7);

        const revenues = await prisma.revenue.findMany({
            where: {
                date: {
                    gte: sevenDaysAgo
                }
            },
            orderBy: { date: 'asc' }
        });

        // Initialize daily revenue for all days
        const days = ['الأحد', 'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'];
        const dailyRevenue: Record<string, number> = {};

        // Initialize all days with 0
        days.forEach(day => {
            dailyRevenue[day] = 0;
        });

        // Sum revenues by day
        revenues.forEach((rev: any) => {
            const dayIndex = rev.date.getDay();
            const dayName = days[dayIndex];
            if (dayName) {
                dailyRevenue[dayName] += rev.amount.toNumber();
            }
        });

        return dailyRevenue;
    }

    static async getUsers(query: any) {
        const { page = 1, limit = 20, status, role } = query;
        const skip = (Number(page) - 1) * Number(limit);

        const where: any = {};
        if (status) where.status = status;
        if (role) where.role = role;

        const [users, total] = await Promise.all([
            prisma.user.findMany({
                where,
                select: {
                    id: true,
                    email: true,
                    fullName: true,
                    phone: true,
                    role: true,
                    status: true,
                    isPremium: true,
                    createdAt: true,
                    lastLoginAt: true,
                },
                orderBy: { createdAt: 'desc' },
                take: Number(limit),
                skip,
            }),
            prisma.user.count({ where })
        ]);

        return {
            users,
            pagination: {
                page: Number(page),
                limit: Number(limit),
                total,
                totalPages: Math.ceil(total / Number(limit)),
            }
        };
    }

    static async updateStatus(userId: string, newStatus: 'ACTIVE' | 'SUSPENDED') {
        const user = await prisma.user.update({
            where: { id: userId },
            data: { status: newStatus },
            select: {
                id: true,
                email: true,
                fullName: true,
                status: true,
            }
        });

        return user;
    }
}
