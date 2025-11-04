import {
    Body,
    Controller,
    Delete,
    Get,
    Param,
    ParseIntPipe,
    Post,
    Put,
    Query,
} from '@nestjs/common';
import { QuotesService } from './quotes.service';
import type { CreateQuote, QuoteResponse, UpdateQuote } from 'shared-util-api';

@Controller('quotes')
export class QuotesController {
    public constructor(private readonly quotesService: QuotesService) {}

    @Get()
    public async getAll(
        @Query('search') search?: string,
    ): Promise<QuoteResponse[]> {
        await this.fakeAsync();
        return this.quotesService.findAll(search);
    }

    @Get(':id')
    public async getOne(
        @Param('id', ParseIntPipe) id: number,
    ): Promise<QuoteResponse> {
        await this.fakeAsync();
        return this.quotesService.findOne(id);
    }

    @Post()
    public async create(@Body() body: CreateQuote): Promise<QuoteResponse> {
        await this.fakeAsync();
        return this.quotesService.create(body);
    }

    @Put(':id')
    public async update(
        @Param('id', ParseIntPipe) id: number,
        @Body() body: UpdateQuote,
    ): Promise<QuoteResponse> {
        await this.fakeAsync();
        return this.quotesService.update(id, body);
    }

    @Delete(':id')
    public async remove(@Param('id', ParseIntPipe) id: number): Promise<void> {
        await this.fakeAsync();
        return this.quotesService.remove(id);
    }

    private async fakeAsync(): Promise<void> {
        return new Promise((resolve) => {
            setTimeout(() => {
                resolve();
            }, 500);
        });
    }
}
