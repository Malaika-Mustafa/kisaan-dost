import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/weather_provider.dart';

class WeatherPage extends ConsumerStatefulWidget {
  const WeatherPage({super.key});

  @override
  ConsumerState<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends ConsumerState<WeatherPage> {
  final _cityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final weatherState = ref.watch(weatherProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      appBar: AppBar(
        title: const Text(
          "🌾 کسان دوست موسم",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Input Field
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _cityController,
                    decoration: InputDecoration(
                      hintText: "اپنا شہر درج کریں (مثلاً کراچی)",
                      prefixIcon: const Icon(
                        Icons.location_on,
                        color: Colors.green,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    if (_cityController.text.isNotEmpty) {
                      ref
                          .read(weatherProvider.notifier)
                          .fetchWeather(_cityController.text);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Icon(Icons.search, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Content
            Expanded(
              child: weatherState.when(
                data: (weather) {
                  if (weather == null) {
                    return const Center(
                      child: Text(
                        "اپنا شہر درج کریں تاکہ موسم کی معلومات حاصل کی جا سکیں۔",
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontSize: 16),
                      ),
                    );
                  }

                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        // Temperature Card
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.cloud,
                                size: 60,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                weather.location,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${weather.temperature.toStringAsFixed(1)}°C",
                                style: const TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                weather.condition,
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 6-day forecast
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "اگلے 6 دن",
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 100,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 6,
                            itemBuilder: (_, index) {
                              final temp = (weather.temperature + index) % 35;
                              final day = [
                                "پیر",
                                "منگل",
                                "بدھ",
                                "جمعرات",
                                "جمعہ",
                                "ہفتہ",
                              ][index];
                              return Container(
                                margin: const EdgeInsets.only(right: 12),
                                padding: const EdgeInsets.all(12),
                                width: 90,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.green.withOpacity(0.1),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.wb_sunny,
                                      color: Colors.amber,
                                      size: 28,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(day, textDirection: TextDirection.rtl),
                                    Text(
                                      "${temp.toInt()}°C",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Best Spraying Time Section
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "چھڑکنے کا وقت",
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        _SprayingSchedule(),

                        const SizedBox(height: 20),

                        // Advice Card
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            weather.advice,
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(
                  child: Text(
                    '⚠️ ${e.toString()}',
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SprayingSchedule extends StatelessWidget {
  final List<Map<String, dynamic>> times = const [
    {'time': '10 AM', 'status': 'best'},
    {'time': '11 AM', 'status': 'bad'},
    {'time': '12 PM', 'status': 'bad'},
    {'time': '1 PM', 'status': 'bad'},
    {'time': '2 PM', 'status': 'bad'},
  ];

  Color _getColor(String status) {
    switch (status) {
      case 'best':
        return Colors.green;
      case 'moderate':
        return Colors.amber;
      default:
        return Colors.red;
    }
  }

  IconData _getIcon(String status) {
    switch (status) {
      case 'best':
        return Icons.check_circle;
      case 'moderate':
        return Icons.warning;
      default:
        return Icons.cancel;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          spacing: 10,
          children: times.map((t) {
            return Column(
              children: [
                Icon(_getIcon(t['status']), color: _getColor(t['status'])),
                const SizedBox(height: 4),
                Text(t['time']),
              ],
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            _LegendDot(color: Colors.green, label: "بہترین"),
            _LegendDot(color: Colors.amber, label: "معتدل"),
            _LegendDot(color: Colors.red, label: "ناموافق"),
          ],
        ),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 6, backgroundColor: color),
        const SizedBox(width: 4),
        Text(label, textDirection: TextDirection.rtl),
      ],
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../providers/weather_provider.dart';
// import '../utils/location_helper.dart';
// import 'location_permission_screen.dart';

// class WeatherPage extends ConsumerStatefulWidget {
//   const WeatherPage({super.key});

//   @override
//   ConsumerState<WeatherPage> createState() => _WeatherPageState();
// }

// class _WeatherPageState extends ConsumerState<WeatherPage> {
//   final _cityController = TextEditingController();
//   bool _locationGranted = false;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _initLocation();
//   }

//   Future<void> _initLocation() async {
//     final granted = await LocationHelper.handlePermission();
//     if (granted) {
//       final city = await LocationHelper.getCityName();
//       if (city != null && mounted) {
//         _cityController.text = city;
//         ref.read(weatherProvider.notifier).fetchWeather(city);
//       }
//       setState(() {
//         _locationGranted = true;
//         _isLoading = false;
//       });
//     } else {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final weatherState = ref.watch(weatherProvider);

//     if (_isLoading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     if (!_locationGranted) {
//       return LocationPermissionScreen(onPermissionGranted: _initLocation);
//     }

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAF8),
//       appBar: AppBar(
//         title: const Text(
//           "🌾 کسان دوست موسم",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.green.shade700,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // 🔍 Input field
//             Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _cityController,
//                     decoration: InputDecoration(
//                       hintText: "اپنا شہر درج کریں (مثلاً کراچی)",
//                       prefixIcon: const Icon(Icons.location_on, color: Colors.green),
//                       filled: true,
//                       fillColor: Colors.white,
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(16),
//                         borderSide: BorderSide.none,
//                       ),
//                     ),
//                     textDirection: TextDirection.rtl,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_cityController.text.isNotEmpty) {
//                       ref.read(weatherProvider.notifier).fetchWeather(_cityController.text);
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: const Icon(Icons.search, color: Colors.white),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),

//             // 🌦 Weather Content
//             Expanded(
//               child: weatherState.when(
//                 data: (weather) {
//                   if (weather == null) {
//                     return const Center(
//                       child: Text(
//                         "اپنا شہر درج کریں تاکہ موسم کی معلومات حاصل کی جا سکیں۔",
//                         textAlign: TextAlign.center,
//                         textDirection: TextDirection.rtl,
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     );
//                   }
//                   return _WeatherContent(weather: weather);
//                 },
//                 loading: () => const Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       CircularProgressIndicator(),
//                       SizedBox(height: 8),
//                       Text(
//                         "مقام سے موسم حاصل کیا جا رہا ہے...",
//                         textDirection: TextDirection.rtl,
//                       ),
//                     ],
//                   ),
//                 ),
//                 error: (e, _) => Center(
//                   child: Text(
//                     '⚠️ ${e.toString()}',
//                     style: const TextStyle(color: Colors.red),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _WeatherContent extends StatelessWidget {
//   final dynamic weather;
//   const _WeatherContent({required this.weather});

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           // 🌤 Temperature Card
//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.shade300,
//                   blurRadius: 8,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const Icon(Icons.cloud, size: 60, color: Colors.grey),
//                 const SizedBox(height: 8),
//                 Text(
//                   weather.location,
//                   style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   "${weather.temperature.toStringAsFixed(1)}°C",
//                   style: const TextStyle(
//                     fontSize: 48,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   weather.condition,
//                   style: const TextStyle(fontSize: 18, color: Colors.grey),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 20),

//           // 📅 6-day forecast
//           Align(
//             alignment: Alignment.centerRight,
//             child: Text(
//               "اگلے 6 دن",
//               textDirection: TextDirection.rtl,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.green.shade700,
//               ),
//             ),
//           ),
//           const SizedBox(height: 8),
//           SizedBox(
//             height: 100,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: 6,
//               itemBuilder: (_, index) {
//                 final temp = (weather.temperature + index) % 35;
//                 final day = [
//                   "پیر",
//                   "منگل",
//                   "بدھ",
//                   "جمعرات",
//                   "جمعہ",
//                   "ہفتہ",
//                 ][index];
//                 return Container(
//                   margin: const EdgeInsets.only(right: 12),
//                   padding: const EdgeInsets.all(12),
//                   width: 90,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.green.withOpacity(0.1),
//                         blurRadius: 6,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Icon(Icons.wb_sunny, color: Colors.amber, size: 28),
//                       const SizedBox(height: 6),
//                       Text(day, textDirection: TextDirection.rtl),
//                       Text(
//                         "${temp.toInt()}°C",
//                         style: const TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),

//           const SizedBox(height: 20),

//           // 🌾 Best Spraying Time
//           Align(
//             alignment: Alignment.centerRight,
//             child: Text(
//               "چھڑکنے کا وقت",
//               textDirection: TextDirection.rtl,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.green.shade700,
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           const _SprayingSchedule(),

//           const SizedBox(height: 20),

//           // 🧠 Advice Card
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.green.shade50,
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: Text(
//               weather.advice,
//               textAlign: TextAlign.center,
//               textDirection: TextDirection.rtl,
//               style: const TextStyle(fontSize: 16),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ✅ Spraying Schedule
// class _SprayingSchedule extends StatelessWidget {
//   final List<Map<String, dynamic>> times = const [
//     {'time': '10 AM', 'status': 'best'},
//     {'time': '11 AM', 'status': 'bad'},
//     {'time': '12 PM', 'status': 'bad'},
//     {'time': '1 PM', 'status': 'bad'},
//     {'time': '2 PM', 'status': 'bad'},
//   ];

//   Color _getColor(String status) {
//     switch (status) {
//       case 'best':
//         return Colors.green;
//       case 'moderate':
//         return Colors.amber;
//       default:
//         return Colors.red;
//     }
//   }

//   IconData _getIcon(String status) {
//     switch (status) {
//       case 'best':
//         return Icons.check_circle;
//       case 'moderate':
//         return Icons.warning;
//       default:
//         return Icons.cancel;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Wrap(
//           spacing: 10,
//           children: times.map((t) {
//             return Column(
//               children: [
//                 Icon(_getIcon(t['status']), color: _getColor(t['status'])),
//                 const SizedBox(height: 4),
//                 Text(t['time']),
//               ],
//             );
//           }).toList(),
//         ),
//         const SizedBox(height: 8),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: const [
//             _LegendDot(color: Colors.green, label: "بہترین"),
//             _LegendDot(color: Colors.amber, label: "معتدل"),
//             _LegendDot(color: Colors.red, label: "ناموافق"),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class _LegendDot extends StatelessWidget {
//   final Color color;
//   final String label;
//   const _LegendDot({required this.color, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         CircleAvatar(radius: 6, backgroundColor: color),
//         const SizedBox(width: 4),
//         Text(label, textDirection: TextDirection.rtl),
//       ],
//     );
//   }
// }
