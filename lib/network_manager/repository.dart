import 'package:dio/dio.dart';
import 'package:dio_clean_archiecture/model/create_job_model.dart';
import 'package:dio_clean_archiecture/model/file_upload_model.dart';
import 'package:dio_clean_archiecture/model/update_job_model.dart';
import 'package:dio_clean_archiecture/model/user_model.dart';
import 'package:dio_clean_archiecture/model/user_posts_model.dart';

import 'dio_helper.dart';

class Repository {
  static final DioHelper _dioHelper = DioHelper();

  Future<ResponseUserModel> responseInMap() async {
    Map<String, dynamic> response = await _dioHelper.get(
      url: 'https://api.shwapno.app/api/get_all_users',
      headers: {},
    );
    return ResponseUserModel.fromJson(response);
  }

  Future<List<ResponsePostModel>> responseInList() async {
    List<dynamic> response = await _dioHelper.get(
      url: 'https://jsonplaceholder.typicode.com/posts',
      headers: {},
    );
    return List<ResponsePostModel>.from(
      response.map((e) => ResponsePostModel.fromJson(e)),
    );
  }



  Future<CreateJobModel> createJob(Object requestBody) async {
    final res = await _dioHelper.dio.post(
      'https://reqres.in/api/user',
      data: requestBody,
      options: Options(
        headers: {
          'x-api-key': 'reqres-free-v1',
          'accept': 'application/json',
          'content-type': 'application/json',
        },
      ),
    );

    return CreateJobModel.fromJson(res.data as Map<String, dynamic>);
  }


  Future<UpdateJobModel> updateJob(Object requestBody, String id) async {
    final res = await _dioHelper.dio.put(
      'https://reqres.in/api/user/$id',
      data: requestBody,
      options: Options(
        headers: {
          'x-api-key': 'reqres-free-v1',   // ✅ per-request API key
          'accept': 'application/json',
          'content-type': 'application/json',
        },
      ),
    );

    return UpdateJobModel.fromJson(res.data as Map<String, dynamic>);
  }


  Future<UpdateJobModel> patchJob(Object requestBody, String id) async {
    final res = await _dioHelper.dio.patch(
      'https://reqres.in/api/user/$id',
      data: requestBody,
      options: Options(
        headers: {
          'x-api-key': 'reqres-free-v1',   // ✅ per-request API key
          'accept': 'application/json',
          'content-type': 'application/json',
        },
      ),
    );

    return UpdateJobModel.fromJson(res.data as Map<String, dynamic>);
  }




  Future<dynamic> deleteJob(String id) async{
    var response = await _dioHelper.deleteReq(url: 'https://reqres.in/api/user/$id',
      options:Options(
        headers: {
          'x-api-key': 'reqres-free-v1',
          'accept': 'application/json',
          'content-type': 'application/json',
        }
      )
    );
    return response;
  }

  Future<UploadFileModel> uploadImage(Object requestBody) async {
    final response = await _dioHelper.uploadFile(
      url: 'https://api.escuelajs.co/api/v1/files/upload',
      requestBody: requestBody,
    );
    if (response == null) {
      throw Exception('Network error during upload');
    }
    return UploadFileModel.fromJson(response as Map<String, dynamic>);
  }



}
