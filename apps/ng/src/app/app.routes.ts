import { Route } from '@angular/router';
import { ListQuote } from './page/list-quote/list-quote';
import { EditQuote } from './page/edit-quote/edit-quote';
import { quoteResolver } from './quote.resolver';

export const appRoutes: Route[] = [
    {
        path: '',
        redirectTo: 'quote',
        pathMatch: 'full',
    },
    {
        path: 'quote',
        children: [
            {
                path: '',
                component: ListQuote,
            },
            {
                path: 'new',
                component: EditQuote,
            },
            {
                path: ':id',
                resolve: {
                    quote: quoteResolver,
                },
                children: [
                    {
                        path: '',
                        component: EditQuote,
                    },
                ],
            },
        ],
    },
];
