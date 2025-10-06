import 'package:flutter/material.dart';
import '../../../services/api_service.dart';
import '../../../models/location_models.dart';
import 'package:engineerswant/core/widgets/animated_progress_header.dart';

class PreferenceScreen extends StatefulWidget {
  const PreferenceScreen({super.key});

  @override
  State<PreferenceScreen> createState() => _PreferenceScreenState();
}

class _PreferenceScreenState extends State<PreferenceScreen> {
  String? _selectedJobType;
  String? _expectedSalary;
  String? _selectedDepartment;
  String? _selectedJobRole;
  String? _selectedSkills;
  String? _selectedIndustry;
  String? _selectedState;
  String? _selectedDistrict;
  String? _selectedCity;
  bool _isLocationOnSiteSelected = false;
  bool _isLocationRemoteSelected = false;
  bool _isLocationHybridSelected = false;

  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _districtController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();

  final List<String> _jobTypes = [
    'Full-time',
    'Part-time',
    'Contract',
    'Internship'
  ];

  List<StateModel> states = [];
  List<DistrictModel> districts = [];
  List<CityModel> cities = [];

  bool isLoadingStates = false;
  bool isLoadingDistricts = false;
  bool isLoadingCities = false;

  int? selectedStateId;
  int? selectedDistrictId;

  @override
  void initState() {
    super.initState();
    _loadStates();
  }

  @override
  void dispose() {
    _stateController.dispose();
    _districtController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Future<void> _loadStates() async {
    setState(() {
      isLoadingStates = true;
    });

    try {
      final response = await ApiService.getStates();
      if (response['success'] == true && response['data'] != null) {
        setState(() {
          states = (response['data'] as List)
              .map((json) => StateModel.fromJson(json))
              .toList();
        });
      }
    } catch (e) {
      print('Error loading states: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load states: $e')),
      );
    } finally {
      setState(() {
        isLoadingStates = false;
      });
    }
  }

  Future<void> _loadDistricts(int stateId) async {
    setState(() {
      isLoadingDistricts = true;
      districts.clear();
      cities.clear();
      _selectedDistrict = null;
      _selectedCity = null;
      _districtController.clear();
      _cityController.clear();
    });

    try {
      final response = await ApiService.getDistricts(stateId);
      if (response['success'] == true && response['data'] != null) {
        setState(() {
          districts = (response['data'] as List)
              .map((json) => DistrictModel.fromJson(json))
              .toList();
        });
      }
    } catch (e) {
      print('Error loading districts: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load districts: $e')),
      );
    } finally {
      setState(() {
        isLoadingDistricts = false;
      });
    }
  }

  Future<void> _loadCities(int stateId, int districtId) async {
    setState(() {
      isLoadingCities = true;
      cities.clear();
      _selectedCity = null;
      _cityController.clear();
    });

    try {
      final response = await ApiService.getCities(stateId, districtId);
      if (response['success'] == true && response['data'] != null) {
        setState(() {
          cities = (response['data'] as List)
              .map((json) => CityModel.fromJson(json))
              .toList();
        });
      }
    } catch (e) {
      print('Error loading cities: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load cities: $e')),
      );
    } finally {
      setState(() {
        isLoadingCities = false;
      });
    }
  }

  // --- New Function to show State Selection Modal Sheet ---
  void _showStateSelectionSheet() {
    if (isLoadingStates) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('States are currently loading...')),
      );
      return;
    }
    if (states.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No states available to select.')),
      );
      return;
    }

    List<StateModel> filteredStates = List.from(states);
    TextEditingController searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, scrollController) {
            return StatefulBuilder(
              builder: (BuildContext context, StateSetter setModalState) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: searchController,
                              decoration: InputDecoration(
                                hintText: 'Search State',
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Colors.grey[200],
                              ),
                              onChanged: (query) {
                                setModalState(() {
                                  filteredStates = states
                                      .where((state) => state.name
                                      .toLowerCase()
                                      .contains(query.toLowerCase()))
                                      .toList();
                                });
                              },
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: filteredStates.length,
                        itemBuilder: (context, index) {
                          final state = filteredStates[index];
                          return ListTile(
                            title: Text(state.name),
                            onTap: () {
                              setState(() {
                                _selectedState = state.name;
                                _stateController.text = state.name;
                                selectedStateId = state.id;
                                _selectedDistrict = null;
                                _districtController.clear();
                                _selectedCity = null;
                                _cityController.clear();
                                districts.clear();
                                cities.clear();
                              });
                              _loadDistricts(state.id);
                              Navigator.pop(context);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  // --- New Function to show District Selection Modal Sheet ---
  void _showDistrictSelectionSheet() {
    if (selectedStateId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a state first.')),
      );
      return;
    }
    if (isLoadingDistricts) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Districts are currently loading...')),
      );
      return;
    }
    if (districts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No districts available for the selected state.')),
      );
      return;
    }

    List<DistrictModel> filteredDistricts = List.from(districts);
    TextEditingController searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, scrollController) {
            return StatefulBuilder(
              builder: (BuildContext context, StateSetter setModalState) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: searchController,
                              decoration: InputDecoration(
                                hintText: 'Search District',
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Colors.grey[200],
                              ),
                              onChanged: (query) {
                                setModalState(() {
                                  filteredDistricts = districts
                                      .where((district) => district.name
                                      .toLowerCase()
                                      .contains(query.toLowerCase()))
                                      .toList();
                                });
                              },
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: filteredDistricts.length,
                        itemBuilder: (context, index) {
                          final district = filteredDistricts[index];
                          return ListTile(
                            title: Text(district.name),
                            onTap: () {
                              setState(() {
                                _selectedDistrict = district.name;
                                _districtController.text = district.name;
                                selectedDistrictId = district.id;
                                _selectedCity = null;
                                _cityController.clear();
                                cities.clear();
                              });
                              if (selectedStateId != null) {
                                _loadCities(selectedStateId!, district.id);
                              }
                              Navigator.pop(context);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  // --- New Function to show City Selection Modal Sheet ---
  void _showCitySelectionSheet() {
    if (selectedDistrictId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a district first.')),
      );
      return;
    }
    if (isLoadingCities) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cities are currently loading...')),
      );
      return;
    }
    if (cities.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No cities available for the selected district.')),
      );
      return;
    }

    List<CityModel> filteredCities = List.from(cities);
    TextEditingController searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, scrollController) {
            return StatefulBuilder(
              builder: (BuildContext context, StateSetter setModalState) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: searchController,
                              decoration: InputDecoration(
                                hintText: 'Search City',
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Colors.grey[200],
                              ),
                              onChanged: (query) {
                                setModalState(() {
                                  filteredCities = cities
                                      .where((city) => city.name
                                      .toLowerCase()
                                      .contains(query.toLowerCase()))
                                      .toList();
                                });
                              },
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: filteredCities.length,
                        itemBuilder: (context, index) {
                          final city = filteredCities[index];
                          return ListTile(
                            title: Text(city.name),
                            onTap: () {
                              setState(() {
                                _selectedCity = city.name;
                                _cityController.text = city.name;
                              });
                              Navigator.pop(context);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    final horizontalPadding = isSmallScreen ? 20.0 : screenWidth * 0.1;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDFA),
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: _buildBottomButtons(isSmallScreen, horizontalPadding),
      body: SafeArea(
        child: Column(
          children: [
            _buildProgressHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  16,
                  horizontalPadding,
                  16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF9EF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Providing your preferences will help us show you the most relevant job opportunities',
                        style: TextStyle(
                          color: Color(0xFF5C5C5C),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 30),

                    const Text(
                      'Preferred Area to Serve',
                      style: TextStyle(
                        color: Color(0xFF404040),
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Replaced DropdownButtonFormField with TextFormField for State
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Choose State',
                          style: TextStyle(
                            color: Color(0xFF404040),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _stateController,
                          readOnly: true,
                          decoration: _buildInputDecoration(
                              hintText: isLoadingStates ? 'Loading...' : 'Select')
                              .copyWith(
                            suffixIcon: const Icon(Icons.arrow_drop_down),
                          ),
                          onTap: _showStateSelectionSheet,
                          validator: (value) => (states.isEmpty && !isLoadingStates)
                              ? 'No states available'
                              : (value == null || value.isEmpty)
                              ? 'Please select a state'
                              : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Replaced DropdownButtonFormField with TextFormField for District
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Choose District',
                          style: TextStyle(
                            color: Color(0xFF404040),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _districtController,
                          readOnly: true,
                          decoration: _buildInputDecoration(
                              hintText: isLoadingDistricts ? 'Loading...' : 'Select')
                              .copyWith(
                            suffixIcon: const Icon(Icons.arrow_drop_down),
                          ),
                          onTap: (selectedStateId == null || isLoadingDistricts)
                              ? null
                              : _showDistrictSelectionSheet,
                          validator: (value) =>
                          (districts.isEmpty && !isLoadingDistricts && selectedStateId != null)
                              ? 'No districts available'
                              : (value == null || value.isEmpty)
                              ? 'Please select a district'
                              : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Replaced DropdownButtonFormField with TextFormField for City
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Choose City',
                          style: TextStyle(
                            color: Color(0xFF404040),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _cityController,
                          readOnly: true,
                          decoration: _buildInputDecoration(
                              hintText: isLoadingCities ? 'Loading...' : 'Select')
                              .copyWith(
                            suffixIcon: const Icon(Icons.arrow_drop_down),
                          ),
                          onTap: (selectedDistrictId == null || isLoadingCities)
                              ? null
                              : _showCitySelectionSheet,
                          validator: (value) =>
                          (cities.isEmpty && !isLoadingCities && selectedDistrictId != null)
                              ? 'No cities available'
                              : (value == null || value.isEmpty)
                              ? 'Please select a city'
                              : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      'Preferred Job Type',
                      style: TextStyle(
                        color: Color(0xFF404040),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildChoiceChips(
                      _jobTypes,
                      _selectedJobType,
                          (value) => setState(() => _selectedJobType = value),
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      'Preferred Work Location',
                      style: TextStyle(
                        color: Color(0xFF404040),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildLocationCheckbox(
                          label: 'On-Site',
                          value: _isLocationOnSiteSelected,
                          onChanged: (value) =>
                              setState(() => _isLocationOnSiteSelected = value!),
                        ),
                        const SizedBox(width: 10),
                        _buildLocationCheckbox(
                          label: 'Remote',
                          value: _isLocationRemoteSelected,
                          onChanged: (value) =>
                              setState(() => _isLocationRemoteSelected = value!),
                        ),
                        const SizedBox(width: 10),
                        _buildLocationCheckbox(
                          label: 'Hybrid',
                          value: _isLocationHybridSelected,
                          onChanged: (value) =>
                              setState(() => _isLocationHybridSelected = value!),
                        ),
                      ],
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration({String? hintText}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(
        color: Color(0xFF5C5C5C),
        fontSize: 16,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
      filled: true,
      fillColor: const Color(0xFFFFFCF7),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFFC4C4C4), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFFC4C4C4), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFF0C7FF2), width: 2),
      ),
    );
  }

  Widget _buildBottomButtons(bool isSmallScreen, double horizontalPadding) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDFA),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        15,
        horizontalPadding,
        30,
      ),
      child: Row(
        children: [
          Expanded(
            flex: isSmallScreen ? 2 : 1,
            child: SizedBox(
              height: 50,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF0C7FF2), width: 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: const Text(
                  'Back',
                  style: TextStyle(
                    color: Color(0xFF0C7FF2),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            flex: isSmallScreen ? 3 : 2,
            child: SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (_stateController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Please select your preferred state')),
                    );
                  } else if (_districtController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Please select your preferred district')),
                    );
                  } else if (_cityController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Please select your preferred city')),
                    );
                  } else if (_selectedJobType == null ||
                      _selectedJobType!.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content:
                          Text('Please select your preferred job type')),
                    );
                  } else if (!_isLocationOnSiteSelected &&
                      !_isLocationRemoteSelected &&
                      !_isLocationHybridSelected) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text(
                              'Please select at least one preferred work location')),
                    );
                  } else {
                    Navigator.pushNamed(context, '/see_jobs');
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0C7FF2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChoiceChips(
      List<String> items,
      String? selectedItem,
      ValueChanged<String> onSelected,
      ) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items.map((item) {
        final bool isSelected = selectedItem == item;
        return ChoiceChip(
          label: Text(
            item,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF404040),
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
          selected: isSelected,
          selectedColor: const Color(0xFF0C7FF2),
          backgroundColor: const Color(0xFFFFFDFA),
          side: BorderSide(
            color: isSelected ? const Color(0xFF0C7FF2) : const Color(0xFF8C8C8C),
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          onSelected: (_) => onSelected(item),
        );
      }).toList(),
    );
  }

  Widget _buildLocationCheckbox({
    required String label,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF0C7FF2),
            checkColor: Colors.white,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF404040),
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressHeader() {
    return AnimatedProgressHeader(
      currentStep: 3,
      totalSteps: 4,
      stepLabels: const [
        'Education',
        'Experience',
        'Preference',
        'See Jobs',
      ],
    );
  }
}