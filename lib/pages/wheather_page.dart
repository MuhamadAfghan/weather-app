import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:weather/widget/card_widget.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      hintText: "Input Location...",
                      hintStyle: GoogleFonts.poppins(color: Colors.grey[400]),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
                SizedBox(height: 50),

                //Nama Kota
                Text(
                  "Sydney, AU",
                  style: GoogleFonts.poppins(
                    fontSize: 35,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                    wordSpacing: 0.25,
                  ),
                ),
                SizedBox(height: 20),

                //Animasi cuaca dan temperature
                Column(
                  children: [
                    SizedBox(
                      height: 220,
                      width: 220,
                      child: Lottie.asset('assets/icons/storm.json'),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "27°C",
                      style: GoogleFonts.poppins(
                        fontSize: 60,
                        fontWeight: FontWeight.w600,
                        wordSpacing: 0.3,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Storm",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        height: 1.2,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InfoCard(
                          icon: Icons.water_drop,
                          iconColor: Colors.blue,
                          value: "50",
                          label: "Humidity",
                          valueSize: 16,
                          labelSize: 16,
                        ),
                        InfoCard(
                          icon: Icons.air,
                          iconColor: Colors.green,
                          value: "5 km/h",
                          label: "Wind",
                          valueSize: 16,
                          labelSize: 16,
                        ),
                        InfoCard(
                          icon: Icons.thermostat,
                          iconColor: Colors.red,
                          value: "5°C",
                          label: "Feels Like",
                          valueSize: 16,
                          labelSize: 16,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
