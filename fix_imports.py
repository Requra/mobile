import os

replacements = {
    'package:requra/screens/auth/': 'package:requra/features/auth/presentation/screens/',
    'package:requra/screens/Home/profile/': 'package:requra/features/profile/presentation/screens/',
    'package:requra/screens/Home/profile_screen.dart': 'package:requra/features/profile/presentation/screens/profile_screen.dart',
    'package:requra/screens/Home/add_project/widgets/': 'package:requra/features/add_project/presentation/widgets/',
    'package:requra/screens/Home/add_project/': 'package:requra/features/add_project/presentation/screens/',
    'package:requra/screens/Home/add_project_screen.dart': 'package:requra/features/add_project/presentation/screens/add_project_screen.dart',
    'package:requra/screens/onboarding/': 'package:requra/features/onboarding/presentation/screens/',
    'package:requra/screens/splash_screen.dart': 'package:requra/features/auth/presentation/screens/splash_screen.dart',
    'package:requra/screens/Home/home_screen.dart': 'package:requra/features/Dashboard/presentation/screens/home_screen.dart',
    'package:requra/widgets/auth_header.dart': 'package:requra/features/auth/presentation/widgets/auth_header.dart',
    'package:requra/widgets/social_auth_buttons_row.dart': 'package:requra/features/auth/presentation/widgets/social_auth_buttons_row.dart',
    'package:requra/widgets/settings_tile.dart': 'package:requra/features/profile/presentation/widgets/settings_tile.dart',
    'package:requra/widgets/circular_icon.dart': 'package:requra/features/profile/presentation/widgets/circular_icon.dart',
    'package:requra/widgets/section_label.dart': 'package:requra/core/global_widgets/section_label.dart',
    'package:requra/widgets/password_rules_checklist.dart': 'package:requra/core/global_widgets/password_rules_checklist.dart',
    'package:requra/widgets/action_button.dart': 'package:requra/core/global_widgets/action_button.dart',
}

for root, dirs, files in os.walk('lib'):
    for file in files:
        if file.endswith('.dart'):
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()
                
            orig_content = content
            for k, v in replacements.items():
                content = content.replace(k, v)
                
            # Replace relative imports that are broken now in auth screens
            if 'features' in filepath and 'auth' in filepath and 'presentation' in filepath and 'screens' in filepath:
                content = content.replace("import '../../widgets/auth_header.dart';", "import '../widgets/auth_header.dart';")
                content = content.replace("import '../../widgets/social_auth_buttons_row.dart';", "import '../widgets/social_auth_buttons_row.dart';")
                content = content.replace("import '../../widgets/password_rules_checklist.dart';", "import 'package:requra/core/global_widgets/password_rules_checklist.dart';")
                content = content.replace("import '../../core/", "import 'package:requra/core/")
                content = content.replace("import '../../features/", "import 'package:requra/features/")
                content = content.replace("import '../../widgets/", "import 'package:requra/core/global_widgets/")
                
            if 'features' in filepath and 'profile' in filepath and 'presentation' in filepath and 'screens' in filepath:
                content = content.replace("import 'package:requra/widgets/circular_icon.dart';", "import '../widgets/circular_icon.dart';")
                content = content.replace("import 'package:requra/widgets/password_rules_checklist.dart';", "import 'package:requra/core/global_widgets/password_rules_checklist.dart';")
                content = content.replace("import 'package:requra/widgets/settings_tile.dart';", "import '../widgets/settings_tile.dart';")
                content = content.replace("import 'package:requra/widgets/section_label.dart';", "import 'package:requra/core/global_widgets/section_label.dart';")
            
            if 'features' in filepath and 'add_project' in filepath and 'presentation' in filepath and 'screens' in filepath:
                content = content.replace("import 'widgets/", "import '../widgets/")
            
            if content != orig_content:
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(content)
