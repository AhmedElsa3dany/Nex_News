import 'package:dio/dio.dart';
import 'package:pprews/Models/getnews_modules.dart';

class Get_news {
  final Dio dio;

  Get_news(this.dio);
  final String domain = "https://newsdata.io/api/1";
  final String key = "pub_50169221a606af18a05bf959c2f5494951496";
  final String country = 'tr';

  Future<List<News_Models>> getnews({required String catagory}) async {
    try {
      Response response = await dio.get(
          '$domain/latest?apikey=$key&country=$country&category=$catagory');

      List<dynamic> data = response.data['results'];
      List<News_Models> articles_list = [];

      for (int i = 0; i < data.length; i++) {
        articles_list.add(News_Models.fromjson(data[i]));
      }
      return articles_list;
    } on DioException catch (e) {
      final String errormessage = e.response?.data['results']['message'];
      throw Exception(errormessage);
    } catch (e) {
      throw Exception("oops there was an error,Try later");
    }
  }
}
