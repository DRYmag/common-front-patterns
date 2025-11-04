<script setup lang="ts">
import { computed } from 'vue';

const props = withDefaults(
    defineProps<{
        isPrimary?: boolean;
    }>(),
    {
        isPrimary: false,
    }
);

const cardClasses = computed(() => {
    const baseClasses = 'block p-4 rounded-md border border-gray-300';
    return props.isPrimary
        ? `${baseClasses} bg-lime-600 border-lime-600 text-white`
        : baseClasses;
});
</script>

<template>
    <div :class="cardClasses">
        <slot />
    </div>
</template>

