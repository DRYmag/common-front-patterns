<script setup lang="ts">
import { ref, computed, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useQuote } from '../composables/useQuote';
import { api } from '../api/api';
import Card from '../components/Card.vue';

const route = useRoute();
const router = useRouter();

const id = computed(() => {
    const routeId = route.params.id;
    return routeId ? parseInt(routeId as string, 10) : undefined;
});

const { quote, isLoading } = useQuote(id);

const formData = ref({
    quote: '',
    author: '',
});

watch(quote, (newQuote) => {
    if (newQuote) {
        formData.value = {
            quote: newQuote.quote,
            author: newQuote.author,
        };
    }
});

const handleSubmit = async () => {
    if (quote.value) {
        await api.updateQuote({
            id: quote.value.id,
            quote: formData.value.quote,
            author: formData.value.author,
        });
    } else {
        await api.createQuote({
            quote: formData.value.quote,
            author: formData.value.author,
        });
    }

    router.push('/quote');
};

const handleDelete = async () => {
    if (!quote.value) return;

    await api.deleteQuote(quote.value.id);
    router.push('/quote');
};
</script>

<template>
    <div class="p-4">
        <Card v-if="isLoading" isPrimary> Chargement... </Card>

        <template v-else>
            <h1 class="text-2xl font-bold border-b border-gray-200 pb-4 mb-4">
                {{ quote ? 'Modifier' : 'Créer' }}
            </h1>

            <form @submit.prevent="handleSubmit">
                <div class="mb-4">
                    <label class="block font-bold" for="quote"> Citation </label>
                    <textarea
                        class="w-full border border-gray-300 rounded-md p-2 [&:user-invalid]:border-red-600"
                        id="quote"
                        name="quote"
                        rows="5"
                        v-model="formData.quote"
                        required
                    />
                </div>

                <div class="mb-8">
                    <label class="block font-bold" for="author"> Auteur </label>
                    <input
                        class="w-full border border-gray-300 rounded-md p-2 [&:user-invalid]:border-red-600"
                        id="author"
                        name="author"
                        type="text"
                        v-model="formData.author"
                        required
                    />
                </div>

                <div class="flex justify-end gap-4">
                    <button
                        v-if="quote"
                        type="button"
                        class="bg-red-600 text-white px-4 py-2 rounded-md disabled:opacity-50"
                        @click="handleDelete"
                    >
                        Supprimer
                    </button>
                    <button
                        type="submit"
                        class="bg-lime-600 text-white px-4 py-2 rounded-md disabled:opacity-50"
                    >
                        Enregistrer
                    </button>
                </div>
            </form>
        </template>
    </div>
</template>

