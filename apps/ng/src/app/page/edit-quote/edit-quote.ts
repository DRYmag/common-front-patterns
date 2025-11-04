import { Component, DestroyRef, effect, inject } from '@angular/core';
import { takeUntilDestroyed, toSignal } from '@angular/core/rxjs-interop';
import { ActivatedRoute, Router } from '@angular/router';
import { map } from 'rxjs';
import { QuoteResponse } from 'shared-util-api';
import {
    FormControl,
    FormGroup,
    ReactiveFormsModule,
    Validators,
} from '@angular/forms';
import { Api } from '../../api/api';

@Component({
    selector: 'app-edit-quote',
    imports: [ReactiveFormsModule],
    templateUrl: './edit-quote.html',
    host: {
        class: `
            block
            p-4
        `,
    },
})
export class EditQuote {
    private readonly activatedRoute = inject(ActivatedRoute);

    private readonly api = inject(Api);

    private readonly destroyRef = inject(DestroyRef);

    private readonly router = inject(Router);

    public readonly form = new FormGroup({
        quote: new FormControl('', {
            nonNullable: true,
            validators: [Validators.required],
        }),
        author: new FormControl('', {
            nonNullable: true,
            validators: [Validators.required],
        }),
    });

    public readonly quote = toSignal(
        this.activatedRoute.data.pipe(
            map((data): QuoteResponse | undefined | null => data['quote']),
        ),
        { requireSync: true },
    );

    public constructor() {
        this.updateForm();
    }

    public delete(): void {
        const quoteId = this.quote()?.id;

        if (quoteId == null) {
            return;
        }

        this.api
            .deleteQuote$(quoteId)
            .pipe(takeUntilDestroyed(this.destroyRef))
            .subscribe(() => this.router.navigate(['/quote']));
    }

    public submit(): void {
        const quote = this.quote();
        const request = {
            quote: this.form.value.quote as string,
            author: this.form.value.author as string,
        };

        (quote == null
            ? this.api.createQuote$(request)
            : this.api.updateQuote$({ ...request, id: quote.id })
        )
            .pipe(takeUntilDestroyed(this.destroyRef))
            .subscribe(() => this.router.navigate(['/quote']));
    }

    private updateForm(): void {
        effect(() =>
            this.form.setValue({
                quote: this.quote()?.quote ?? '',
                author: this.quote()?.author ?? '',
            }),
        );
    }
}
