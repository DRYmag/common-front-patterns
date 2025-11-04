import { useState } from 'react';
import type { QuoteResponse } from 'shared-util-api';
import { Card } from '../shared/card';
import { useQuotes } from '../api/use-quotes';
import { useDebounce } from '../shared/use-debounce';
import { NavLink } from 'react-router-dom';

export function ListQuote() {
    const [search, setSearch] = useState('');
    const debouncedSearch = useDebounce(search, 300);
    const { quotes, isLoading } = useQuotes(debouncedSearch);

    return (
        <div className="p-4">
            <h1 className="text-2xl font-bold border-b border-gray-200 pb-4 mb-4 flex items-center justify-between">
                Citations
                <NavLink
                    to="/quote/new"
                    className="text-lime-600 font-normal text-lg"
                >
                    Ajouter
                </NavLink>
            </h1>

            <input
                type="text"
                className="block w-full mb-4 p-2 border border-gray-300 rounded-md"
                placeholder="Rechercher une citation"
                value={search}
                onChange={(e) => setSearch(e.target.value)}
            />

            <Quotes isLoading={isLoading} quotes={quotes} />
        </div>
    );
}

function Quotes({
    isLoading,
    quotes,
}: {
    isLoading: boolean;
    quotes: QuoteResponse[];
}) {
    if (isLoading) {
        return <Card isPrimary>Chargement des citations en cours...</Card>;
    }

    if (quotes.length === 0) {
        return <Card>Aucune citation trouvée</Card>;
    }

    return (
        <div className="space-y-2">
            {quotes.map((quote) => (
                <NavLink
                    to={`/quote/${quote.id}`}
                    key={quote.id}
                    className="block"
                >
                    <Card>
                        <div className="text-lg mb-2">{quote.quote}</div>
                        <div className="text-lime-700">{quote.author}</div>
                    </Card>
                </NavLink>
            ))}
        </div>
    );
}

export default ListQuote;
