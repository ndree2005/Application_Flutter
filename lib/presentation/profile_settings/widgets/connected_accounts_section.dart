import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_widget.dart';

class ConnectedAccountsSection extends StatelessWidget {
  const ConnectedAccountsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, dynamic>> connectedAccounts = [
      {
        "id": 1,
        "name": "Google",
        "email": "sarah.johnson@gmail.com",
        "icon":
            "https://img.rocket.new/generatedImages/rocket_gen_img_1bc57bf86-1767072446961.png",
        "semanticLabel": "Google logo with multicolored G letter",
        "connected": true,
      },
      {
        "id": 2,
        "name": "Microsoft",
        "email": "Not connected",
        "icon":
            "https://img.rocket.new/generatedImages/rocket_gen_img_126b4a65e-1765267890589.png",
        "semanticLabel": "Microsoft logo with four colored squares",
        "connected": false,
      },
      {
        "id": 3,
        "name": "Campus Portal",
        "email": "sarah.j@university.edu",
        "icon":
            "https://img.rocket.new/generatedImages/rocket_gen_img_101ec71f4-1767163877924.png",
        "semanticLabel": "University building icon in blue",
        "connected": true,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Connected Accounts', style: theme.textTheme.titleLarge),
        SizedBox(height: 2.h),

        ...connectedAccounts.map(
          (account) => Container(
            margin: EdgeInsets.only(bottom: 1.h),
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.colorScheme.outline.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 12.w,
                  height: 12.w,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.2),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CustomImageWidget(
                      imageUrl: account["icon"] as String,
                      width: 12.w,
                      height: 12.w,
                      fit: BoxFit.contain,
                      semanticLabel: account["semanticLabel"] as String,
                    ),
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account["name"] as String,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        account["email"] as String,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: account["connected"] == true
                              ? theme.colorScheme.onSurfaceVariant
                              : theme.colorScheme.onSurfaceVariant.withValues(
                                  alpha: 0.5,
                                ),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                account["connected"] == true
                    ? TextButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Disconnect Account'),
                              content: Text(
                                'Are you sure you want to disconnect ${account["name"]}?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '${account["name"]} disconnected',
                                        ),
                                        duration: const Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                  child: const Text('Disconnect'),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text('Disconnect'),
                      )
                    : TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${account["name"]} connected'),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                        child: const Text('Connect'),
                      ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
