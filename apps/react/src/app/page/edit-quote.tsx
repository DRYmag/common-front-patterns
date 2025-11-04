import { useParams, useNavigate } from 'react-router-dom';
import { useEffect, useState } from 'react';
import { useQuote } from '../api/use-quote';
import { api } from '../api/api';
import Card from '../shared/card';

export function EditQuote() {
    const { id } = useParams();
    const navigate = useNavigate();
    const { quote, isLoading } = useQuote(id ? parseInt(id, 10) : undefined);
    const [formData, setFormData] = useState({
        quote: '',
        author: '',
    });

    useEffect(() => {
        if (quote) {
            setFormData({
                quote: quote.quote,
                author: quote.author,
            });
        }
    }, [quote]);

    const handleChange = (
        e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>,
    ) => {
        const { name, value } = e.target;

        setFormData((prev) => ({
            ...prev,
            [name]: value,
        }));
    };

    const handleSubmit = async (e: React.FormEvent<HTMLFormElement>) => {
        e.preventDefault();

        if (quote) {
            await api.updateQuote({
                id: quote.id,
                quote: formData.quote,
                author: formData.author,
            });
        } else {
            await api.createQuote({
                quote: formData.quote,
                author: formData.author,
            });
        }

        navigate('/quote');
    };

    const handleDelete = async () => {
        if (!quote) return;

        await api.deleteQuote(quote.id);

        navigate('/quote');
    };

    if (isLoading) {
        return (
            <div className="p-4">
                <Card isPrimary>Chargement...</Card>
            </div>
        );
    }

    return (
        <div className="p-4">
            <h1 className="text-2xl font-bold border-b border-gray-200 pb-4 mb-4">
                {quote ? 'Modifier' : 'Créer'}
            </h1>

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
                        value={formData.quote}
                        onChange={handleChange}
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
                        value={formData.author}
                        onChange={handleChange}
                        required
                    />
                </div>

                <div className="flex justify-end gap-4">
                    {quote && (
                        <button
                            type="button"
                            className="bg-red-600 text-white px-4 py-2 rounded-md disabled:opacity-50"
                            onClick={handleDelete}
                        >
                            Supprimer
                        </button>
                    )}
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
