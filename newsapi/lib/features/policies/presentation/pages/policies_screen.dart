import 'package:flutter/material.dart';
import 'package:newsapi/features/policies/presentation/provider/policies_provider.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/news_entity.dart'; // Add this import

class PoliciesPage extends StatefulWidget {
  const PoliciesPage({Key? key}) : super(key: key);

  @override
  State<PoliciesPage> createState() => _PoliciesPageState();
}

class _PoliciesPageState extends State<PoliciesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PoliciesProvider>(context, listen: false).fetchPolicies();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PoliciesProvider>(context);
    final policies = provider.policies;
    final isLoading = provider.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'زرعی پالیسیاں اور خبریں',
          style: TextStyle(fontFamily: 'NotoNastaliqUrdu'),
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: provider.fetchPolicies,
              child: ListView.builder(
                itemCount: policies.length,
                itemBuilder: (context, index) {
                  final NewsEntity policy = policies[index];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    elevation: 4,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Text(
                        policy.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'NotoNastaliqUrdu',
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const SizedBox(height: 8),
                          Text(
                            policy.description,
                            style: const TextStyle(
                              fontSize: 16,
                              fontFamily: 'NotoNastaliqUrdu',
                            ),
                            textDirection: TextDirection.rtl,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "تاریخ: ${policy.pubDate}",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontFamily: 'NotoNastaliqUrdu',
                            ),
                            textDirection: TextDirection.rtl,
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: ElevatedButton(
                              onPressed: () {
                                _openPolicyLink(context, policy.link);
                              },
                              child: const Text(
                                'مزید پڑھیں',
                                style: TextStyle(fontFamily: 'NotoNastaliqUrdu'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }

  void _openPolicyLink(BuildContext context, String url) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('خبردار', textDirection: TextDirection.rtl),
        content: Text('یہ لنک بیرونی ویب سائٹ پر کھلے گا۔',
            textDirection: TextDirection.rtl),
        actions: [
          TextButton(
            child: const Text('منسوخ کریں',
                style: TextStyle(fontFamily: 'NotoNastaliqUrdu')),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text('جائیں',
                style: TextStyle(fontFamily: 'NotoNastaliqUrdu')),
            onPressed: () {
              Navigator.pop(context);
              // You can add launchUrl(Uri.parse(url));
            },
          ),
        ],
      ),
    );
  }
}
