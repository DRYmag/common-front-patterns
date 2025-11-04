import { useEffect, useState } from 'react';
import type { QuoteResponse } from 'shared-util-api';
import { api } from './api';

export function useQuotes(search = '') {
    const [quotes, setQuotes] = useState<QuoteResponse[]>([]);
    const [isLoading, setIsLoading] = useState(true);

    useEffect(() => {
        let isCancelled = false;

        const fetchQuotes = async () => {
            setIsLoading(true);

            try {
                const data = await api.getQuotes(search);

                if (!isCancelled) {
                    setQuotes(data);
                }
            } finally {
                if (!isCancelled) {
                    setIsLoading(false);
                }
            }
        };

        fetchQuotes();

        return () => {
            isCancelled = true;
        };
    }, [search]);

    return { quotes, isLoading };
}
