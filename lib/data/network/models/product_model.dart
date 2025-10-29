class ProductModel {
  String? id;
  String? brandName;
  String? productDescription;
  List<MultipleFinishedViewImage>? multipleFinishedViewImage;

  ProductModel({
    this.id,
    this.brandName,
    this.productDescription,
    this.multipleFinishedViewImage,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json["id"],
    brandName: json["brand_name"],
    productDescription: json["product_description"],
    multipleFinishedViewImage:
    json["multiple_finished_view_image"] == null
        ? []
        : List<MultipleFinishedViewImage>.from(
      json["multiple_finished_view_image"].map(
            (x) => MultipleFinishedViewImage.fromJson(x),
      ),
    ),
  );
}

class MultipleFinishedViewImage {
  String? imageAvailable;
  String? imageAvailableMa;
  String? imageUrl;
  dynamic the3DFile;
  dynamic videoUrl;
  List<MultiAngleUrl>? multiAngleUrl;

  MultipleFinishedViewImage({
    this.imageAvailable,
    this.imageAvailableMa,
    this.imageUrl,
    this.the3DFile,
    this.videoUrl,
    this.multiAngleUrl,
  });

  factory MultipleFinishedViewImage.fromJson(Map<String, dynamic> json) =>
      MultipleFinishedViewImage(
        imageAvailable: json["IMAGE_AVAILABLE"],
        imageAvailableMa: json["IMAGE_AVAILABLE_MA"],
        imageUrl: json["IMAGE_URL"],
        the3DFile: json["3dFile"],
        videoUrl: json["VideoUrl"],
        multiAngleUrl:
        json["MULTI_ANGLE_URL"] == null
            ? []
            : List<MultiAngleUrl>.from(
          json["MULTI_ANGLE_URL"].map((x) => MultiAngleUrl.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "IMAGE_AVAILABLE": imageAvailable,
    "IMAGE_AVAILABLE_MA": imageAvailableMa,
    "IMAGE_URL": imageUrl,
    "3dFile": the3DFile,
    "VideoUrl": videoUrl,
    "MULTI_ANGLE_URL":
    multiAngleUrl == null
        ? []
        : List<dynamic>.from(multiAngleUrl!.map((x) => x.toJson())),
  };
}

class MultiAngleUrl {
  String? url;

  MultiAngleUrl({this.url});

  factory MultiAngleUrl.fromJson(Map<String, dynamic> json) =>
      MultiAngleUrl(url: json["url"]);

  Map<String, dynamic> toJson() => {"url": url};
}