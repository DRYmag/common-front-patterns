<script setup lang="ts">
import { ref } from 'vue';
import { RouterLink } from 'vue-router';
import Card from '../components/Card.vue';
import { useQuotes } from '../composables/useQuotes';
import { useDebounce } from '../composables/useDebounce';

const search = ref('');
const debouncedSearch = useDebounce(search, 300);
const { quotes, isLoading } = useQuotes(debouncedSearch);
</script>

<template>
    <div class="p-4">
        <h1
            class="text-2xl font-bold border-b border-gray-200 pb-4 mb-4 flex items-center justify-between"
        >
            Citations
            <RouterLink to="/quote/new" class="text-lime-600 font-normal text-lg">
                Ajouter
            </RouterLink>
        </h1>

        <input
            type="text"
            class="block w-full mb-4 p-2 border border-gray-300 rounded-md"
            placeholder="Rechercher une citation"
            v-model="search"
        />

        <Card v-if="isLoading" isPrimary>
            Chargement des citations en cours...
        </Card>

        <Card v-else-if="quotes.length === 0"> Aucune citation trouvée </Card>

        <div v-else class="space-y-2">
            <RouterLink
                v-for="quote in quotes"
                :key="quote.id"
                :to="`/quote/${quote.id}`"
                class="block"
            >
                <Card>
                    <div class="text-lg mb-2">{{ quote.quote }}</div>
                    <div class="text-lime-700">{{ quote.author }}</div>
                </Card>
            </RouterLink>
        </div>
    </div>
</template>

