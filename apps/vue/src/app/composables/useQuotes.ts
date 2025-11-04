import { ref, watch } from 'vue';
import type { QuoteResponse } from 'shared-util-api';
import { api } from '../api/api';

export function useQuotes(search = ref('')) {
    const quotes = ref<QuoteResponse[]>([]);
    const isLoading = ref(true);

    const fetchQuotes = async () => {
        isLoading.value = true;

        try {
            const data = await api.getQuotes(search.value);
            quotes.value = data;
        } finally {
            isLoading.value = false;
        }
    };

    // Fetch quotes when search changes
    watch(search, fetchQuotes, { immediate: true });

    return { quotes, isLoading, fetchQuotes };
}

