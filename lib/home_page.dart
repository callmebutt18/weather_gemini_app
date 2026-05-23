import 'package:flutter/material.dart';
import 'weather_service.dart';
import 'gemini_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final TextEditingController cityController =
  TextEditingController();

  String cityName = "";
  String temperature = "";
  String condition = "";
  String humidity = "";
  String windSpeed = "";
  String advice = "";

  bool isLoading = false;

  Future<void> fetchWeather() async {

    if (cityController.text.isEmpty) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {

      final data =
      await WeatherService.getWeather(
          cityController.text);

      final city =
      data['location']['name'];

      final temp =
      data['current']['temp_c'].toDouble();

      final weatherCondition =
      data['current']['condition']['text'];

      final hum =
      data['current']['humidity'].toString();

      final wind =
      data['current']['wind_kph'].toString();

      final aiAdvice =
      await GeminiService.getWeatherAdvice(
        weatherCondition,
        temp,
        city,
      );

      setState(() {

        cityName = city;
        temperature = "$temp °C";
        condition = weatherCondition;
        humidity = "$hum %";
        windSpeed = "$wind kph";
        advice = aiAdvice;

      });

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );

    } finally {

      setState(() {
        isLoading = false;
      });

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("AI Weather App"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const SizedBox(height: 20),

            TextField(

              controller: cityController,

              decoration: InputDecoration(

                hintText: "Enter City Name",

                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(12),
                ),

                prefixIcon:
                const Icon(Icons.location_city),

              ),
            ),

            const SizedBox(height: 20),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: fetchWeather,

                child: const Text(
                  "Get Weather",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 30),

            if (isLoading)
              const CircularProgressIndicator(),

            if (cityName.isNotEmpty)

              Card(

                elevation: 5,

                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(15),
                ),

                child: Padding(

                  padding: const EdgeInsets.all(20),

                  child: Column(

                    children: [

                      Text(
                        cityName,

                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Icon(
                        Icons.cloud,
                        size: 80,
                        color: Colors.blue,
                      ),

                      const SizedBox(height: 15),

                      Text(
                        temperature,

                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        condition,

                        style: const TextStyle(
                          fontSize: 22,
                        ),
                      ),

                      const Divider(height: 40),

                      Row(

                        mainAxisAlignment:
                        MainAxisAlignment.spaceAround,

                        children: [

                          Column(
                            children: [

                              const Icon(
                                  Icons.water_drop),

                              const SizedBox(height: 5),

                              const Text("Humidity"),

                              Text(humidity),
                            ],
                          ),

                          Column(
                            children: [

                              const Icon(Icons.air),

                              const SizedBox(height: 5),

                              const Text("Wind"),

                              Text(windSpeed),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      const Align(

                        alignment:
                        Alignment.centerLeft,

                        child: Text(

                          "AI Weather Advice",

                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Container(

                        width: double.infinity,

                        padding:
                        const EdgeInsets.all(15),

                        decoration: BoxDecoration(

                          color: Colors.blue.shade50,

                          borderRadius:
                          BorderRadius.circular(12),

                        ),

                        child: Text(

                          advice,

                          style: const TextStyle(
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}