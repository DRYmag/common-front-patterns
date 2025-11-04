import { ref, watch } from 'vue';
import type { Ref } from 'vue';

export function useDebounce<T>(value: Ref<T>, delay = 300): Ref<T> {
    const debouncedValue = ref<T>(value.value) as Ref<T>;

    watch(value, (newValue) => {
        const timer = setTimeout(() => {
            debouncedValue.value = newValue;
        }, delay);

        return () => {
            clearTimeout(timer);
        };
    });

    return debouncedValue;
}

