import { ref, watch } from 'vue';
import type { Ref } from 'vue';
import type { QuoteResponse } from 'shared-util-api';
import { api } from '../api/api';

export function useQuote(id: Ref<number | undefined>) {
    const quote = ref<QuoteResponse | null>(null);
    const isLoading = ref(false);

    const fetchQuote = async () => {
        if (!id.value) {
            quote.value = null;
            isLoading.value = false;
            return;
        }

        isLoading.value = true;

        try {
            const data = await api.getQuote(id.value);
            quote.value = data;
        } finally {
            isLoading.value = false;
        }
    };

    // Fetch quote when id changes
    watch(id, fetchQuote, { immediate: true });

    return { quote, isLoading, fetchQuote };
}

