import { HttpClient } from '@angular/common/http';
import { inject, Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { CreateQuote, QuoteResponse, UpdateQuote } from 'shared-util-api';

@Injectable({
    providedIn: 'root',
})
export class Api {
    private readonly apiUrl = 'http://localhost:3000/api';

    private readonly http = inject(HttpClient);

    public createQuote$(quote: CreateQuote): Observable<QuoteResponse> {
        return this.http.post<QuoteResponse>(`${this.apiUrl}/quotes`, quote);
    }

    public deleteQuote$(id: QuoteResponse['id']): Observable<void> {
        return this.http.delete<void>(`${this.apiUrl}/quotes/${id}`);
    }

    public getQuotes$(search = ''): Observable<QuoteResponse[]> {
        return this.http.get<QuoteResponse[]>(`${this.apiUrl}/quotes`, {
            params: { search },
        });
    }

    public getQuote$(id: QuoteResponse['id']): Observable<QuoteResponse> {
        return this.http.get<QuoteResponse>(`${this.apiUrl}/quotes/${id}`);
    }

    public updateQuote$(
        quote: UpdateQuote,
    ): Observable<QuoteResponse> {
        return this.http.put<QuoteResponse>(
            `${this.apiUrl}/quotes/${quote.id}`,
            quote,
        );
    }
}
