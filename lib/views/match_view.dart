import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../view_models/match_view_model.dart';

class MatchView extends StatelessWidget {
  const MatchView({super.key});

  @override
  Widget build(BuildContext context) {
    final matchVM = Provider.of<MatchViewModel>(context);

    return Scaffold(
      appBar: AppBar(

        backgroundColor: AppColors.darkBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          'Matches',
          style: TextStyle(fontWeight: FontWeight.w500, color: AppColors.white),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (matchVM.isLoading)
              const LinearProgressIndicator(),

            if (!matchVM.isLoading && matchVM.matches.isEmpty)
              const Expanded(
                child: Center(child: Text("No matches yet")),
              ),

            if (!matchVM.isLoading && matchVM.matches.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: matchVM.matches.length,
                  itemBuilder: (context, index) {
                    final match = matchVM.matches[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: match.avatar != null
                            ? NetworkImage(match.avatar!)
                            : null,
                        child: match.avatar == null
                            ? const Icon(Icons.person)
                            : null,
                      ),
                      title: Text(match.name ?? 'Unknown'),
                      subtitle: const Text('Matched!'),
                      onTap: () {
                        // Navigate to profile or chat
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
