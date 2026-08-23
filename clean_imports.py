import re

app_routes = 'lib/routes/app_routes.dart'
with open(app_routes, 'r', encoding='utf-8') as f:
    content = f.read()
    
content = re.sub(r\"import 'package:requra/widgets/userstories_tabView\.dart';\n\", \"\", content)
content = re.sub(r\"static const String users = '/users';\n\s*\", \"\", content)
content = re.sub(r\"users: \(\_\) => const UserstoriesTabview\(\),\n\s*\", \"\", content)

with open(app_routes, 'w', encoding='utf-8') as f:
    f.write(content)

plv = 'lib/features/project_view/presentation/widgets/project_view_widgets/project_list_view.dart'
with open(plv, 'r', encoding='utf-8') as f:
    content = f.read()
content = re.sub(r\"import 'package:requra/features/project_view/presentation/cubit/project_state\.dart';\n\", \"\", content)
with open(plv, 'w', encoding='utf-8') as f:
    f.write(content)

usd = 'lib/features/result_view/presentation/pages/user_story_detail_screen.dart'
with open(usd, 'r', encoding='utf-8') as f:
    content = f.read()
content = re.sub(r\"import 'package:requra/features/result_view/presentation/widgets/ai_results/shared/approve_circle_button\.dart';\n\", \"\", content)
with open(usd, 'w', encoding='utf-8') as f:
    f.write(content)

rst = 'lib/features/result_view/presentation/widgets/ai_results/tabs/requirements_sub_tab.dart'
with open(rst, 'r', encoding='utf-8') as f:
    content = f.read()
content = re.sub(r\"import 'package:requra/core/global_widgets/custom_button\.dart';\n\", \"\", content)
with open(rst, 'w', encoding='utf-8') as f:
    f.write(content)

