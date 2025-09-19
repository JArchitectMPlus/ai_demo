import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1440, 1169),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'ICTSI Container Tracking',
          theme: ThemeData(
            useMaterial3: false,
            fontFamily: 'MyriadPro',
            primaryColor: const Color(0xFFFF6319),
          ),
          home: const ContainerTrackingPage(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}

class ContainerTrackingPage extends StatefulWidget {
  const ContainerTrackingPage({super.key});

  @override
  State<ContainerTrackingPage> createState() => _ContainerTrackingPageState();
}

class _ContainerTrackingPageState extends State<ContainerTrackingPage> {
  final TextEditingController _searchController = TextEditingController();
  bool _myContainerChecked = true;
  String _selectedTerminal = 'Select Terminal';
  String _selectedCategory = 'Select Category';
  String _selectedFreightKind = 'Select Freight Kind';
  String _selectedTransitStatus = 'Select Transit Status';
  int _numberOfRecords = 5;

  // Dropdown options
  final List<String> _terminalOptions = [
    'Select Terminal',
    'AGCT - Manila',
    'MICT - Manila',
    'SBITC - Subic Bay',
    'CGSA - Cavite',
    'ICTSI Rio - Brazil',
    'BICTL - Buenos Aires',
    'VICT - Melbourne',
    'AGCT - Batangas',
  ];

  final List<String> _categoryOptions = [
    'Select Category',
    'IMPORT FULL',
    'EXPORT FULL',
    'IMPORT EMPTY',
    'EXPORT EMPTY',
    'TRANSSHIPMENT',
    'DOMESTIC',
  ];

  final List<String> _freightKindOptions = [
    'Select Freight Kind',
    'FULL',
    'EMPTY',
    'CONTAINER',
    'BREAKBULK',
    'CARGO',
  ];

  final List<String> _transitStatusOptions = [
    'Select Transit Status',
    'For Billing Payment',
    'Inbound',
    'ADVISED',
    'Yard',
    'Departed',
    'Gate Out',
    'Loading',
    'Discharged',
    'Available for Delivery',
    'On Hold',
  ];

  final List<int> _recordsOptions = [5, 10, 25, 50, 100];

  // Sample container data
  final List<Map<String, String>> _containerData = [
    {
      'terminal': 'AGCT',
      'containerNumber': 'ABBU7507940',
      'blBooking': '207444470',
      'category': 'IMPORT FULL',
      'freightKind': 'FULL',
      'size': '40',
      'status': 'For Billing Payment',
    },
    {
      'terminal': 'MICT',
      'containerNumber': 'MOAU6743439',
      'blBooking': '1234567890',
      'category': 'EXPORT FULL',
      'freightKind': 'EMPTY',
      'size': '40',
      'status': 'Inbound',
    },
    {
      'terminal': 'AGCT',
      'containerNumber': 'ABBU7507940',
      'blBooking': '207444470',
      'category': 'IMPORT FULL',
      'freightKind': 'FULL',
      'size': '40',
      'status': 'ADVISED',
    },
    {
      'terminal': 'MICT',
      'containerNumber': 'MOAU6743439',
      'blBooking': '1234567890',
      'category': 'EXPORT FULL',
      'freightKind': 'EMPTY',
      'size': '40',
      'status': 'Yard',
    },
    {
      'terminal': 'AGCT',
      'containerNumber': 'ABBU7507940',
      'blBooking': '207444470',
      'category': 'IMPORT FULL',
      'freightKind': 'FULL',
      'size': '40',
      'status': 'Departed',
    },
    {
      'terminal': 'MICT',
      'containerNumber': 'MOAU6743439',
      'blBooking': '1234567890',
      'category': 'EXPORT FULL',
      'freightKind': 'EMPTY',
      'size': '40',
      'status': 'Inbound',
    },
    {
      'terminal': 'AGCT',
      'containerNumber': 'ABBU7507940',
      'blBooking': '207444470',
      'category': 'IMPORT FULL',
      'freightKind': 'FULL',
      'size': '40',
      'status': 'For Billing Payment',
    },
    {
      'terminal': 'MICT',
      'containerNumber': 'MOAU6743439',
      'blBooking': '1234567890',
      'category': 'EXPORT FULL',
      'freightKind': 'EMPTY',
      'size': '40',
      'status': 'Inbound',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildNavigationBar(),
            _buildMyContainerSection(),
            _buildSearchForm(),
            _buildDataTable(),
            _buildExportSection(),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: 1440.w,
      height: 129.h,
      padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 40.h),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Container(
            width: 231.w,
            height: 55.h,
            decoration: const BoxDecoration(
              color: Color(0xFFFF6319),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
              child: Row(
                children: [
                  Container(
                    width: 24.w,
                    height: 24.h,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        'I',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFFF6319),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'International',
                          style: TextStyle(
                            fontSize: 9.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            height: 1.1,
                          ),
                        ),
                        Text(
                          'Container Terminal',
                          style: TextStyle(
                            fontSize: 9.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            height: 1.1,
                          ),
                        ),
                        Text(
                          'Services, Inc.',
                          style: TextStyle(
                            fontSize: 9.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Navigation items
          Row(
            children: [
              _buildNavItem('Track & Trace', true),
              SizedBox(width: 40.w),
              _buildNavItem('My Subscriptions', true),
              SizedBox(width: 40.w),
              Icon(Icons.search, size: 32.sp, color: Colors.black),
              SizedBox(width: 40.w),
              Stack(
                children: [
                  Icon(Icons.notifications_outlined, size: 24.sp, color: Colors.black),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8.w,
                      height: 8.h,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF6319),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 40.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFFF6319)),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 20.w,
                      height: 10.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage('https://flagcdn.com/w20/ph.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Icon(Icons.keyboard_arrow_down, size: 14.sp, color: Colors.black),
                  ],
                ),
              ),
              SizedBox(width: 45.w),
              CircleAvatar(
                radius: 16.r,
                backgroundColor: Colors.grey[300],
                child: Text(
                  'JD',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFFFF6319),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(String title, bool hasDropdown) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        if (hasDropdown) ...[
          SizedBox(width: 10.w),
          Icon(Icons.keyboard_arrow_down, size: 21.sp, color: Colors.black),
        ],
      ],
    );
  }

  Widget _buildNavigationBar() {
    return Container(
      width: 1440.w,
      height: 80.h,
      color: Colors.black,
      padding: EdgeInsets.symmetric(horizontal: 100.w, vertical: 20.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Color(0xFFFF6319), width: 4),
              ),
            ),
            child: Text(
              'Container',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMyContainerSection() {
    return Container(
      width: 1440.w,
      padding: EdgeInsets.only(left: 100.w, top: 32.h, bottom: 20.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFFF6319)),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 24.w,
                  height: 24.h,
                  child: Checkbox(
                    value: _myContainerChecked,
                    onChanged: (value) {
                      setState(() {
                        _myContainerChecked = value ?? false;
                      });
                    },
                    activeColor: const Color(0xFFFF6319),
                    checkColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Text(
                  'My Container',
                  style: TextStyle(
                    fontSize: 20.sp,
                    color: const Color(0xFFFF6319),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchForm() {
    return Container(
      width: 1440.w,
      padding: EdgeInsets.symmetric(horizontal: 98.w),
      child: Container(
        padding: EdgeInsets.all(20.w),
        color: const Color(0xFFF4F4F4),
        child: Column(
          children: [
            // First row of form fields
            Row(
              children: [
                Expanded(
                  child: _buildFormField('Search', 'Search Container / Bil…'),
                ),
                SizedBox(width: 40.w),
                Expanded(
                  child: _buildDropdownField(
                    'Terminal',
                    _selectedTerminal,
                    _terminalOptions,
                    (value) => setState(() => _selectedTerminal = value!)
                  ),
                ),
                SizedBox(width: 40.w),
                Expanded(
                  child: _buildDropdownField(
                    'Category',
                    _selectedCategory,
                    _categoryOptions,
                    (value) => setState(() => _selectedCategory = value!)
                  ),
                ),
                SizedBox(width: 40.w),
                Expanded(
                  child: _buildDropdownField(
                    'Freight Kind*',
                    _selectedFreightKind,
                    _freightKindOptions,
                    (value) => setState(() => _selectedFreightKind = value!),
                    isRequired: true
                  ),
                ),
                SizedBox(width: 40.w),
                Expanded(
                  child: _buildDropdownField(
                    'Transit Status',
                    _selectedTransitStatus,
                    _transitStatusOptions,
                    (value) => setState(() => _selectedTransitStatus = value!)
                  ),
                ),
              ],
            ),
            SizedBox(height: 26.h),
            // Buttons row
            Row(
              children: [
                Container(
                  height: 32.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF6319),
                  ),
                  child: Center(
                    child: Text(
                      'Track Container',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 37.w),
                Container(
                  height: 32.h,
                  width: 150.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFFF6319)),
                  ),
                  child: Center(
                    child: Text(
                      'Reset',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFFFF6319),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField(String label, String placeholder) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16.sp,
            color: const Color(0xFF1A1919),
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          height: 32.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFCCCCCC)),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF1A1919),
                  ),
                  decoration: InputDecoration(
                    hintText: placeholder,
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF1A1919),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              Icon(Icons.keyboard_arrow_down, size: 24.sp, color: Colors.black),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(
    String label,
    String value,
    List<String> options,
    ValueChanged<String?> onChanged,
    {bool isRequired = false}
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label,
            style: TextStyle(
              fontSize: 16.sp,
              color: const Color(0xFF1A1919),
              fontWeight: FontWeight.w400,
            ),
            children: isRequired
                ? [
                    TextSpan(
                      text: '*',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.red,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ]
                : [],
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          height: 32.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFCCCCCC)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: Icon(Icons.keyboard_arrow_down, size: 24.sp, color: Colors.black),
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.black,
              ),
              items: options.map<DropdownMenuItem<String>>((String option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(
                    option,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: option.contains('Select') ? Colors.grey[600] : Colors.black,
                    ),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDataTable() {
    return Container(
      width: 1440.w,
      padding: EdgeInsets.symmetric(horizontal: 98.w),
      child: Column(
        children: [
          // Table header
          Container(
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Color(0xFFFF6319), width: 1),
              ),
            ),
            child: Row(
              children: [
                _buildTableHeaderCell('Terminal', 176.w),
                _buildTableHeaderCell('Container Number', 176.w),
                _buildTableHeaderCell('Bl/Booking', 176.w),
                _buildTableHeaderCell('Category', 176.w),
                _buildTableHeaderCell('Freight Kind', 176.w),
                _buildTableHeaderCell('Size', 176.w),
                _buildTableHeaderCell('Status', 176.w),
              ],
            ),
          ),
          // Table data
          for (int i = 0; i < _containerData.length; i++) _buildTableRow(_containerData[i], i),
        ],
      ),
    );
  }

  Widget _buildTableHeaderCell(String text, double width) {
    return Container(
      width: width,
      padding: EdgeInsets.all(20.w),
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: Color(0xFFE0E0E0), width: 1),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16.sp,
          color: const Color(0xFFFF6319),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTableRow(Map<String, String> data, int index) {
    bool isEvenRow = index % 2 == 1;
    return Container(
      color: isEvenRow ? const Color(0xFFF4F4F4) : Colors.white,
      child: Row(
        children: [
          _buildTableDataCell(data['terminal']!, 176.w),
          _buildTableDataCell(data['containerNumber']!, 176.w, isLink: true),
          _buildTableDataCell(data['blBooking']!, 176.w),
          _buildTableDataCell(data['category']!, 176.w),
          _buildTableDataCell(data['freightKind']!, 176.w),
          _buildTableDataCell(data['size']!, 176.w),
          _buildTableDataCell(data['status']!, 176.w),
        ],
      ),
    );
  }

  Widget _buildTableDataCell(String text, double width, {bool isLink = false}) {
    return Container(
      width: width,
      padding: EdgeInsets.all(20.w),
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: Color(0xFFE0E0E0), width: 1),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14.sp,
          color: isLink ? const Color(0xFFFF6319) : const Color(0xFF878888),
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildExportSection() {
    return Container(
      width: 1440.w,
      padding: EdgeInsets.symmetric(horizontal: 98.w, vertical: 20.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                'Export :',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(width: 16.w),
              Icon(Icons.download, size: 24.sp, color: Colors.black),
              SizedBox(width: 16.w),
              Icon(Icons.table_chart, size: 30.sp, color: const Color(0xFF00A651)),
            ],
          ),
          Row(
            children: [
              Text(
                'No. of Records',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: const Color(0xFFFF6319),
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(width: 12.w),
              Container(
                width: 60.w,
                height: 28.h,
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFCCCCCC)),
                  color: Colors.white,
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<int>(
                    value: _numberOfRecords,
                    isExpanded: true,
                    icon: Icon(Icons.keyboard_arrow_down, size: 10.sp, color: Colors.black),
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.black,
                    ),
                    items: _recordsOptions.map<DropdownMenuItem<int>>((int records) {
                      return DropdownMenuItem<int>(
                        value: records,
                        child: Text(
                          records.toString(),
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (int? newValue) {
                      setState(() {
                        _numberOfRecords = newValue!;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: 1440.w,
      height: 43.h,
      color: Colors.black,
      child: Center(
        child: Text(
          '© 2021 ICTSI | Last Update Sep, 2021| All rights reserved',
          style: TextStyle(
            fontSize: 12.sp,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}