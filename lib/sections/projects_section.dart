import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../utils/responsive.dart';
import '../widgets/content_container.dart';
import '../widgets/project_card.dart';
import '../widgets/section_title.dart';
import '../i18n/i18n.dart';

/// The first project is featured full width; the rest sit in pairs whose
/// widths alternate (wide/narrow, then narrow/wide) like a bento grid.
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = I18n.projects;

    return SizedBox(
      width: double.infinity,
      child: ContentContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(
              eyebrow: I18n.projectsEyebrow,
              prefix: I18n.projectsPrefix,
              highlight: I18n.projectsHighlight,
              subtitle: I18n.projectsSubtitle,
            ),
            if (projects.isNotEmpty)
              FeaturedProject(
                project: projects.first,
                index: 0,
                total: projects.length,
              ),
            const SizedBox(height: 56),
            _Grid(projects: projects.skip(1).toList()),
          ],
        ),
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  final List<Project> projects;
  const _Grid({required this.projects});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    // Grid indices continue after the featured project.
    int indexOf(int i) => i + 1;

    if (!Responsive.isDesktop(context)) {
      return Column(
        children: [
          for (var i = 0; i < projects.length; i++) ...[
            if (i > 0) SizedBox(height: isMobile ? 48 : 56),
            ProjectTile(
              project: projects[i],
              index: indexOf(i),
              stageHeight: isMobile ? 300 : 380,
            ),
          ],
        ],
      );
    }

    final rows = <Widget>[];
    for (var i = 0, row = 0; i < projects.length; i += 2, row++) {
      if (rows.isNotEmpty) rows.add(const SizedBox(height: 64));
      final a = ProjectTile(project: projects[i], index: indexOf(i));
      if (i + 1 >= projects.length) {
        rows.add(a);
        continue;
      }
      final b = ProjectTile(project: projects[i + 1], index: indexOf(i + 1));
      final wideFirst = row.isEven;
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: wideFirst ? 3 : 2, child: a),
            const SizedBox(width: 24),
            Expanded(flex: wideFirst ? 2 : 3, child: b),
          ],
        ),
      );
    }
    return Column(children: rows);
  }
}
