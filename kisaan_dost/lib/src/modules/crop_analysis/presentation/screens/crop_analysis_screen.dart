import 'package:image_picker/image_picker.dart';
import 'package:kisaan_dost/src/core/utils/app_exports.dart';
import '../providers/crop_analysis_provider.dart';

class CropAnalysisScreen extends ConsumerStatefulWidget {
  const CropAnalysisScreen({super.key});

  @override
  ConsumerState<CropAnalysisScreen> createState() => _CropAnalysisScreenState();
}

class _CropAnalysisScreenState extends ConsumerState<CropAnalysisScreen> {
  File? imageFile;
  final _questionController = TextEditingController();

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: source);
    if (image != null) setState(() => imageFile = File(image.path));
  }

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final analysisState = ref.watch(cropAnalysisProvider);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: Text(
          'کسان دوست AI',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.green.shade700,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),

              const Text(
                'اپنی فصل کا علاج کریں',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: const [
                        _StepItem(
                          icon: Icons.medical_services_outlined,
                          title: 'ادویات حاصل کریں',
                        ),
                        Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18,
                          color: AppColors.secondaryGreen,
                        ),
                        _StepItem(
                          icon: Icons.description_outlined,
                          title: 'تشخیص دیکھیں',
                        ),
                        Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18,
                          color: AppColors.secondaryGreen,
                        ),
                        _StepItem(
                          icon: Icons.image_outlined,
                          title: 'تصویر لیں',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Image preview
                    if (imageFile != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          imageFile!,
                          height: size.height * 0.25,
                          fit: BoxFit.cover,
                        ),
                      ),

                    const SizedBox(height: 10),

                    // Buttons
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _pickImage(ImageSource.camera),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade700,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 18,
                              ),
                            ),

                            child: const Text(
                              'تصویر لیں',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _pickImage(ImageSource.gallery),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green.shade700,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 18,
                              ),
                            ),

                            child: const Text(
                              'اپلوڈ کریں',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Urdu TextField
              Directionality(
                textDirection: TextDirection.rtl,
                child: TextField(
                  controller: _questionController,
                  style: const TextStyle(),
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    labelText: 'اپنا سوال درج کریں',
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.drawerGreen,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: const Icon(
                      Icons.question_answer,
                      color: AppColors.secondaryGreen,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: AppColors.drawerGreen,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.drawerGreen),

                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  onTap: () {
                    SystemChannels.textInput.invokeMethod('TextInput.show');
                    // Encourage Urdu input via custom keyboard selection
                  },
                ),
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  if (imageFile == null) {
                    _showErrorSnackBar(
                      context,
                      'براہ کرم پہلے تصویر اپلوڈ کریں۔',
                    );
                    return;
                  }

                  if (_questionController.text.trim().isEmpty) {
                    _showErrorSnackBar(context, 'براہ کرم اپنا سوال درج کریں۔');
                    return;
                  }

                  ref
                      .read(cropAnalysisProvider.notifier)
                      .analyzeCrop(imageFile!, _questionController.text)
                      .catchError((e) {
                        _showErrorSnackBar(
                          context,
                          'تجزیہ کے دوران ایک خرابی پیش آئی۔',
                        );
                      });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondaryGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 30,
                  ),
                ),
                child: const Text(
                  'تجزیہ کریں',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),

              const SizedBox(height: 25),

              // Result Display
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: analysisState.when(
                  data: (result) {
                    if (result == null) {
                      return const Text(
                        'تصویر اپلوڈ کریں اور سوال پوچھیں۔',
                        textAlign: TextAlign.center,
                        style: TextStyle(),
                      );
                    }
                    return SingleChildScrollView(
                      child: Text(
                        result.answer ?? 'کوئی جواب موصول نہیں ہوا۔',
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(),
                      ),
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _showErrorSnackBar(
                        context,
                        'تجزیہ کے دوران خرابی پیش آئی۔ دوبارہ کوشش کریں۔',
                      );
                    });
                    return const Text(
                      'تجزیہ مکمل نہیں ہو سکا۔',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _StepItem({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.green.shade800, size: 28),
        const SizedBox(height: 4),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}

void _showErrorSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: Colors.red.shade700,
      content: Text(
        message,
        textDirection: TextDirection.rtl,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
