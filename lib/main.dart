// ignore_for_file: deprecated_member_use, non_constant_identifier_names, duplicate_ignore

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:weather_app/SpecialContainer.dart';
import 'package:weather_app/SpecialText.dart';
import 'package:weather_app/Wind_Direction.dart';
import 'dart:async';
import 'date.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    ),
  );
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var now;
  var hours,
      minutes,
      seconds,
      years,
      months,
      days,
      weekday,
      data = null,
      weather_city,
      header = " ",
      savedcity;

  var visibility;
  TextEditingController text_1 = new TextEditingController();
  // ignore: non_constant_identifier_names
  List<String> city_data = [
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    ""
  ];

  getData(var city) async {
    weather_city = city;

    data = null;

    var url =
        "https://api.openweathermap.org/data/2.5/weather?q=$weather_city&appid=${dotenv.env['API_KEY']}";
    var res = await http.get(Uri.parse(url));

    try {
      data = jsonDecode(res.body);
      print(data);
      var temp = data["main"]["temp"] - 273.15;
      temp = temp.round();
      temp = temp.toString();

      var temp_min = data["main"]["temp_min"] - 273.15;
      temp_min = temp_min.round().toString();

      var temp_max = data["main"]["temp_max"] - 273.15;
      temp_max = temp_max.round().toString();

      var wind_speed = data["wind"]["speed"].toString();

      var wind_direction = WindDirection.getDirection(data["wind"]["deg"]);

      var weather_details = data["weather"][0]["description"];

      var weather_image = data["weather"][0]["icon"];

      var weather_background_image = weather_image + 'i' + '.png';

      weather_image = weather_image + '.png';

      var longitude = data["coord"]["lon"].toStringAsFixed(2);

      var latitude = data["coord"]["lat"].toStringAsFixed(2);

      var pressure = data["main"]["pressure"].toString();

      var humidity = data["main"]["humidity"].toString();

      var rise_seconds = data["sys"]["sunrise"];
      var set_seconds = data["sys"]["sunset"];

      var unix_time_sun_rise =
          DateTime.fromMillisecondsSinceEpoch(rise_seconds * 1000);

      var unix_time_sun_set =
          DateTime.fromMillisecondsSinceEpoch(set_seconds * 1000);

      print(unix_time_sun_rise);
      print(unix_time_sun_set);

      var sunrise = DateFormat('hh:mm a').format(unix_time_sun_rise);

      var sunset = DateFormat('hh:mm a').format(unix_time_sun_set);

      print(sunrise + '\n' + sunset);

      visibility = data["visibility"];

      visibility = (visibility / 1000).toStringAsFixed(1);
      visibility = visibility.toString();

      var feelslike = data["main"]["feels_like"] - 273.15;
      feelslike = feelslike.round().toString();

      var country = data["sys"]["country"];

      header = weather_city;

      print(weather_image);

      setState(() {});

      write(weather_city);

      city_data = [
        temp,
        temp_min,
        temp_max,
        wind_speed,
        wind_direction,
        weather_details,
        weather_image,
        latitude,
        longitude,
        pressure,
        humidity,
        sunrise,
        sunset,
        visibility,
        feelslike,
        country,
        weather_background_image,
        weather_city
      ];

      return city_data;
      // ignore: non_constant_identifier_names
    } catch (Exception) {
      return showDialog(
        context: context,
        builder: (ctx) =>
            AlertDialog(title: Text("Error!"), content: Text("City not found")),
      );
    }
  }

  void start() {
    const oneSec = const Duration(seconds: 1);
    // ignore: unused_local_variable
    Timer _timer = new Timer.periodic(
      oneSec,
      (Timer timer) {
        setState(() {
          now = DateTime.now();
          hours = now.hour;

          if (hours > 12) {
            hours = hours - 12;
          }

          hours = hours.toString();
          minutes = now.minute.toString();
          seconds = now.second.toString();
          years = now.year.toString();
          months = SpecialDateTime.getMonth(now.month);
          days = now.day.toString();
          weekday = SpecialDateTime.getWeekday(now.weekday);
        });
      },
    );
  }

  write(city) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('stringValue', city);
  }

  Future<String> read() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String cityyy = prefs.getString('stringValue');
    return cityyy;
  }

  Future<Null> refresh() async {
    setState(() {
      city_data = getData(city_data[17]);
    });
    return null;
  }

  @override
  void initState() {
    super.initState();

    start();

    var cityy = read().then((value) => {
          if (value == null) {getData("london")} else {getData(value)}
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: data != null
          ? AppBar(
              elevation: 0,
              title: SpecialText(
                text: header[0].toUpperCase() + header.substring(1),
                fontSize: 25,
              ),
              backgroundColor: Colors.black.withOpacity(0.4),
              leading: IconButton(
                onPressed: () {
                  return showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text("Enter your city name"),
                      content: TextField(
                        controller: text_1,
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                      actions: <Widget>[
                        FlatButton(
                            onPressed: () {
                              if (text_1.text != "") {
                                Navigator.of(ctx).pop();
                                getData(text_1.text);
                                setState(() {});
                              } else {
                                Fluttertoast.showToast(
                                  msg: "City name was empty",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                  backgroundColor: Colors.black,
                                  textColor: Colors.white,
                                );
                              }
                            },
                            child: Text(
                              "OK",
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            )),
                      ],
                    ),
                  );
                },
                icon: Icon(
                  Icons.location_pin,
                  size: 40,
                  color: Colors.red,
                ),
              ),
            )
          : null,
      body: data != null && hours != null
          ? Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      // image: NetworkImage('https://source.unsplash.com/random'),
                      image: AssetImage('images/' + city_data[16]),
                      // image: AssetImage('images/test.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                RefreshIndicator(
                  displacement: 60,
                  backgroundColor: Colors.black.withOpacity(1),
                  onRefresh: refresh,
                  child: Container(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 95),
                      child: SingleChildScrollView(
                        child: Container(
                          height: 1000,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 30, bottom: 15, right: 10, left: 10),
                                child: Container(
                                  height: 170,
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(15.0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SpecialText(
                                                  text:
                                                      "$weekday $days $months $years",
                                                  fontSize: 14,
                                                  color: Colors.white,
                                                  isBold: true,
                                                ),
                                                SpecialText(
                                                  text: "$hours:$minutes",
                                                  color: Colors.white
                                                      .withOpacity(0.9),
                                                  fontSize: 35,
                                                )
                                              ],
                                            ),
                                          ),
                                          SpecialText(
                                            text: city_data[0] + "°C",
                                            fontSize: 50,
                                          ),
                                          Flexible(
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: SpecialText(
                                                text: city_data[5],
                                                fontSize: 17,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      Flexible(
                                        child: SpecialText(
                                          text: "Max: " +
                                              city_data[2] +
                                              "° Min: " +
                                              city_data[1] +
                                              "° \n Wind: " +
                                              city_data[4] +
                                              ", " +
                                              city_data[3] +
                                              " km/h",
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 1, bottom: 15, right: 10, left: 10),
                                child: Container(
                                  height: 300,
                                  width: 2000,
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 100,
                                        height: 100,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                              image: AssetImage(
                                                  'images/' + city_data[6]),
                                              fit: BoxFit.cover),
                                        ),
                                      ),
                                      // Divider(
                                      //   color: Colors.white,
                                      //   thickness: 1 / 2,
                                      //   height: 0.5,
                                      //   indent: 25,
                                      //   endIndent: 25,
                                      // ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          SpecialContainer(
                                            image: 'images/humidity.png',
                                            leading: "Humidity",
                                            header: city_data[10] + '%',
                                          ),
                                          SpecialContainer(
                                            image: 'images/pressure.png',
                                            leading: "Pressure",
                                            header: city_data[9] + " hpa",
                                          ),
                                          SpecialContainer(
                                            image: 'images/visible.webp',
                                            leading: "Visibility",
                                            header: city_data[13] + ' km',
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    bottom: 30, right: 10, left: 10),
                                child: Container(
                                  height: 300,
                                  width: 2000,
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Center(
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(top: 7.0),
                                          child: SpecialText(
                                            text: "Other Details",
                                            fontSize: 30,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 16.0, left: 15.0),
                                        child: SpecialText(
                                          text: "Latitude:               " +
                                              city_data[7],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 10.0, left: 15.0),
                                        child: SpecialText(
                                          text: "Longitude:            " +
                                              city_data[8],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 10.0, left: 15.0),
                                        child: SpecialText(
                                          text: "SunRise:                " +
                                              city_data[11],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 10.0, left: 15.0),
                                        child: SpecialText(
                                          text: "Sunset:                  " +
                                              city_data[12],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 10.0, left: 15.0),
                                        child: SpecialText(
                                          text: "Feels Like:             " +
                                              city_data[14] +
                                              '°C',
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 10.0, left: 15.0),
                                        child: SpecialText(
                                            text: "Country:                " +
                                                city_data[15] +
                                                ''),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Center(
              child: CircularProgressIndicator(),
            ),
    );
  }
}
