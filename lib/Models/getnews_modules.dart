// ignore: camel_case_types
class News_Models {
  final String? new_image;
  final String? new_title;
  final String? desc;
  final String link;

  News_Models({
    required this.link,
    required this.new_image,
    required this.new_title,
    required this.desc,
  });

  factory News_Models.fromjson(json) {
    return News_Models(
      new_image: json['image_url'],
      new_title: json['title'],
      desc: json['description'],
      link: json['link'],
    );
  }
}
