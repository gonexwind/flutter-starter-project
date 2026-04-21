import 'package:flutter_starter/src/imports/core_imports.dart';
import 'package:flutter_starter/src/imports/packages_imports.dart';

import 'package:flutter_starter/src/features/auth/presentation/providers/session_provider.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final session = ref.watch(sessionProvider);
    final user = session.user;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppTopBar(
        title: 'Home',
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xl.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.home_rounded,
                size: 60.sp,
                color: colorScheme.primary,
              ),
              SizedBox(height: AppSpacing.lg.h),
              Text(
                user?.name ?? user?.email ?? ('Welcome Home!'),
                textAlign: TextAlign.center,
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: colorScheme.onSurface,
                  fontSize: 28.sp,
                ),
              ),
              SizedBox(height: AppSpacing.md.h),
              Text(
                user?.email != null && user?.name != null
                    ? user!.email
                    : ('You have successfully completed the onboarding process.'),
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 14.sp,
                ),
              ),
              14.kH,
              //
              // AppCard(child: Text('data')),
              // AppDivider(),
              // AppLoading(),
              // AppCachedImage(
              //     imageUrl:
              //         'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTD1CbT9EieeVmB0Btc4P7AY34UwF-YG2JiKQ&s'),
              AppButton(
                label: "Test",
                variant: ButtonVariant.outline,
                onPressed: () {
                  // AppTopBar
                  // showGlobalToast(message: 'message');
                  // showLicensePage(context: context);
                  // showAdaptiveDialog(
                  //     context: context,
                  //     builder: (context) {
                  //       return Text("data").material;
                  //     });

                  // showAppSheet(child: Text('data'));
                  // showDatePicker(context: context, firstDate: firstDate, lastDate: lastDate)
                },
              )
            ],
          ).scroll,
        ),
      ),
    );
  }
}
