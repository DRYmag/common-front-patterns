import { createRouter, createWebHistory } from 'vue-router';
import ListQuote from '../app/views/ListQuote.vue';
import EditQuote from '../app/views/EditQuote.vue';

const router = createRouter({
    history: createWebHistory(import.meta.env.BASE_URL),
    routes: [
        {
            path: '/',
            redirect: '/quote',
        },
        {
            path: '/quote',
            name: 'quote-list',
            component: ListQuote,
        },
        {
            path: '/quote/new',
            name: 'quote-new',
            component: EditQuote,
        },
        {
            path: '/quote/:id',
            name: 'quote-edit',
            component: EditQuote,
        },
    ],
});

export default router;
