import { useEffect, useState } from 'react';
import type { QuoteResponse } from 'shared-util-api';
import { api } from './api';

export function useQuote(id?: number) {
    const [quote, setQuote] = useState<QuoteResponse | null>(null);
    const [isLoading, setIsLoading] = useState(false);

    useEffect(() => {
        if (!id) {
            setQuote(null);
            setIsLoading(false);
            return;
        }

        let isCancelled = false;

        const fetchQuote = async () => {
            setIsLoading(true);

            try {
                const data = await api.getQuote(id);
                if (!isCancelled) {
                    setQuote(data);
                }
            } finally {
                if (!isCancelled) {
                    setIsLoading(false);
                }
            }
        };

        fetchQuote();

        return () => {
            isCancelled = true;
        };
    }, [id]);

    return { quote, isLoading };
}
