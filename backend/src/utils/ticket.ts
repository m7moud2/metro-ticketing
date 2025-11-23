import crypto from 'crypto';

export const generateQRCode = (): string => {
    return `METRO-${Date.now()}-${crypto.randomBytes(8).toString('hex').toUpperCase()}`;
};

export const calculateTicketPrice = (fromStation: string, toStation: string): number => {
    // Simplified pricing logic
    // In production, this should query the Pricing table

    // For now, base price + distance multiplier
    const basePrice = 5;
    const stationDistance = Math.abs(fromStation.length - toStation.length); // Mock distance

    return basePrice + (stationDistance * 0.5);
};

export const getTicketExpiry = (type: 'SINGLE' | 'RETURN'): Date => {
    const now = new Date();

    if (type === 'SINGLE') {
        // Single tickets expire in 24 hours
        return new Date(now.getTime() + 24 * 60 * 60 * 1000);
    } else {
        // Return tickets expire in 7 days
        return new Date(now.getTime() + 7 * 24 * 60 * 60 * 1000);
    }
};
