import { Injectable, NotFoundException } from '@nestjs/common';
import type { CreateQuote, QuoteResponse, UpdateQuote } from 'shared-util-api';

@Injectable()
export class QuotesService {
    private quotes: QuoteResponse[] = [
        {
            id: 1,
            quote: "La vie est ce qui arrive pendant que vous êtes occupé à faire d'autres projets.",
            author: 'John Lennon',
        },
        {
            id: 2,
            quote: "L'imagination est plus importante que le savoir.",
            author: 'Albert Einstein',
        },
        {
            id: 3,
            quote: 'Soyez le changement que vous voulez voir dans le monde.',
            author: 'Gandhi',
        },
        {
            id: 4,
            quote: "Le succès n'est pas final, l'échec n'est pas fatal : c'est le courage de continuer qui compte.",
            author: 'Winston Churchill',
        },
        {
            id: 5,
            quote: "La seule façon de faire du bon travail est d'aimer ce que vous faites.",
            author: 'Steve Jobs',
        },
        {
            id: 6,
            quote: 'Ce que nous pensons, nous le devenons.',
            author: 'Bouddha',
        },
        {
            id: 7,
            quote: "L'avenir appartient à ceux qui croient en la beauté de leurs rêves.",
            author: 'Eleanor Roosevelt',
        },
        {
            id: 8,
            quote: "Dans vingt ans, vous serez plus déçu par les choses que vous n'avez pas faites que par celles que vous avez faites.",
            author: 'Mark Twain',
        },
        {
            id: 9,
            quote: 'Le meilleur moment pour planter un arbre était il y a 20 ans. Le deuxième meilleur moment est maintenant.',
            author: 'Proverbe chinois',
        },
        {
            id: 10,
            quote: "On ne voit bien qu'avec le cœur. L'essentiel est invisible pour les yeux.",
            author: 'Antoine de Saint-Exupéry',
        },
    ];

    private nextId = this.quotes.length + 1;

    public findAll(search?: string): QuoteResponse[] {
        return this.quotes
            .filter(
                (q) =>
                    q.quote
                        .toLowerCase()
                        .includes(search?.toLowerCase() || '') ||
                    q.author
                        .toLowerCase()
                        .includes(search?.toLowerCase() || ''),
            )
            .sort((a, b) => {
                const compareAuthor = a.author.localeCompare(b.author);
                return compareAuthor === 0
                    ? a.quote.localeCompare(b.quote)
                    : compareAuthor;
            });
    }

    public findOne(id: number): QuoteResponse {
        const quote = this.quotes.find((q) => q.id === id);
        if (!quote) {
            throw new NotFoundException(`Quote ${id} not found`);
        }
        return quote;
    }

    public create(dto: CreateQuote): QuoteResponse {
        const created: QuoteResponse = {
            id: this.nextId++,
            quote: dto.quote,
            author: dto.author,
        };
        this.quotes.push(created);
        return created;
    }

    public update(id: number, dto: UpdateQuote): QuoteResponse {
        const current = this.findOne(id);
        const updated: QuoteResponse = {
            ...current,
            ...dto,
        };
        const idx = this.quotes.findIndex((q) => q.id === id);
        this.quotes[idx] = updated;
        return updated;
    }

    public remove(id: number): void {
        const idx = this.quotes.findIndex((q) => q.id === id);
        if (idx === -1) {
            throw new NotFoundException(`Quote ${id} not found`);
        }
        this.quotes.splice(idx, 1);
    }
}
