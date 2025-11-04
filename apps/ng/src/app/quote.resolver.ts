import { ActivatedRouteSnapshot, ResolveFn } from '@angular/router';
import { QuoteResponse } from 'shared-util-api';
import { inject } from '@angular/core';
import { Api } from './api/api';

export const quoteResolver: ResolveFn<QuoteResponse> = (
    route: ActivatedRouteSnapshot,
) => {
    const id = route.params['id'];
    const api = inject(Api);

    return api.getQuote$(id);
};
