import type { CreateQuote, QuoteResponse, UpdateQuote } from 'shared-util-api';
import axios from 'axios';

axios.defaults.baseURL = 'http://localhost:3000/api';

export const api = {
    createQuote(quote: CreateQuote): Promise<QuoteResponse> {
        return axios.post('/quotes', quote).then((response) => response.data);
    },
    deleteQuote(id: QuoteResponse['id']): Promise<void> {
        return axios.delete(`/quotes/${id}`).then((response) => response.data);
    },
    getQuotes(search = ''): Promise<QuoteResponse[]> {
        return axios
            .get('/quotes', { params: { search } })
            .then((response) => response.data);
    },
    getQuote(id: QuoteResponse['id']): Promise<QuoteResponse> {
        return axios.get(`/quotes/${id}`).then((response) => response.data);
    },
    updateQuote(quote: UpdateQuote): Promise<QuoteResponse> {
        return axios
            .put(`/quotes/${quote.id}`, quote)
            .then((response) => response.data);
    },
};

