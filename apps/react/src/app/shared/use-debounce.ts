import { useEffect, useState } from 'react';

export function useDebounce<Value>(value: Value, delay = 300): Value {
    const [debouncedValue, setDebouncedValue] = useState<Value>(value);

    useEffect(() => {
        const timer = setTimeout(() => {
            setDebouncedValue(value);
        }, delay);

        return () => {
            clearTimeout(timer);
        };
    }, [value, delay]);

    return debouncedValue;
}
