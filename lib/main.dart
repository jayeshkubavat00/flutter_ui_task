// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.light,
//     ),
//   );
//   runApp(const DashboardApp());
// }

// class DashboardApp extends StatelessWidget {
//   const DashboardApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Shop Dashboard',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primaryColor: const Color(0xFFEF4444),
//         scaffoldBackgroundColor: const Color(0xFFFFFFFF),
//         useMaterial3: false,
//       ),
//       home: const MainNavigationScreen(),
//     );
//   }
// }

// class MainNavigationScreen extends StatefulWidget {
//   const MainNavigationScreen({Key? key}) : super(key: key);

//   @override
//   State<MainNavigationScreen> createState() => _MainNavigationScreenState();
// }

// class _MainNavigationScreenState extends State<MainNavigationScreen> {
//   int _selectedIndex = 0;

//   final List<Widget> _screens = [
//     const HomeScreen(),
//     const Center(child: Text('Search')),
//     const Center(child: Text('Upload')),
//     const Center(child: Text('Reels')),
//     const Center(child: Text('Deals')),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_selectedIndex],
//       bottomNavigationBar: Container(
//         height: 90,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 8,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: SafeArea(
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               _buildNavItem(Icons.storefront, 'Shop', 0),
//               _buildNavItem(Icons.search, 'Search', 1),
//               _buildNavItem(Icons.arrow_upward_rounded, 'Upload', 2),
//               _buildNavItem(Icons.play_circle_outline, 'Reels', 3),
//               _buildNavItem(Icons.local_offer_outlined, 'Deals', 4),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildNavItem(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return GestureDetector(
//       onTap: () => setState(() => _selectedIndex = index),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             icon,
//             color:
//                 isSelected ? const Color(0xFFDC2626) : const Color(0xFF9CA3AF),
//             size: 26,
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               color: isSelected
//                   ? const Color(0xFFDC2626)
//                   : const Color(0xFF9CA3AF),
//               fontSize: 10,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [Color(0xFFEF4444), Color(0xFFEF4444), Colors.white],
//           stops: [0.0, 0.28, 0.28],
//         ),
//       ),
//       child: SafeArea(
//         child: SingleChildScrollView(
//           physics: const ClampingScrollPhysics(),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildHeader(),
//               const SizedBox(height: 16),
//               _buildStatsCards(context),
//               const SizedBox(height: 20),
//               Container(
//                 color: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _buildFinanceWorkSection(context),
//                     const SizedBox(height: 20),
//                     _buildOrdersEmployeesSection(),
//                     const SizedBox(height: 100),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Container(
//             width: 54,
//             height: 54,
//             decoration: BoxDecoration(
//               color: const Color(0xFFFCA5A5).withOpacity(0.4),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: const Center(
//               child: Icon(
//                 Icons.apps,
//                 color: Colors.white,
//                 size: 24,
//               ),
//             ),
//           ),
//           Row(
//             children: [
//               const Text(
//                 'Mayur',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Container(
//                 width: 42,
//                 height: 42,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                       color: Colors.white.withOpacity(0.5), width: 2),
//                   image: const DecorationImage(
//                     image: NetworkImage('https://i.pravatar.cc/150?img=12'),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatsCards(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Row(
//         children: [
//           Expanded(
//             child: _StatCard(
//               title: "Today's Shop P & L",
//               amount: '₹75,00,000',
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _StatCard(
//               title: "Today's Employees P & L",
//               amount: '₹75,00,00',
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFinanceWorkSection(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Finance & Work',
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w700,
//             color: Color(0xFF000000),
//           ),
//         ),
//         const SizedBox(height: 20),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             _FeatureButton(
//               icon: Icons.wallet,
//               label: 'Expenses',
//               iconColor: const Color(0xFFF59E0B),
//               backgroundColor: const Color(0xFFFEF3C7),
//             ),
//             _FeatureButton(
//               icon: Icons.account_balance_wallet,
//               label: 'Account',
//               iconColor: const Color(0xFF10B981),
//               backgroundColor: const Color(0xFFD1FAE5),
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => const AccountScreen()),
//                 );
//               },
//             ),
//             _FeatureButton(
//               icon: Icons.access_time,
//               label: 'Late Work',
//               iconColor: const Color(0xFF3B82F6),
//               backgroundColor: const Color(0xFFDBEAFE),
//               badge: 123,
//             ),
//           ],
//         ),
//         const SizedBox(height: 20),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             _FeatureButton(
//               icon: Icons.list_alt,
//               label: 'Order List',
//               iconColor: const Color(0xFFF59E0B),
//               backgroundColor: const Color(0xFFFED7AA),
//             ),
//             _FeatureButton(
//               icon: Icons.inventory_2,
//               label: 'Ready Packet',
//               iconColor: const Color(0xFFEF4444),
//               backgroundColor: const Color(0xFFFEE2E2),
//               badge: 123,
//             ),
//             _FeatureButton(
//               icon: Icons.cancel,
//               label: 'Rejected Work',
//               iconColor: const Color(0xFFEC4899),
//               backgroundColor: const Color(0xFFFCE7F3),
//               badge: 123,
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildOrdersEmployeesSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Orders & Employees',
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w700,
//             color: Color(0xFF000000),
//           ),
//         ),
//         const SizedBox(height: 20),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             _FeatureButton(
//               icon: Icons.add_shopping_cart,
//               label: 'New Order',
//               iconColor: const Color(0xFFEC4899),
//               backgroundColor: const Color(0xFFFCE7F3),
//             ),
//             _FeatureButton(
//               icon: Icons.shopping_cart_checkout_rounded,
//               label: 'Order Limit',
//               iconColor: const Color(0xFFF59E0B),
//               backgroundColor: const Color(0xFFFED7AA),
//             ),
//             _FeatureButton(
//               icon: Icons.qr_code_scanner,
//               label: 'Scan Work',
//               iconColor: const Color(0xFF3B82F6),
//               backgroundColor: const Color(0xFFDBEAFE),
//             ),
//           ],
//         ),
//         const SizedBox(height: 20),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             _FeatureButton(
//               icon: Icons.access_time,
//               label: 'Attendance',
//               iconColor: const Color(0xFF8B5CF6),
//               backgroundColor: const Color(0xFFEDE9FE),
//             ),
//             _FeatureButton(
//               icon: Icons.people,
//               label: 'Employees',
//               iconColor: const Color(0xFF06B6D4),
//               backgroundColor: const Color(0xFFCFFAFE),
//             ),
//             _FeatureButton(
//               icon: Icons.event_note,
//               label: 'Leave requests',
//               iconColor: const Color(0xFFF59E0B),
//               backgroundColor: const Color(0xFFFED7AA),
//               badge: 123,
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class _StatCard extends StatelessWidget {
//   final String title;
//   final String amount;

//   const _StatCard({
//     required this.title,
//     required this.amount,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           AutoSizeText(
//             title,
//             style: const TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF000000),
//               height: 1.4,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               AutoSizeText(
//                 amount,
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFFEF4444),
//                   letterSpacing: -0.5,
//                 ),
//               ),
//               const SizedBox(width: 8),
//               const Icon(
//                 Icons.trending_down,
//                 color: Color(0xFFEF4444),
//                 size: 24,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _FeatureButton extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color iconColor;
//   final Color backgroundColor;
//   final int? badge;
//   final VoidCallback? onTap;

//   const _FeatureButton({
//     required this.icon,
//     required this.label,
//     required this.iconColor,
//     required this.backgroundColor,
//     this.badge,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: SizedBox(
//         width: (MediaQuery.of(context).size.width - 60) / 3,
//         child: Column(
//           children: [
//             Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 Container(
//                   width: 70,
//                   height: 70,
//                   decoration: BoxDecoration(
//                     color: backgroundColor,
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     icon,
//                     color: iconColor,
//                     size: 32,
//                   ),
//                 ),
//                 if (badge != null)
//                   Positioned(
//                     top: -4,
//                     right: -4,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 6, vertical: 3),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFEF4444),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       constraints:
//                           const BoxConstraints(minWidth: 28, minHeight: 20),
//                       child: Center(
//                         child: Text(
//                           '$badge',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 10,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Text(
//               label,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//                 color: Color(0xFF000000),
//                 height: 1.2,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class AccountScreen extends StatefulWidget {
//   const AccountScreen({Key? key}) : super(key: key);

//   @override
//   State<AccountScreen> createState() => _AccountScreenState();
// }

// class _AccountScreenState extends State<AccountScreen> {
//   String selectedPeriod = 'Today';

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Color(0xFF000000)),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           'Account',
//           style: TextStyle(
//             color: Color(0xFF000000),
//             fontSize: 22,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//         centerTitle: false,
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildPeriodSelector(),
//               const SizedBox(height: 24),
//               _buildSalesChart(),
//               const SizedBox(height: 32),
//               const Text(
//                 'Payment mode',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF000000),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               _buildPaymentModes(),
//               const SizedBox(height: 32),
//               const Text(
//                 'Financial Summary',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF000000),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               _buildFinancialSummary(),
//               const SizedBox(height: 32),
//               _buildAdvancesSection(),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildPeriodSelector() {
//     return Container(
//       padding: const EdgeInsets.all(6),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF3F4F6),
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Row(
//         children: ['Today', 'Month', 'Year', 'Overall'].map((period) {
//           final isSelected = selectedPeriod == period;
//           return Expanded(
//             child: GestureDetector(
//               onTap: () => setState(() => selectedPeriod = period),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 12),
//                 decoration: BoxDecoration(
//                   color:
//                       isSelected ? const Color(0xFFEF4444) : Colors.transparent,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Text(
//                   period,
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     color: isSelected ? Colors.white : const Color(0xFF6B7280),
//                     fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   Widget _buildSalesChart() {
//     final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug'];
//     final values = [200.0, 150.0, 100.0, 50.0, 10.0, 0.0, 0.0, 0.0];
//     final maxValue = 200.0;

//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
//       ),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Net sales',
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Color(0xFF6B7280),
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   SizedBox(height: 6),
//                   Text(
//                     '¥5,00,000',
//                     style: TextStyle(
//                       fontSize: 32,
//                       fontWeight: FontWeight.w700,
//                       color: Color(0xFF000000),
//                       letterSpacing: -0.5,
//                     ),
//                   ),
//                 ],
//               ),
//               Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: const Color(0xFFE5E7EB)),
//                 ),
//                 child: const Row(
//                   children: [
//                     Text(
//                       '2025',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w700,
//                         fontSize: 16,
//                         color: Color(0xFF000000),
//                       ),
//                     ),
//                     SizedBox(width: 6),
//                     Icon(Icons.arrow_drop_down,
//                         size: 24, color: Color(0xFF000000)),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 32),
//           SizedBox(
//             height: 200,
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: List.generate(months.length, (index) {
//                 return Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 4),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Expanded(
//                           child: Align(
//                             alignment: Alignment.bottomCenter,
//                             child: Container(
//                               width: double.infinity,
//                               height: (values[index] / maxValue) * 200,
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFFEF4444),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 12),
//                         Text(
//                           months[index],
//                           style: const TextStyle(
//                             fontSize: 12,
//                             color: Color(0xFF000000),
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPaymentModes() {
//     return Row(
//       children: [
//         Expanded(
//           child: Column(
//             children: [
//               _PaymentCard(
//                 icon: Icons.payments,
//                 label: 'Cash',
//                 amount: '¥2,50,000',
//                 iconColor: const Color(0xFFF97316),
//                 backgroundColor: const Color(0xFFFFEDD5),
//               ),
//               const SizedBox(height: 16),
//               _PaymentCard(
//                 icon: Icons.credit_card,
//                 label: 'Card',
//                 amount: '¥75,000',
//                 iconColor: const Color(0xFF8B5CF6),
//                 backgroundColor: const Color(0xFFEDE9FE),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: Column(
//             children: [
//               _PaymentCard(
//                 icon: Icons.phone_android,
//                 label: 'UPI',
//                 amount: '¥1,50,000',
//                 iconColor: const Color(0xFF8B5CF6),
//                 backgroundColor: const Color(0xFFEDE9FE),
//               ),
//               const SizedBox(height: 16),
//               _PaymentCard(
//                 icon: Icons.account_balance,
//                 label: 'OD',
//                 amount: '¥25,000',
//                 iconColor: const Color(0xFF10B981),
//                 backgroundColor: const Color(0xFFD1FAE5),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildFinancialSummary() {
//     return Row(
//       children: [
//         Expanded(
//           child: _SummaryCard(
//             icon: Icons.shopping_basket,
//             label: 'Orders',
//             amount: '¥6,00,000',
//             iconColor: const Color(0xFF3B82F6),
//             backgroundColor: const Color(0xFFDBEAFE),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: _SummaryCard(
//             icon: Icons.account_balance_wallet,
//             label: 'Advances',
//             amount: '¥50,000',
//             iconColor: const Color(0xFF10B981),
//             backgroundColor: const Color(0xFFD1FAE5),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildAdvancesSection() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Advances',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF000000),
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             '¥50,000',
//             style: const TextStyle(
//               fontSize: 32,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF000000),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _PaymentCard extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String amount;
//   final Color iconColor;
//   final Color backgroundColor;

//   const _PaymentCard({
//     required this.icon,
//     required this.label,
//     required this.amount,
//     required this.iconColor,
//     required this.backgroundColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 40,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   color: backgroundColor,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(icon, color: iconColor, size: 22),
//               ),
//               const SizedBox(width: 10),
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF000000),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Text(
//             amount,
//             style: const TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF000000),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _SummaryCard extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String amount;
//   final Color iconColor;
//   final Color backgroundColor;

//   const _SummaryCard({
//     required this.icon,
//     required this.label,
//     required this.amount,
//     required this.iconColor,
//     required this.backgroundColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 52,
//             height: 52,
//             decoration: BoxDecoration(
//               color: backgroundColor,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Icon(icon, color: iconColor, size: 28),
//           ),
//           const SizedBox(height: 14),
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 14,
//               color: Color(0xFF6B7280),
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             amount,
//             style: const TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.w700,
//               color: Color(0xFF000000),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_ui_task/utils/app_colors.dart';
import 'package:flutter_ui_task/utils/app_strings.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const DashboardApp());
}

class DashboardApp extends StatelessWidget {
  const DashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.white,
        useMaterial3: false,
      ),
      home: const MainNavigationScreen(),
    );
  }
}
