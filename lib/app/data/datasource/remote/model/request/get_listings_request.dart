class GetListingsRequest {
  final int page;
  final int size;

  const GetListingsRequest({
    this.page = 1,
    this.size = 20,
  });

  Map<String, dynamic> toQueryParameters() {
    return {
      'page': page.toString(),
      'size': size.toString(),
    };
  }
}
