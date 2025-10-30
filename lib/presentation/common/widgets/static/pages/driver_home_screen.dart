import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:sotulub_app/presentation/common/constants/assets_constants.dart';
import 'package:sotulub_app/presentation/common/theme/app_colors.dart';
import 'package:sotulub_app/presentation/common/theme/app_text_styles.dart';
import 'package:sotulub_app/presentation/common/widgets/buttons/sb_main_button.dart';
import 'package:sotulub_app/presentation/common/widgets/images/app_svg_image.dart';

@RoutePage()
class DriverHomePage extends StatefulWidget {
  const DriverHomePage({super.key});

  @override
  State<DriverHomePage> createState() => _DriverHomePageState();
}

class _DriverHomePageState extends State<DriverHomePage> {
  final DraggableScrollableController _sheetController = DraggableScrollableController();

  @override
  void initState() {
    super.initState();
    MapboxOptions.setAccessToken(dotenv.env['MAPBOX_ACCESS_TOKEN']!);
  }

  @override
  void dispose() {
    _sheetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Map background - full screen
          Positioned.fill(
            child: MapWidget(
              key: const ValueKey('driver_home_map'),
              cameraOptions: CameraOptions(center: Point(coordinates: Position(10.7600, 34.7400)), zoom: 13.0),
              onMapCreated: (mapboxMap) async {
                // Map is ready - can add annotations or style customization here
              },
            ),
          ),

          // Faded AppBar overlay on top of map
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: SafeArea(
              top: false,
              bottom: false,
              child: Container(
                height: 230.h,
                padding: EdgeInsets.symmetric(horizontal: 16.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFFF6F9F8).withValues(alpha: 0.999),
                      const Color(0xFFF6F9F8).withValues(alpha: 0.999),
                      const Color(0xFFF6F9F8).withValues(alpha: 0.0),
                    ],
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(bottom: 60.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MainSvgImage(width: 146.w, height: 40.h, path: MainSvgImageConstants.sotulubHorizontalLogo),
                      Row(
                        children: [
                          MainSvgImage(path: MainSvgImageConstants.notificationIcon),
                          SizedBox(width: 36.w),
                          MainSvgImage(path: MainSvgImageConstants.profilePlaceholderIcon),
                          SizedBox(width: 6.w),
                          MainSvgImage(path: MainSvgImageConstants.arrowIcon),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Draggable bottom sheet with delivery list
          DraggableScrollableSheet(
            controller: _sheetController,
            initialChildSize: 0.45,
            //minChildSize: 0.2,
            maxChildSize: 0.60,
            snap: false,
            //snapSizes: const [0.4, 0.85],
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(30.r), topRight: Radius.circular(30.r)),
                  boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 20, offset: Offset(0, -4))],
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 40.h, top: 24.h),
                    child: Column(
                      children: [
                        // Header
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Ma Tournée',
                                style: AppTextStyles(context).px24wMedium().copyWith(letterSpacing: 0),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 16.h),

                        // Delivery items list
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.h),
                          child: Column(
                            children: [
                              _DeliveryItem(
                                number: 1,
                                distance: '34 KM',
                                address: 'Avenue Habib Bourguiba, Sfax 3000, Tunisie',
                                onTap: () => _navigateToDeliveryDetails(1),
                              ),
                              SizedBox(height: 12.h),
                              _DeliveryItem(
                                number: 2,
                                distance: '38 KM',
                                address: 'Rue de la République, Sfax 3000, Tunisie',
                                onTap: () => _navigateToDeliveryDetails(2),
                              ),
                              SizedBox(height: 12.h),
                              _DeliveryItem(
                                number: 3,
                                distance: '36 KM',
                                address: 'Route de Gabès Km 3,5, Sfax 3072, Tunisie',
                                onTap: () => _navigateToDeliveryDetails(3),
                              ),
                              SizedBox(height: 12.h),
                              _DeliveryItem(
                                number: 4,
                                distance: '88 KM',
                                address: 'Avenue Majida Boulila, Sfax 3027, Tunisie',
                                onTap: () => _navigateToDeliveryDetails(4),
                              ),
                              SizedBox(height: 20.h),
                              MainButton(text: 'Démarrer', onPressed: () => _onStartRoute()),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _navigateToDeliveryDetails(int number) {
    // TODO: Navigate to delivery details screen
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Détenteur N°$number selected')));
  }

  void _onStartRoute() {
    // TODO: Start route navigation
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Démarrage de la tournée...')));
  }
}

class _DeliveryItem extends StatelessWidget {
  final int number;
  final String distance;
  final String address;
  final VoidCallback onTap;

  const _DeliveryItem({required this.number, required this.distance, required this.address, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(16.h),
        decoration: BoxDecoration(color: const Color(0xFFFAFAFA), borderRadius: BorderRadius.circular(12.r)),
        child: Row(
          children: [
            // Icon
            Container(
              padding: EdgeInsets.all(10.h),
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(color: Color(0xFFF2F2F2), borderRadius: BorderRadius.circular(8.r)),
              child: MainSvgImage(path: MainSvgImageConstants.mapsLocationIcon),
            ),
            SizedBox(width: 12.w),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Détenteurs N°$number',
                        style: AppTextStyles(context).px14wMedium().copyWith(color: Color(0xFF0E121B)),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: AppColors.mainGreenColor,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          distance,
                          style: AppTextStyles(context).px11wSemiBold().copyWith(color: AppColors.whiteColor),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      MainSvgImage(path: MainSvgImageConstants.locationIcon),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          address,
                          style: AppTextStyles(
                            context,
                          ).px12wRegular().copyWith(color: Color(0xFF525866), fontWeight: FontWeight.w300),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
