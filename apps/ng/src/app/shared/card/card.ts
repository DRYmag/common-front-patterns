import { Component, computed, input } from '@angular/core';

@Component({
    selector: 'app-card, [appCard]',
    imports: [],
    templateUrl: './card.html',
    host: {
        '[class]': 'rendering()',
    },
})
export class Card {
    public readonly isPrimary = input(false);

    public readonly rendering = computed(() => ({
        block: true,
        'p-4': true,
        'rounded-md': true,
        border: true,
        'bg-lime-600': this.isPrimary(),
        'border-lime-600': this.isPrimary(),
        'text-white': this.isPrimary(),
    }));
}
