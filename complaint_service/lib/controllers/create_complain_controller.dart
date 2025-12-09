import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../providers/custom_loader_provider.dart';

class CreateComplainController extends GetxController {
  // Form
  final formKey = GlobalKey<FormState>();
  bool isAutoValid = false;


  String? dropValCategory;
  final TextEditingController ctlrComplaint = TextEditingController();

  // Location
  String? dropValState;
  String? dropValDist;
  String? dropValMunicipality;
  String? dropValPS;
  final TextEditingController ctlrLandmark = TextEditingController();

  // lists
  List<String> categoryList = [];
  List<String> stateList = [];
  List<String> distList = [];
  List<String> localityList = [];
  List<String> psList = [];

  // images
  List<File> pickImgList = [];
  bool isRequiredPickImg = false;

  late CustomLoaderProvider _loader;

  void init(CustomLoaderProvider loader) {
    _loader = loader;
    _initDummyData();
    update();
  }

  void _initDummyData() {
    categoryList = [
      "Industrial Emission",
      "Industrial Waste Dumping",
      "Open Garbage Dumping",
      "Illegal Industry",
      "Air Pollution (Generators)",
      "Road Dust",
      "Construction Activity",
      "Noise Pollution",
      "Water Pollution",
      "Others",
    ];

    stateList = [
      'Andhra Pradesh',
      'Arunachal Pradesh',
      'Assam',
      'Bihar',
      'Chhattisgarh',
      'Goa',
      'Gujarat',
      'Haryana',
      'Himachal Pradesh',
      'Jharkhand',
      'Karnataka',
      'Kerala',
      'Madhya Pradesh',
      'Maharashtra',
      'Manipur',
      'Meghalaya',
      'Mizoram',
      'Nagaland',
      'Odisha',
      'Punjab',
      'Rajasthan',
      'Sikkim',
      'Tamil Nadu',
      'Telangana',
      'Tripura',
      'Uttar Pradesh',
      'Uttarakhand',
      'West Bengal',
    ];
    distList = ['East ', 'West', 'North', 'South'];
    localityList = ['Municipality 1', 'Municipality 2'];
    psList = ['PS 1', 'PS 2'];
  }

  void setCategory(String? val) {
    dropValCategory = val;
    update();
  }

  void setState(String? val) {
    dropValState = val;

    distList = val == 'State B'
        ? ['District B1', 'District B2']
        : ['District 1', 'District 2'];
    dropValDist = null;
    localityList = [];
    psList = [];
    update();
  }

  void setDistrict(String? val) {
    dropValDist = val;
    localityList = ['Municipality 1', 'Municipality 2'];
    dropValMunicipality = null;
    psList = [];
    update();
  }

  void setMunicipality(String? val) {
    dropValMunicipality = val;
    psList = ['PS A', 'PS B'];
    dropValPS = null;
    update();
  }

  void sePS(String? val) {
    dropValPS = val;
    update();
  }

  void addImages(List<File> files) {
    pickImgList.addAll(files);
    if (pickImgList.isNotEmpty) isRequiredPickImg = false;
    update();
  }

  void clearFile({required int index}) {
    if (index >= 0 && index < pickImgList.length) {
      pickImgList.removeAt(index);
    }
    update();
  }

  Future<void> createComplaint({
    required BuildContext context,
    required CustomLoaderProvider providerLoader,
  }) async {
    if (!formKey.currentState!.validate() || pickImgList.isEmpty) {
      isAutoValid = true;
      isRequiredPickImg = pickImgList.isEmpty;
      update();
      if (pickImgList.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please pick at least one image')),
        );
      }
      return;
    }

    providerLoader.showLoader();

    await Future.delayed(const Duration(seconds: 2));
    providerLoader.hideLoader();

    // show success
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Complaint submitted successfully')),
    );

    // reset form
    formKey.currentState?.reset();
    ctlrComplaint.clear();
    ctlrLandmark.clear();
    pickImgList.clear();
    dropValCategory = null;
    dropValState = null;
    dropValDist = null;
    dropValMunicipality = null;
    dropValPS = null;
    isAutoValid = false;
    isRequiredPickImg = false;
    update();
  }

  @override
  void onClose() {
    ctlrComplaint.dispose();
    ctlrLandmark.dispose();
    super.onClose();
  }
}
