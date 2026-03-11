import 'package:flutter/material.dart';
import 'package:flutter_extension/controller/auth_controller.dart';
import 'package:flutter_extension/controller/theme_controller.dart';
import 'package:flutter_extension/views/base/custom_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: GetBuilder<AuthController>(
        builder: (authController) {
          final user = authController.user;
          return ListView(
            padding: EdgeInsets.all(16.w),
            children: [
          
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      ClipOval(
                        child: CustomImage(
                          image: user?.image ?? '',
                          height: 80.h,
                          width: 80.w,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        user?.fullName ?? 'User',
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '@${user?.username ?? ''}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        user?.email ?? '',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),

              // Theme Switching
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: GetBuilder<ThemeController>(
                  builder: (themeController) {
                    return ListTile(
                      leading: Icon(
                        themeController.darkTheme
                            ? Icons.dark_mode
                            : Icons.light_mode,
                        color: Theme.of(context).primaryColor,
                      ),
                      title: const Text('Dark Mode'),
                      subtitle: Text(
                        themeController.darkTheme ? 'On' : 'Off',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                      trailing: Switch(
                        value: themeController.darkTheme,
                        activeColor: Theme.of(context).primaryColor,
                        onChanged: (_) => themeController.toggleTheme(),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 12.h),

              // Logout
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text(
                    'Logout',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Get.dialog(
                      AlertDialog(
                        title: const Text('Logout'),
                        content: const Text('Are you sure you want to logout?'),
                        actions: [
                          TextButton(
                            onPressed: () => Get.back(),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              Get.back();
                              authController.logout();
                            },
                            child: const Text(
                              'Logout',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
