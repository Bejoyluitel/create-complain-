import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../controllers/create_complain_controller.dart';
import '../providers/connectivity_provider.dart';
import '../providers/custom_loader_provider.dart';
import '../widgets/custom_dropdown.dart';
import '../widgets/input_field_multiline.dart';
import '../widgets/multi_image_picker_widget.dart';
import '../widgets/my_loader.dart';
import 'package:google_fonts/google_fonts.dart';

class CreateComplainScreen extends StatefulWidget {
  const CreateComplainScreen({super.key});

  @override
  State<CreateComplainScreen> createState() => _CreateComplainScreenState();
}

class _CreateComplainScreenState extends State<CreateComplainScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationControllerMenu;
  late CustomLoaderProvider providerLoader;
  late CreateComplainController myController;

  @override
  void initState() {
    super.initState();
    _animationControllerMenu = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    providerLoader = Provider.of<CustomLoaderProvider>(context, listen: false);

    // init controller via GetX
    Get.lazyPut(() => CreateComplainController());
    myController = Get.find<CreateComplainController>();
    myController.init(providerLoader);
  }

  @override
  void dispose() {
    Get.delete<CreateComplainController>();
    _animationControllerMenu.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Consumer2<ConnectivityProvider, CustomLoaderProvider>(
      builder: (context, connectProv, loaderProv, child) {
        return connectProv.isOnline
            ? MyCustomLoader(
                inAsyncCall: loaderProv.isLoading,
                child: Scaffold(
                  backgroundColor: Colors.grey.shade100,
                  appBar: AppBar(
                    backgroundColor: scheme.primary,
                    title: const Text('Complaint'),
                  ),
                  drawer: Drawer(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        DrawerHeader(
                          decoration: BoxDecoration(color: scheme.primary),
                          child: Text(
                            "Menu",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        ListTile(title: const Text('Home')),
                        ListTile(title: const Text('My Complaints')),
                      ],
                    ),
                  ),
                  body: GetBuilder<CreateComplainController>(
                    builder: (contr) => SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Form(
                        key: contr.formKey,
                        autovalidateMode: contr.isAutoValid
                            ? AutovalidateMode.always
                            : AutovalidateMode.disabled,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _fancyCard(
                              title: "Complaint Details",
                              icon: Icons.report_problem_outlined,
                              children: [
                                CustomDropdown(
                                  label: "Category of Pollution",
                                  value: contr.dropValCategory,
                                  items: contr.categoryList,
                                  onChanged: (val) => contr.setCategory(val),
                                ),
                                const SizedBox(height: 16),
                                InputFieldMultiline(
                                  controller: contr.ctlrComplaint,
                                  label: 'Complaint Description',
                                  hintText: 'Enter details of your complaint',
                                  validator: (v) =>
                                      (v == null || v.trim().isEmpty)
                                      ? 'Required'
                                      : null,
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            _fancyCard(
                              title: "Location Details",
                              icon: Icons.location_on_outlined,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: CustomDropdown(
                                        label: "State",
                                        value: contr.dropValState,
                                        items: contr.stateList,
                                        onChanged: (val) => contr.setState(val),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: CustomDropdown(
                                        label: "District",
                                        value: contr.dropValDist,
                                        items: contr.distList,
                                        onChanged: (val) =>
                                            contr.setDistrict(val),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: CustomDropdown(
                                        label: "Municipality",
                                        value: contr.dropValMunicipality,
                                        items: contr.localityList,
                                        onChanged: (val) =>
                                            contr.setMunicipality(val),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: CustomDropdown(
                                        label: "Police Station",
                                        value: contr.dropValPS,
                                        items: contr.psList,
                                        onChanged: (val) => contr.sePS(val),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                TextFormField(
                                  controller: contr.ctlrLandmark,
                                  decoration: InputDecoration(
                                    labelText: "Landmark",
                                    hintText: "Nearby landmark (optional)",
                                    labelStyle: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey.shade50,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            _fancyCard(
                              title: "Attachments",
                              icon: Icons.attachment_outlined,
                              children: [
                                MultiImagePickerWidget(
                                  maxPick: 3,
                                  fileList: contr.pickImgList,
                                  isError: contr.isRequiredPickImg,
                                  onPick: (picked) => contr.addImages(picked),
                                  onRemove: (index) =>
                                      contr.clearFile(index: index),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: scheme.primary,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () {
                                  FocusScope.of(context).unfocus();
                                  contr.createComplaint(
                                    context: context,
                                    providerLoader: providerLoader,
                                  );
                                },
                                child: const Text("Submit Complaint"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )
            : const Center(child: Text('No Internet Connection'));
      },
    );
  }

  Widget _fancyCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 4,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}
