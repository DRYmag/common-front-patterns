import { Component, inject, signal } from '@angular/core';
import { toObservable, toSignal } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { Card } from '../../shared/card/card';
import { Api } from '../../api/api';
import { debounceTime, distinctUntilChanged, finalize, switchMap, tap } from 'rxjs';
import { FormsModule } from '@angular/forms';

@Component({
    selector: 'app-list-quote',
    imports: [Card, FormsModule, RouterLink],
    templateUrl: './list-quote.html',
    host: {
        class: `
            block
            p-4
        `,
    },
})
export class ListQuote {
    private readonly api = inject(Api);

    public readonly isLoading = signal(true);

    public readonly search = signal('');

    public readonly quotes = toSignal(
        toObservable(this.search).pipe(
            debounceTime(300),
            distinctUntilChanged(),
            tap(() => this.isLoading.set(true)),
            switchMap((search) =>
                this.api
                    .getQuotes$(search)
                    .pipe(finalize(() => this.isLoading.set(false))),
            ),
        ),
        { initialValue: [] },
    );
}
