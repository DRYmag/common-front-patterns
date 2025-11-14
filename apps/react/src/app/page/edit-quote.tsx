import { useParams, useNavigate } from 'react-router-dom';
import { useEffect, useState } from 'react';
import { useQuote } from '../api/use-quote';
import { api } from '../api/api';
import Card from '../shared/card';

export function EditQuote() {
    const handleChange = (
        e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>,
    ) => {
        // TODO
    };

    const handleSubmit = async (e: React.FormEvent<HTMLFormElement>) => {
        // TODO
    };

    const handleDelete = async () => {
        // TODO
    };

    return (
        <div className="p-4">
            <h1 className="text-2xl font-bold border-b border-gray-200 pb-4 mb-4">a</h1>

            <form onSubmit={handleSubmit}>
                <div className="mb-4">
                    <label className="block font-bold" htmlFor="quote">
                        Citation
                    </label>
                    <textarea
                        className="w-full border border-gray-300 rounded-md p-2 [&:user-invalid]:border-red-600"
                        id="quote"
                        name="quote"
                        rows={5}
                        required
                    />
                </div>

                <div className="mb-8">
                    <label className="block font-bold" htmlFor="author">
                        Auteur
                    </label>
                    <input
                        className="w-full border border-gray-300 rounded-md p-2 [&:user-invalid]:border-red-600"
                        id="author"
                        name="author"
                        type="text"
                        required
                    />
                </div>

                <div className="flex justify-end gap-4">
                    <button
                        type="button"
                        className="bg-red-600 text-white px-4 py-2 rounded-md disabled:opacity-50"
                    >
                        Supprimer
                    </button>
                    <button
                        type="submit"
                        className="bg-lime-600 text-white px-4 py-2 rounded-md disabled:opacity-50"
                    >
                        Enregistrer
                    </button>
                </div>
            </form>
        </div>
    );
}

export default EditQuote;
