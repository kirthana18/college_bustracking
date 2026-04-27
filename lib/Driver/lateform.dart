// // import 'dart:io';
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:firebase_database/firebase_database.dart';
// // import 'package:flutter/material.dart';
// // import 'package:intl/intl.dart';
// //
// // void main() {
// //   runApp(MaterialApp(
// //     home: latee(),
// //   ));
// // }
// //
// // class latee extends StatefulWidget {
// //   const latee({Key? key}) : super(key: key);
// //
// //   @override
// //   _LateFormState createState() => _LateFormState();
// // }
// //
// // class _LateFormState extends State<latee> {
// //   final TextEditingController _driverNameController = TextEditingController();
// //   final TextEditingController _busNumberController = TextEditingController();
// //   final TextEditingController _busNameController = TextEditingController();
// //   final TextEditingController _routeController = TextEditingController();
// //   final TextEditingController _locationController = TextEditingController();
// //   final TextEditingController _latetimeController = TextEditingController();
// //   final TextEditingController _latereasonController = TextEditingController();
// //   final TextEditingController _timeController = TextEditingController();
// //   final TextEditingController _dateController = TextEditingController();
// //
// //   final List<String> _categories = ['College to Route', 'Route to College'];
// //   late String _selectedCategory = 'College to Route';
// //
// //   DateTime currentDate = DateTime.now();
// //   late String formattedDate;
// //   late String formattedTime;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     formattedDate = DateFormat('yyyy-MM-dd').format(currentDate);
// //     _dateController.text = formattedDate;
// //     formattedTime = DateFormat('HH:mm:ss').format(currentDate);
// //     _timeController.text = formattedTime;
// //   }
// //
// //   Future<void> _saveProduct() async {
// //     var data = {
// //       "drivername": _driverNameController.text,
// //       "busnumber": _busNumberController.text,
// //       "busname": _busNameController.text,
// //       "route": _routeController.text,
// //       "location": _locationController.text,
// //       "latetime": _latetimeController.text,
// //       "reason": _latereasonController.text,
// //       "time": _timeController.text,
// //       "date": _dateController.text,
// //       "status1": 'request',
// //       "status2": 'request',
// //       "category": _selectedCategory,
// //     };
// //
// //     try {
// //       FirebaseAuth _auth = FirebaseAuth.instance;
// //       User? user = _auth.currentUser;
// //       String? userId = user?.uid;
// //
// //       DatabaseReference _database = FirebaseDatabase.instance.reference();
// //       String? dataKey = _database.child('Lateform').push().key;
// //       await _database.child('Lateform').child(userId!).set({
// //         "drivername": _driverNameController.text,
// //         "busnumber": _busNumberController.text,
// //         "busname": _busNameController.text,
// //         "route": _routeController.text,
// //         "mobile": _latetimeController.text,
// //         "location": _locationController.text,
// //         "reason": _latereasonController.text,
// //         "status1": 'request',
// //         "status2": 'request',
// //         "time": _timeController.text,
// //         "date": _dateController.text,
// //         "udkey": userId! + dataKey!,
// //         "pkey": userId,
// //         "category": _selectedCategory,
// //       });
// //
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Center(
// //             child: Text(
// //               'Submitted Successfully',
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: 16.0,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //           ),
// //           behavior: SnackBarBehavior.floating,
// //           backgroundColor: Colors.blue,
// //           elevation: 4.0,
// //         ),
// //       );
// //
// //       _driverNameController.clear();
// //       _busNumberController.clear();
// //       _busNameController.clear();
// //       _routeController.clear();
// //       _latetimeController.clear();
// //       _latereasonController.clear();
// //       _locationController.clear();
// //     } catch (e) {
// //       print('Error saving product: $e');
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Apply'),
// //         actions: [
// //           IconButton(
// //             onPressed: _saveProduct,
// //             icon: Icon(Icons.save),
// //           ),
// //         ],
// //         leading: IconButton(
// //           onPressed: () {
// //             print('Unknown Person Button Pressed');
// //           },
// //           icon: CircleAvatar(
// //             child: Icon(Icons.person_outline),
// //           ),
// //         ),
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Card(
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(12.0),
// //           ),
// //           elevation: 8,
// //           child: Padding(
// //             padding: const EdgeInsets.all(20.0),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.stretch,
// //               children: [
// //                 _buildTextField(
// //                   controller: _driverNameController,
// //                   label: 'Driver Name',
// //                   icon: Icons.person,
// //                 ),
// //                 _buildTextField(
// //                   controller: _busNameController,
// //                   label: 'Bus Name',
// //                   icon: Icons.directions_bus,
// //                 ),
// //                 _buildTextField(
// //                   controller: _busNumberController,
// //                   label: 'Bus Number',
// //                   icon: Icons.bus_alert,
// //                 ),
// //                 _buildTextField(
// //                   controller: _routeController,
// //                   label: 'Route Name',
// //                   icon: Icons.map,
// //                 ),
// //                 _buildTextField(
// //                   controller: _locationController,
// //                   label: 'Location',
// //                   icon: Icons.location_on,
// //                 ),
// //                 _buildTextField(
// //                   controller: _latetimeController,
// //                   label: 'Late Time',
// //                   icon: Icons.access_time,
// //                 ),
// //                 _buildTextField(
// //                   controller: _latereasonController,
// //                   label: 'Reason For Late',
// //                   icon: Icons.access_time,
// //                 ),
// //                 DropdownButtonFormField<String>(
// //                   value: _selectedCategory,
// //                   items: _categories.map((category) {
// //                     return DropdownMenuItem<String>(
// //                       value: category,
// //                       child: Text(category),
// //                     );
// //                   }).toList(),
// //                   onChanged: (value) {
// //                     setState(() {
// //                       _selectedCategory = value!;
// //                     });
// //                   },
// //                   decoration: InputDecoration(
// //                     labelText: 'Choose Path',
// //                     border: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(8.0),
// //                     ),
// //                   ),
// //                 ),
// //                 _buildTextField(
// //                   controller: _dateController,
// //                   label: 'Date',
// //                   icon: Icons.calendar_today,
// //                   readOnly: true,
// //                 ),
// //                 _buildTextField(
// //                   controller: _timeController,
// //                   label: 'Time',
// //                   icon: Icons.access_time,
// //                   readOnly: true,
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildTextField({
// //     required TextEditingController controller,
// //     required String label,
// //     required IconData icon,
// //     bool readOnly = false,
// //   }) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 8.0),
// //       child: TextFormField(
// //         controller: controller,
// //         decoration: InputDecoration(
// //           labelText: label,
// //           prefixIcon: Icon(icon, color: Colors.blue),
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(8.0),
// //             borderSide: BorderSide(color: Colors.blue),
// //           ),
// //           focusedBorder: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(8.0),
// //             borderSide: BorderSide(color: Colors.blueAccent),
// //           ),
// //         ),
// //         readOnly: readOnly,
// //       ),
// //     );
// //   }
// // }
// import 'dart:io';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
//
// void main() {
//   runApp(MaterialApp(
//     home: latee(),
//   ));
// }
//
// class latee extends StatefulWidget {
//   const latee({Key? key}) : super(key: key);
//
//   @override
//   _LateFormState createState() => _LateFormState();
// }
//
// class _LateFormState extends State<latee> with SingleTickerProviderStateMixin {
//   final TextEditingController _driverNameController = TextEditingController();
//   final TextEditingController _busNumberController = TextEditingController();
//   final TextEditingController _busNameController = TextEditingController();
//   final TextEditingController _routeController = TextEditingController();
//   final TextEditingController _locationController = TextEditingController();
//   final TextEditingController _latetimeController = TextEditingController();
//   final TextEditingController _latereasonController = TextEditingController();
//   final TextEditingController _timeController = TextEditingController();
//   final TextEditingController _dateController = TextEditingController();
//
//   final List<String> _categories = ['College to Route', 'Route to College'];
//   late String _selectedCategory = 'College to Route';
//
//   DateTime currentDate = DateTime.now();
//   late String formattedDate;
//   late String formattedTime;
//
//   late TabController _tabController;
//   List<Map<String, dynamic>> _lateSubmissions = [];
//   bool _isLoading = false;
//   DatabaseReference _database = FirebaseDatabase.instance.ref();
//
//   @override
//   void initState() {
//     super.initState();
//     formattedDate = DateFormat('yyyy-MM-dd').format(currentDate);
//     _dateController.text = formattedDate;
//     formattedTime = DateFormat('HH:mm:ss').format(currentDate);
//     _timeController.text = formattedTime;
//
//     _tabController = TabController(length: 2, vsync: this);
//     _tabController.addListener(_handleTabSelection);
//     _fetchLateSubmissions();
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   void _handleTabSelection() {
//     if (_tabController.indexIsChanging) {
//       setState(() {});
//     }
//   }
//
//   Future<void> _fetchLateSubmissions() async {
//     setState(() {
//       _isLoading = true;
//     });
//
//     try {
//       DatabaseEvent event = await _database.child('Lateform').once();
//       DataSnapshot snapshot = event.snapshot;
//
//       List<Map<String, dynamic>> submissions = [];
//
//       if (snapshot.value != null) {
//         Map<dynamic, dynamic> values = snapshot.value as Map<dynamic, dynamic>;
//         values.forEach((key, value) {
//           submissions.add({
//             'key': key,
//             'drivername': value['drivername'] ?? 'N/A',
//             'busnumber': value['busnumber'] ?? 'N/A',
//             'busname': value['busname'] ?? 'N/A',
//             'route': value['route'] ?? 'N/A',
//             'location': value['location'] ?? 'N/A',
//             'latetime': value['mobile'] ?? value['latetime'] ?? 'N/A',
//             'reason': value['reason'] ?? 'N/A',
//             'time': value['time'] ?? 'N/A',
//             'date': value['date'] ?? 'N/A',
//             'status1': value['status1'] ?? 'request',
//             'status2': value['status2'] ?? 'request',
//             'category': value['category'] ?? 'N/A',
//           });
//         });
//       }
//
//       setState(() {
//         _lateSubmissions = submissions;
//         _isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error fetching submissions: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   Future<void> _saveProduct() async {
//     var data = {
//       "drivername": _driverNameController.text,
//       "busnumber": _busNumberController.text,
//       "busname": _busNameController.text,
//       "route": _routeController.text,
//       "location": _locationController.text,
//       "latetime": _latetimeController.text,
//       "reason": _latereasonController.text,
//       "time": _timeController.text,
//       "date": _dateController.text,
//       "status1": 'request',
//       "status2": 'request',
//       "category": _selectedCategory,
//     };
//
//     try {
//       FirebaseAuth _auth = FirebaseAuth.instance;
//       User? user = _auth.currentUser;
//       String? userId = user?.uid;
//
//       DatabaseReference _database = FirebaseDatabase.instance.reference();
//       String? dataKey = _database.child('Lateform').push().key;
//       await _database.child('Lateform').child(userId!).set({
//         "drivername": _driverNameController.text,
//         "busnumber": _busNumberController.text,
//         "busname": _busNameController.text,
//         "route": _routeController.text,
//         "mobile": _latetimeController.text,
//         "location": _locationController.text,
//         "reason": _latereasonController.text,
//         "status1": 'request',
//         "status2": 'request',
//         "time": _timeController.text,
//         "date": _dateController.text,
//         "udkey": userId! + dataKey!,
//         "pkey": userId,
//         "category": _selectedCategory,
//       });
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Center(
//             child: Text(
//               'Submitted Successfully',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 16.0,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           behavior: SnackBarBehavior.floating,
//           backgroundColor: Colors.blue,
//           elevation: 4.0,
//         ),
//       );
//
//       _driverNameController.clear();
//       _busNumberController.clear();
//       _busNameController.clear();
//       _routeController.clear();
//       _latetimeController.clear();
//       _latereasonController.clear();
//       _locationController.clear();
//
//       // Refresh the submissions list
//       _fetchLateSubmissions();
//
//       // Switch to the submissions tab to show the newly added item
//       _tabController.animateTo(1);
//     } catch (e) {
//       print('Error saving product: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Late Submission Management'),
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Colors.white,
//           tabs: [
//             Tab(
//               icon: Icon(Icons.add_circle_outline),
//               text: 'Apply',
//             ),
//             Tab(
//               icon: Icon(Icons.list_alt),
//               text: 'Admin Submissions (${_lateSubmissions.length})',
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             onPressed: _saveProduct,
//             icon: Icon(Icons.save),
//           ),
//         ],
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           // First Tab - Apply Form
//           SingleChildScrollView(
//             padding: const EdgeInsets.all(16.0),
//             child: Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12.0),
//               ),
//               elevation: 8,
//               child: Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     _buildTextField(
//                       controller: _driverNameController,
//                       label: 'Driver Name',
//                       icon: Icons.person,
//                     ),
//                     _buildTextField(
//                       controller: _busNameController,
//                       label: 'Bus Name',
//                       icon: Icons.directions_bus,
//                     ),
//                     _buildTextField(
//                       controller: _busNumberController,
//                       label: 'Bus Number',
//                       icon: Icons.bus_alert,
//                     ),
//                     _buildTextField(
//                       controller: _routeController,
//                       label: 'Route Name',
//                       icon: Icons.map,
//                     ),
//                     _buildTextField(
//                       controller: _locationController,
//                       label: 'Location',
//                       icon: Icons.location_on,
//                     ),
//                     _buildTextField(
//                       controller: _latetimeController,
//                       label: 'Late Time',
//                       icon: Icons.access_time,
//                     ),
//                     _buildTextField(
//                       controller: _latereasonController,
//                       label: 'Reason For Late',
//                       icon: Icons.report_problem,
//                     ),
//                     DropdownButtonFormField<String>(
//                       value: _selectedCategory,
//                       items: _categories.map((category) {
//                         return DropdownMenuItem<String>(
//                           value: category,
//                           child: Text(category),
//                         );
//                       }).toList(),
//                       onChanged: (value) {
//                         setState(() {
//                           _selectedCategory = value!;
//                         });
//                       },
//                       decoration: InputDecoration(
//                         labelText: 'Choose Path',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8.0),
//                         ),
//                         prefixIcon: Icon(Icons.route, color: Colors.blue),
//                       ),
//                     ),
//                     _buildTextField(
//                       controller: _dateController,
//                       label: 'Date',
//                       icon: Icons.calendar_today,
//                       readOnly: true,
//                     ),
//                     _buildTextField(
//                       controller: _timeController,
//                       label: 'Time',
//                       icon: Icons.access_time,
//                       readOnly: true,
//                     ),
//                     SizedBox(height: 20),
//                     ElevatedButton.icon(
//                       onPressed: _saveProduct,
//                       icon: Icon(Icons.send),
//                       label: Text('Submit Late Report'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blue,
//                         padding: EdgeInsets.symmetric(vertical: 15),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           // Second Tab - Admin Submissions List
//           _isLoading
//               ? Center(child: CircularProgressIndicator())
//               : _lateSubmissions.isEmpty
//               ? Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.inbox,
//                   size: 80,
//                   color: Colors.grey.shade400,
//                 ),
//                 SizedBox(height: 16),
//                 Text(
//                   'No Submissions Found',
//                   style: TextStyle(
//                     fontSize: 18,
//                     color: Colors.grey.shade600,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 SizedBox(height: 8),
//                 Text(
//                   'Pull down to refresh',
//                   style: TextStyle(
//                     color: Colors.grey.shade500,
//                   ),
//                 ),
//               ],
//             ),
//           )
//               : RefreshIndicator(
//             onRefresh: _fetchLateSubmissions,
//             child: ListView.builder(
//               padding: EdgeInsets.all(12),
//               itemCount: _lateSubmissions.length,
//               itemBuilder: (context, index) {
//                 final submission = _lateSubmissions[index];
//                 return _buildSubmissionCard(submission);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSubmissionCard(Map<String, dynamic> submission) {
//     Color statusColor;
//     IconData statusIcon;
//
//     switch (submission['status1']) {
//       case 'approved':
//         statusColor = Colors.green;
//         statusIcon = Icons.check_circle;
//         break;
//       case 'rejected':
//         statusColor = Colors.red;
//         statusIcon = Icons.cancel;
//         break;
//       default:
//         statusColor = Colors.orange;
//         statusIcon = Icons.pending;
//     }
//
//     return Card(
//       margin: EdgeInsets.only(bottom: 12),
//       elevation: 3,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                   decoration: BoxDecoration(
//                     color: statusColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(20),
//                     border: Border.all(color: statusColor.withOpacity(0.3)),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(statusIcon, size: 14, color: statusColor),
//                       SizedBox(width: 4),
//                       Text(
//                         submission['status1'].toString().toUpperCase(),
//                         style: TextStyle(
//                           color: statusColor,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 11,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Spacer(),
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: Colors.blue.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     submission['category'],
//                     style: TextStyle(
//                       color: Colors.blue.shade700,
//                       fontSize: 11,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 12),
//             Text(
//               '${submission['drivername']}',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: 8),
//             _buildInfoRow(Icons.directions_bus, 'Bus: ${submission['busname']} (${submission['busnumber']})'),
//             _buildInfoRow(Icons.map, 'Route: ${submission['route']}'),
//             _buildInfoRow(Icons.location_on, 'Location: ${submission['location']}'),
//             _buildInfoRow(Icons.access_time, 'Late by: ${submission['latetime']}'),
//             _buildInfoRow(Icons.report_problem, 'Reason: ${submission['reason']}'),
//             Divider(),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildInfoChip(
//                   icon: Icons.calendar_today,
//                   label: submission['date'],
//                   color: Colors.grey.shade700,
//                 ),
//                 _buildInfoChip(
//                   icon: Icons.schedule,
//                   label: submission['time'],
//                   color: Colors.grey.shade700,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInfoRow(IconData icon, String text) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 3),
//       child: Row(
//         children: [
//           Icon(icon, size: 16, color: Colors.grey.shade600),
//           SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               text,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey.shade800,
//               ),
//               overflow: TextOverflow.ellipsis,
//               maxLines: 2,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildInfoChip({
//     required IconData icon,
//     required String label,
//     required Color color,
//   }) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, size: 14, color: color),
//           SizedBox(width: 4),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               color: color,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     bool readOnly = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextFormField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           prefixIcon: Icon(icon, color: Colors.blue),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.0),
//             borderSide: BorderSide(color: Colors.blue),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.0),
//             borderSide: BorderSide(color: Colors.blueAccent),
//           ),
//         ),
//         readOnly: readOnly,
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(MaterialApp(
    home: latee(),
  ));
}

class latee extends StatefulWidget {
  const latee({Key? key}) : super(key: key);

  @override
  _LateFormState createState() => _LateFormState();
}

class _LateFormState extends State<latee> {
  final TextEditingController _driverNameController = TextEditingController();
  final TextEditingController _busNumberController = TextEditingController();
  final TextEditingController _busNameController = TextEditingController();
  final TextEditingController _routeController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _latetimeController = TextEditingController();
  final TextEditingController _latereasonController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  final List<String> _categories = ['College to Route', 'Route to College'];
  late String _selectedCategory = 'College to Route';

  DateTime currentDate = DateTime.now();
  late String formattedDate;
  late String formattedTime;

  // For late questions
  List<Map<String, dynamic>> _lateQuestions = [];
  bool _isLoadingQuestions = false;
  DatabaseReference _database = FirebaseDatabase.instance.ref();

  @override
  void initState() {
    super.initState();
    formattedDate = DateFormat('yyyy-MM-dd').format(currentDate);
    _dateController.text = formattedDate;
    formattedTime = DateFormat('HH:mm:ss').format(currentDate);
    _timeController.text = formattedTime;

    _fetchLateQuestions();
  }

  Future<void> _fetchLateQuestions() async {
    setState(() {
      _isLoadingQuestions = true;
    });

    try {
      DatabaseEvent event = await _database.child('late_questions').once();
      DataSnapshot snapshot = event.snapshot;

      List<Map<String, dynamic>> questions = [];

      if (snapshot.value != null) {
        Map<dynamic, dynamic> values = snapshot.value as Map<dynamic, dynamic>;
        values.forEach((key, value) {
          questions.add({
            'key': key,
            'question': value['question'] ?? 'Why is the bus late?',
            'selectedOption': value['selectedOption'] ?? 'N/A',
            'date': value['date'] ?? 'N/A',
            'status': value['status'] ?? 'pending',
            'timestamp': value['timestamp'] ?? '',
          });
        });

        // Sort by date (newest first)
        questions.sort((a, b) => b['date'].compareTo(a['date']));
      }

      setState(() {
        _lateQuestions = questions;
        _isLoadingQuestions = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingQuestions = false;
      });
      print('Error fetching late questions: $e');
    }
  }

  Future<void> _saveProduct() async {
    var data = {
      "drivername": _driverNameController.text,
      "busnumber": _busNumberController.text,
      "busname": _busNameController.text,
      "route": _routeController.text,
      "location": _locationController.text,
      "latetime": _latetimeController.text,
      "reason": _latereasonController.text,
      "time": _timeController.text,
      "date": _dateController.text,
      "status1": 'request',
      "status2": 'request',
      "category": _selectedCategory,
    };

    try {
      FirebaseAuth _auth = FirebaseAuth.instance;
      User? user = _auth.currentUser;
      String? userId = user?.uid;

      DatabaseReference _database = FirebaseDatabase.instance.reference();
      String? dataKey = _database.child('Lateform').push().key;
      await _database.child('Lateform').child(userId!).set({
        "drivername": _driverNameController.text,
        "busnumber": _busNumberController.text,
        "busname": _busNameController.text,
        "route": _routeController.text,
        "mobile": _latetimeController.text,
        "location": _locationController.text,
        "reason": _latereasonController.text,
        "status1": 'request',
        "status2": 'request',
        "time": _timeController.text,
        "date": _dateController.text,
        "udkey": userId! + dataKey!,
        "pkey": userId,
        "category": _selectedCategory,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(
            child: Text(
              'Submitted Successfully',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.blue,
          elevation: 4.0,
        ),
      );

      _driverNameController.clear();
      _busNumberController.clear();
      _busNameController.clear();
      _routeController.clear();
      _latetimeController.clear();
      _latereasonController.clear();
      _locationController.clear();
    } catch (e) {
      print('Error saving product: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Apply'),
        actions: [
          IconButton(
            onPressed: _saveProduct,
            icon: Icon(Icons.save),
          ),
          IconButton(
            onPressed: _fetchLateQuestions,
            icon: Icon(Icons.refresh),
          ),
        ],
        leading: IconButton(
          onPressed: () {
            print('Unknown Person Button Pressed');
          },
          icon: CircleAvatar(
            child: Icon(Icons.person_outline),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Form Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildTextField(
                      controller: _driverNameController,
                      label: 'Driver Name',
                      icon: Icons.person,
                    ),
                    _buildTextField(
                      controller: _busNameController,
                      label: 'Bus Name',
                      icon: Icons.directions_bus,
                    ),
                    _buildTextField(
                      controller: _busNumberController,
                      label: 'Bus Number',
                      icon: Icons.bus_alert,
                    ),
                    _buildTextField(
                      controller: _routeController,
                      label: 'Route Name',
                      icon: Icons.map,
                    ),
                    _buildTextField(
                      controller: _locationController,
                      label: 'Location',
                      icon: Icons.location_on,
                    ),
                    _buildTextField(
                      controller: _latetimeController,
                      label: 'Late Time',
                      icon: Icons.access_time,
                    ),
                    _buildTextField(
                      controller: _latereasonController,
                      label: 'Reason For Late',
                      icon: Icons.report_problem,
                    ),
                    DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      items: _categories.map((category) {
                        return DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCategory = value!;
                        });
                      },
                      decoration: InputDecoration(
                        labelText: 'Choose Path',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        prefixIcon: Icon(Icons.route, color: Colors.blue),
                      ),
                    ),
                    _buildTextField(
                      controller: _dateController,
                      label: 'Date',
                      icon: Icons.calendar_today,
                      readOnly: true,
                    ),
                    _buildTextField(
                      controller: _timeController,
                      label: 'Time',
                      icon: Icons.access_time,
                      readOnly: true,
                    ),
                    SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: _saveProduct,
                      icon: Icon(Icons.send),
                      label: Text('Submit Late Report'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Late Questions Section Header
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              child: Row(
                children: [
                  Icon(Icons.help_outline, color: Colors.orange.shade700, size: 24),
                  SizedBox(width: 8),
                  Text(
                    'Late Questions from Admin',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange.shade800,
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_lateQuestions.length} questions',
                      style: TextStyle(
                        color: Colors.orange.shade700,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Late Questions List
            _isLoadingQuestions
                ? Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: CircularProgressIndicator(),
              ),
            )
                : _lateQuestions.isEmpty
                ? Container(
              padding: EdgeInsets.all(30),
              child: Column(
                children: [
                  Icon(
                    Icons.inbox,
                    size: 50,
                    color: Colors.grey.shade400,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No late questions found',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _lateQuestions.length,
              itemBuilder: (context, index) {
                final question = _lateQuestions[index];
                return _buildLateQuestionCard(question);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLateQuestionCard(Map<String, dynamic> question) {
    // Parse date for better display
    String displayDate = 'Unknown date';
    try {
      DateTime dateTime = DateTime.parse(question['date']);
      displayDate = DateFormat('MMM dd, yyyy • hh:mm a').format(dateTime);
    } catch (e) {
      displayDate = question['date'];
    }

    // Color based on option
    Color optionColor = Colors.blue;
    IconData optionIcon = Icons.help;

    switch (question['selectedOption']) {
      case 'Traffic':
        optionColor = Colors.orange;
        optionIcon = Icons.traffic;
        break;
      case 'Bus Breakdown':
        optionColor = Colors.red;
        optionIcon = Icons.build_circle;
        break;
      case 'Passenger Delay':
        optionColor = Colors.blue;
        optionIcon = Icons.people;
        break;
      case 'Weather Problem':
        optionColor = Colors.teal;
        optionIcon = Icons.cloud;
        break;
    }

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: optionColor.withOpacity(0.2)),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: optionColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(optionIcon, color: optionColor, size: 20),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          question['question'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          displayDate,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: optionColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      question['selectedOption'],
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: optionColor,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: optionColor,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'This question was raised to get information about bus delay.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (question['status'] == 'pending') ...[
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.access_time, size: 14, color: Colors.orange.shade700),
                      SizedBox(width: 4),
                      Text(
                        'Pending Response',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.orange.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool readOnly = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blue),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide(color: Colors.blue),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide(color: Colors.blueAccent),
          ),
        ),
        readOnly: readOnly,
      ),
    );
  }
}