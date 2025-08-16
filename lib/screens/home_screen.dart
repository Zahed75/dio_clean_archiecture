import 'package:dio_clean_archiecture/model/user_model.dart';

import 'package:flutter/material.dart';

import '../model/user_posts_model.dart';
import '../network_manager/repository.dart';
import 'job_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ResponsePostModel> responsePostModel = [];
  bool loading = true;

  getData() {
    Repository().responseInList().then((value) {
      responsePostModel = value;
      loading = false;
      setState(() {});
    }).onError((error, stackTrace) {
      print('Error=>${error.toString()}');
      loading = false;
      setState(() {});
    });
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  void _openJobs() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateJobScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Home Screen"),
        actions: [
          IconButton(
            tooltip: 'Jobs',
            icon: const Icon(Icons.work_outline),
            onPressed: _openJobs,
          ),
        ],
      ),

      body: loading
          ?  Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: responsePostModel.length ?? 0, // (kept as-is)
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              child: Text(responsePostModel[index].id.toString()),
            ),
            title: Text(responsePostModel[index].title ?? ""),
            subtitle: Text(responsePostModel[index].body ?? ""),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openJobs,
        icon: const Icon(Icons.work_outline),
        label: const Text('Jobs'),
      ),
    );
  }
}
