import { useState } from 'react';
import type { QuoteResponse } from 'shared-util-api';
import { Card } from '../shared/card';
import { useQuotes } from '../api/use-quotes';
import { useDebounce } from '../shared/use-debounce';
import { NavLink } from 'react-router-dom';

export function ListQuote() {
    return (
        <div className="p-4">
            <h1 className="text-2xl font-bold border-b border-gray-200 pb-4 mb-4 flex items-center justify-between">
                Citations
            </h1>

            <input
                type="text"
                className="block w-full mb-4 p-2 border border-gray-300 rounded-md"
                placeholder="Rechercher une citation"
            />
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
    // TODO
}

export default ListQuote;
