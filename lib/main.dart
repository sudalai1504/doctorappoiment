import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' as launcher;

// ✅ GLOBAL BOOKING HISTORY LIST
List<Map<String, String>> bookingHistory = [];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Doctor App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

// 🌟 Splash Screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("images/doctor_splash.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}

// 💊 Login Screen
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    final pass = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const HeaderSection(title: "Login"),
          const SizedBox(height: 60),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  TextField(
                    controller: email,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.email),
                      labelText: "Email Address",
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: pass,
                    obscureText: true,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.lock),
                      labelText: "Password",
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const CategoriesScreen()));
                      },
                      child: const Text("LOGIN",
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 14),
                  GestureDetector(
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const CreateAccountScreen())),
                    child: const Text("Create New Account",
                        style: TextStyle(
                            color: Colors.red, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 🧩 Header UI
class HeaderSection extends StatelessWidget {
  final String title;
  const HeaderSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 220,
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("images/loginbackground.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Text(title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
            ),
          ),
        ),
        const Positioned(
          bottom: -25,
          left: 0,
          right: 0,
          child: CircleAvatar(
            radius: 45,
            backgroundColor: Colors.white,
            child: Image(image: AssetImage("images/pills_icon.png")),
          ),
        )
      ],
    );
  }
}

// 🧾 Create Account
class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Profile", style: TextStyle(color: Colors.white)),
      ),
      body: const Center(
          child: Text("Profile / Edit Page Coming Soon...",
              style: TextStyle(fontSize: 18))),
    );
  }
}

// ✅ Categories Screen
class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  int selectedIndex = 1;

  callNumber(String number) async {
    await launcher.launchUrl(Uri(scheme: 'tel', path: number));
  }

  List<Map<String, String>> categories = [
    {"title": "Child Specialist", "image": "images/child_specialist.png"},
    {"title": "Dentist", "image": "images/dentist.png"},
    {"title": "Neurologists", "image": "images/neurologists.png"},
    {"title": "Dermatologists", "image": "images/dermatologists.png"},
    {"title": "Cardiology", "image": "images/cardiology.png"},
    {"title": "Diabetology", "image": "images/diabetology.png"},
    {"title": "Nephrologist", "image": "images/kidney.png"},
    {"title": "Hepatologist", "image": "images/liver.png"},
  ];

  @override
  Widget build(BuildContext context) {
    if (selectedIndex == 0) {
      Future.microtask(() {
        setState(() => selectedIndex = 1);
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const AboutScreen()));
      });
    } else if (selectedIndex == 2) {
      Future.microtask(() {
        setState(() => selectedIndex = 1);
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const SupportScreen()));
      });
    } else if (selectedIndex == 3) {
      Future.microtask(() {
        setState(() => selectedIndex = 1);
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const CreateAccountScreen()));
      });
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Medicine Categories",
            style: TextStyle(color: Colors.white)),
      ),

      drawer: Drawer(
        backgroundColor: Colors.white,
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("images/loginbackground.png"),
                      fit: BoxFit.cover),
                ),
                accountName: const Text("Your Name",
                    style: TextStyle(color: Colors.white)),
                accountEmail: const Text("your@email",
                    style: TextStyle(color: Colors.white70)),
                currentAccountPicture: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Colors.red, size: 42),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.person, color: Colors.red),
                title: const Text("Edit Profile"),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.support_agent, color: Colors.red),
                title: const Text("Support"),
                onTap: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const SupportScreen())),
              ),
              ListTile(
                leading: const Icon(Icons.history, color: Colors.red),
                title: const Text("Booking History"),
                onTap: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const BookingHistoryScreen())),
              ),
              ListTile(
                leading: const Icon(Icons.lock, color: Colors.red),
                title: const Text("Change Password"),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.local_hospital, color: Colors.red),
                title: const Text("Emergency Ambulance"),
                onTap: () => callNumber("108"),
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text("Logout", style: TextStyle(color: Colors.red)),
                onTap: () => Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (_) => const LoginScreen())),
              ),
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemBuilder: (context, index) => InkWell(
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => DoctorListScreen(
                        categoryName: categories[index]["title"]!))),
            child: Card(
              elevation: 4,
              child: Column(
                children: [
                  Expanded(
                      child: Image.asset(categories[index]["image"]!,
                          fit: BoxFit.cover)),
                  const SizedBox(height: 6),
                  Text(categories[index]["title"]!,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                ],
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        onTap: (value) => setState(() => selectedIndex = value),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.info_outline), label: "About Us"),
          BottomNavigationBarItem(
              icon: Icon(Icons.category), label: "Categories"),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: "Contact"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}

// ✅ Doctor List Screen
class DoctorListScreen extends StatefulWidget {
  final String categoryName;
  const DoctorListScreen({super.key, required this.categoryName});

  @override
  State<DoctorListScreen> createState() => _DoctorListScreenState();
}

class _DoctorListScreenState extends State<DoctorListScreen> {
  String searchText = "";

  final Map<String, List<Map<String, String>>> doctorData = {
    "Child Specialist": [
      {"name": "Dr. Kannan", "fees": "₹400"},
      {"name": "Dr. Meena", "fees": "₹350"},
    ],
    "Dentist": [
      {"name": "Dr. Srinivasan", "fees": "₹500"},
      {"name": "Dr. Pavithra", "fees": "₹450"},
    ],
    "Neurologists": [
      {"name": "Dr. Mohan", "fees": "₹800"},
      {"name": "Dr. Lakshmi", "fees": "₹750"},
    ],
    "Dermatologists": [
      {"name": "Dr. Divya", "fees": "₹600"},
      {"name": "Dr. Karthik", "fees": "₹550"},
    ],
    "Cardiology": [
      {"name": "Dr. Rajesh", "fees": "₹1000"},
      {"name": "Dr. Shalini", "fees": "₹900"},
    ],
    "Diabetology": [
      {"name": "Dr. Vijay", "fees": "₹500"},
      {"name": "Dr. Preethi", "fees": "₹450"},
    ],
    "Nephrologist": [
      {"name": "Dr. Kumar", "fees": "₹700"},
      {"name": "Dr. Anitha", "fees": "₹650"},
    ],
    "Hepatologist": [
      {"name": "Dr. Madhan", "fees": "₹600"},
      {"name": "Dr. Lavanya", "fees": "₹550"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> doctors = doctorData[widget.categoryName] ?? [];
    List<Map<String, String>> filteredDoctors = doctors
        .where((d) => d["name"]!.toLowerCase().contains(searchText.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text(widget.categoryName, style: const TextStyle(color: Colors.white)),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: (value) => setState(() => searchText = value),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search Doctor...",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filteredDoctors.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(filteredDoctors[index]["name"]!,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("Consultation Fees: ${filteredDoctors[index]["fees"]!}"),
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AppointmentScreen(
                              doctorName: filteredDoctors[index]["name"]!,
                              doctorFees: filteredDoctors[index]["fees"]!,
                            ),
                          ),
                        );
                      },
                      child: const Text("Book"),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ✅ Appointment Screen (with scroll fix)
class AppointmentScreen extends StatefulWidget {
  final String doctorName;
  final String doctorFees;

  const AppointmentScreen({super.key, required this.doctorName, required this.doctorFees});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  DateTime? selectedDate;
  String? selectedTime;
  String paymentMethod = "Cash";

  final cardName = TextEditingController();
  final cardNumber = TextEditingController();
  final expiryDate = TextEditingController();
  final cvv = TextEditingController();
  final upiId = TextEditingController();

  List<String> timeSlots = [
    "09:00 AM - 10:00 AM",
    "11:00 AM - 12:00 PM",
    "02:00 PM - 03:00 PM",
    "06:00 PM - 07:00 PM",
  ];

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  Widget paymentFields() {
    if (paymentMethod == "Card") {
      return Column(
        children: [
          TextField(
            controller: cardName,
            decoration: const InputDecoration(labelText: "Card Holder Name"),
          ),
          TextField(
            controller: cardNumber,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Card Number"),
          ),
          TextField(
            controller: expiryDate,
            decoration: const InputDecoration(labelText: "Expiry Date (MM/YY)"),
          ),
          TextField(
            controller: cvv,
            obscureText: true,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "CVV"),
          ),
        ],
      );
    } else if (paymentMethod == "UPI") {
      return TextField(
        controller: upiId,
        decoration: const InputDecoration(labelText: "Enter UPI ID (e.g. abc@upi)"),
      );
    }
    return Container();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Book Appointment", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.doctorName,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text("Consultation Fees: ${widget.doctorFees}",
                  style: const TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 25),

              const Text("Select Date:", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: pickDate,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.red),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    selectedDate == null
                        ? "Choose Date"
                        : "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 25),
              const Text("Select Time:", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),

              Wrap(
                spacing: 10,
                children: timeSlots.map((time) {
                  return ChoiceChip(
                    label: Text(time),
                    selected: selectedTime == time,
                    selectedColor: Colors.red,
                    labelStyle: TextStyle(
                        color: selectedTime == time ? Colors.white : Colors.black),
                    onSelected: (value) {
                      setState(() => selectedTime = time);
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),
              const Text("Payment Method:", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Radio(value: "Cash", groupValue: paymentMethod, onChanged: (val) => setState(() => paymentMethod = val!)),
                  const Text("Cash"),
                  Radio(value: "Card", groupValue: paymentMethod, onChanged: (val) => setState(() => paymentMethod = val!)),
                  const Text("Card"),
                  Radio(value: "UPI", groupValue: paymentMethod, onChanged: (val) => setState(() => paymentMethod = val!)),
                  const Text("UPI"),
                ],
              ),

              paymentFields(),
              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    if (selectedDate == null || selectedTime == null) return;

                    // ✅ Save into History
                    bookingHistory.add({
                      "doctor": widget.doctorName,
                      "fees": widget.doctorFees,
                      "date": "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                      "time": selectedTime!,
                      "payment": paymentMethod,
                    });

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BookingSuccessScreen(
                          doctorName: widget.doctorName,
                          doctorFees: widget.doctorFees,
                          date: "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                          time: selectedTime!,
                          paymentMethod: paymentMethod,
                        ),
                      ),
                    );
                  },
                  child: const Text("Confirm Booking", style: TextStyle(fontSize: 17)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ✅ NEW SCREEN → BOOKING SUCCESS
class BookingSuccessScreen extends StatelessWidget {
  final String doctorName, doctorFees, date, time, paymentMethod;

  const BookingSuccessScreen({
    super.key,
    required this.doctorName,
    required this.doctorFees,
    required this.date,
    required this.time,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Booking Confirmed", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("✅ Appointment Confirmed!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            Text("Doctor: $doctorName", style: const TextStyle(fontSize: 18)),
            Text("Fees: $doctorFees", style: const TextStyle(fontSize: 18)),
            Text("Date: $date", style: const TextStyle(fontSize: 18)),
            Text("Time: $time", style: const TextStyle(fontSize: 18)),
            Text("Payment: $paymentMethod", style: const TextStyle(fontSize: 18)),

            const Spacer(),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text("Back to Categories"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ✅ NEW SCREEN → BOOKING HISTORY
class BookingHistoryScreen extends StatelessWidget {
  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Booking History", style: TextStyle(color: Colors.white)),
      ),
      body: bookingHistory.isEmpty
          ? const Center(child: Text("No Bookings Yet", style: TextStyle(fontSize: 18)))
          : ListView.builder(
        itemCount: bookingHistory.length,
        itemBuilder: (context, index) {
          final booking = bookingHistory[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(booking["doctor"]!,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                "Fees: ${booking["fees"]}\nDate: ${booking["date"]}\nTime: ${booking["time"]}\nPayment: ${booking["payment"]}",
                style: const TextStyle(height: 1.4),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ✅ Support Screen
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  callNumber(String number) async {
    await launcher.launchUrl(Uri(scheme: 'tel', path: number));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(backgroundColor: Colors.red, title: const Text("Support", style: TextStyle(color: Colors.white))),
      body: ListView(
        children: [
          ListTile(title: const Text("Reception"), subtitle: const Text("8765456903"), onTap: () => callNumber("8765456903")),
          ListTile(title: const Text("Medicine Shop"), subtitle: const Text("7654345876"), onTap: () => callNumber("7654345876")),
          ListTile(title: const Text("Insurance Claim"), subtitle: const Text("87654345654"), onTap: () => callNumber("87654345654")),
        ],
      ),
    );
  }
}

// ✅ About Screen
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.red,
          title: const Text("About Us", style: TextStyle(color: Colors.white)),
          leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context))),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "Our hospital has been serving the community for more than 25 years.\n\n"
              "We provide advanced medical care with experienced doctors.\n\n"
              "Our mission is to provide affordable and compassionate treatment.",
          style: TextStyle(fontSize: 16, height: 1.5),
          textAlign: TextAlign.justify,
        ),
      ),
    );
  }
}
