import { useEffect, useState } from 'react';

export default function useDelayedLoading(isLoading, delayMs = 150) {
    const [showLoading, setShowLoading] = useState(false);

    useEffect(() => {
        if (!isLoading) {
            setShowLoading(false);
            return;
        }

        const timer = setTimeout(() => {
            setShowLoading(true);
        }, delayMs);

        return () => clearTimeout(timer);
    }, [isLoading, delayMs]);

    return showLoading;
}