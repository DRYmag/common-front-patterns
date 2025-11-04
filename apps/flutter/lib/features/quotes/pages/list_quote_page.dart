import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/widgets/card_widget.dart';
import '../providers/quotes_provider.dart';

class ListQuotePage extends ConsumerWidget {
  const ListQuotePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quotesAsync = ref.watch(quotesProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Citations',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.push('/quote/new'),
                    child: const Text(
                      'Ajouter',
                      style: TextStyle(
                        color: Color(0xFF65A30D),
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 32),

              // Barre de recherche
              TextField(
                decoration: InputDecoration(
                  hintText: 'Rechercher une citation',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  contentPadding: const EdgeInsets.all(12),
                ),
                onChanged: (value) {
                  ref.read(searchQueryProvider.notifier).state = value;
                },
              ),
              const SizedBox(height: 16),

              // Liste des citations
              Expanded(
                child: quotesAsync.when(
                  data: (quotes) {
                    if (quotes.isEmpty) {
                      return const CardWidget(
                        child: Text('Aucune citation trouvée'),
                      );
                    }

                    return ListView.separated(
                      itemCount: quotes.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final quote = quotes[index];
                        return CardWidget(
                          onTap: () => context.push('/quote/${quote.id}'),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                quote.quote,
                                style: const TextStyle(fontSize: 16),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                quote.author,
                                style: const TextStyle(
                                  color: Color(0xFF4D7C0F),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  loading: () => const CardWidget(
                    isPrimary: true,
                    child: Center(
                      child: Text('Chargement des citations en cours...'),
                    ),
                  ),
                  error: (error, stack) => CardWidget(
                    child: Text('Erreur: $error'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

