import 'package:dio_clean_archiecture/model/create_job_model.dart';
import 'package:dio_clean_archiecture/network_manager/repository.dart';
import 'package:flutter/material.dart';

class CreateJobScreen extends StatefulWidget {
  const CreateJobScreen({super.key});

  @override
  State<CreateJobScreen> createState() => _CreateJobScreenState();
}

class _CreateJobScreenState extends State<CreateJobScreen> {
  bool loading = false;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController jobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Job Screen"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(hintText: 'Enter Your Name'),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: jobController,
              decoration: const InputDecoration(hintText: 'Enter Your Job'),
            ),
            const SizedBox(height: 40),
            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    loading=true;
                  });

                 CreateJobModel createJobModel=CreateJobModel(
                   name: nameController.text,
                   job: jobController.text
                 );

                  // Map params={
                  //   "name":nameController.text,
                  //   "job":jobController.text
                  // };
                  Repository().createJob(createJobModel).then((value){
                        print('ID=====>${value.id}');
                        setState(() {
                          loading=false;
                        });
                  }).onError((error,stackTrace){
                    print('Error=====>${error.toString()}');
                  });
                },
                child: const Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
