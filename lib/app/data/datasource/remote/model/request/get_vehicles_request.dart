class GetVehiclesRequest {
  final int page;
  final int size;

  const GetVehiclesRequest({
    this.page = 1,
    this.size = 20,
  });

  Map<String, dynamic> toQueryParameters() => {
        'page': page.toString(),
        'size': size.toString(),
      };
}
