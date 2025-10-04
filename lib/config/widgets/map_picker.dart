import 'dart:developer';

import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/core/utils/location_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';

class MapLocationPicker extends StatefulWidget {
  final Function(String address, double lat, double lng) onLocationSelected;

  const MapLocationPicker({super.key, required this.onLocationSelected});

  @override
  State<MapLocationPicker> createState() => _MapLocationPickerState();
}

class _MapLocationPickerState extends State<MapLocationPicker> {
  late MapController mapController; // No longer nullable, initialized in initState
  GeoPoint? selectedLocation;
  String selectedAddress = "";
  bool isLoading = true;
  bool isMapReady = false;

  @override
  void initState() {
    super.initState();
    mapController = MapController(
      initMapWithUserPosition: const UserTrackingOption(
        enableTracking: false,
        unFollowUser: true,
      ),
    );
    _initializeMap();
  }

  Future<void> _initializeMap() async {
    try {
      Position? position = await LocationService.getCurrentLocation();
      if (position != null) {
        selectedLocation = GeoPoint(
          latitude: position.latitude,
          longitude: position.longitude,
        );
        selectedAddress = await LocationService.getAddressFromCoordinates(
          position.latitude,
          position.longitude,
        );
      }
    } catch (e) {
      log("Error initializing map: $e");
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> _addMarker(GeoPoint location) async {
    await mapController.addMarker(
      location,
      markerIcon: MarkerIcon(
        icon: Icon(
          Icons.location_on,
          color: AppColors.accentBlue,
          size: 100.sp,
        ),
      ),
    );
    await mapController.goToLocation(location);
  }

  Future<void> _onMapTap(GeoPoint location) async {
    try {
      if (selectedLocation != null) {
        await mapController.removeMarker(selectedLocation!);
      }

      selectedLocation = location;
      await _addMarker(location);

      final address = await LocationService.getAddressFromCoordinates(
        location.latitude,
        location.longitude,
      );

      if (mounted) {
        setState(() {
          selectedAddress = address;
        });
      }
    } catch (e) {
      log("Error on map tap: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        height: MediaQuery.of(context).size.height * 0.8,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "اختر موقع المتجر",
                  style: AppStyle.styleRegular18(
                    context,
                  ).copyWith(color: AppColors.black),
                ),
                IconButton(
                  onPressed: () => GoRouter.of(context).pop(),
                  icon: Icon(Icons.close, size: 24.sp),
                ),
              ],
            ),
            if (selectedAddress.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  selectedAddress,
                  style: AppStyle.styleRegular14(context).copyWith(
                    color: AppColors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            Expanded(
              child: isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                      color: AppColors.accentBlue,
                    ))
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: OSMFlutter(
                        controller: mapController,
                        onMapIsReady: (isReady) async {
                          if (isReady) {
                            setState(() {
                               isMapReady = true;
                            });
                            if (selectedLocation != null) {
                              await _addMarker(selectedLocation!);
                            }
                          }
                        },
                        osmOption: OSMOption(
                          userTrackingOption: const UserTrackingOption(
                            enableTracking: false,
                            unFollowUser: true,
                          ),
                          zoomOption: const ZoomOption(
                            initZoom: 16,
                            minZoomLevel: 3,
                            maxZoomLevel: 19,
                            stepZoom: 1.0,
                          ),
                          userLocationMarker: UserLocationMaker(
                            personMarker: const MarkerIcon(
                              icon: Icon(
                                Icons.person_pin_circle,
                                color: Colors.blue,
                                size: 48,
                              ),
                            ),
                            directionArrowMarker: const MarkerIcon(
                              icon: Icon(
                                Icons.navigation,
                                color: Colors.blue,
                                size: 48,
                              ),
                            ),
                          ),
                          showDefaultInfoWindow: false,
                        ),
                        onGeoPointClicked: _onMapTap,
                        onLocationChanged: (myLocation) {
                          log("Location changed: $myLocation");
                        },
                      ),
                    ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: selectedLocation != null
                        ? () {
                            widget.onLocationSelected(
                              selectedAddress,
                              selectedLocation!.latitude,
                              selectedLocation!.longitude,
                            );
                            GoRouter.of(context).pop();
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      "تأكيد العنوان",
                      style: AppStyle.styleRegular16(context)
                          .copyWith(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    if (selectedLocation != null) {
                      mapController.goToLocation(selectedLocation!);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.black87,
                    padding: const EdgeInsets.all(12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Icon(Icons.my_location),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // The key fix: Only dispose if the map was fully initialized.
    if (isMapReady) {
      mapController.dispose();
    }
    super.dispose();
  }
}