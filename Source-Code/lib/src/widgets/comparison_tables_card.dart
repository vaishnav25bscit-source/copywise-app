import 'package:material_ui/material_ui.dart';

class ComparisonTablesCard extends StatelessWidget {
  const ComparisonTablesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final headerStyle = Theme.of(context).textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w800,
          color: colors.primary,
        );
    final cellStyle = Theme.of(context).textTheme.bodySmall;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'All Rights Reserved vs CC BY vs Public Domain',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowHeight: 34,
                      dataRowMinHeight: 32,
                      dataRowMaxHeight: 44,
                      horizontalMargin: 8,
                      columnSpacing: 16,
                      columns: [
                        DataColumn(label: Text('Right', style: headerStyle)),
                        DataColumn(label: Text('All Rights', style: headerStyle)),
                        DataColumn(label: Text('CC BY', style: headerStyle)),
                        DataColumn(label: Text('Public Domain', style: headerStyle)),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text('Copy / Share', style: cellStyle)),
                          DataCell(Text('Ask first', style: cellStyle)),
                          DataCell(Text('Yes', style: cellStyle)),
                          DataCell(Text('Yes', style: cellStyle)),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('Edit / Remix', style: cellStyle)),
                          DataCell(Text('Ask first', style: cellStyle)),
                          DataCell(Text('Yes', style: cellStyle)),
                          DataCell(Text('Yes', style: cellStyle)),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('Credit Author', style: cellStyle)),
                          DataCell(Text('Yes', style: cellStyle)),
                          DataCell(Text('Required', style: cellStyle)),
                          DataCell(Text('Good habit', style: cellStyle)),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('Commercial', style: cellStyle)),
                          DataCell(Text('Ask first', style: cellStyle)),
                          DataCell(Text('Yes (credit)', style: cellStyle)),
                          DataCell(Text('Yes', style: cellStyle)),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Citation vs Permission',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowHeight: 34,
                      dataRowMinHeight: 32,
                      dataRowMaxHeight: 48,
                      horizontalMargin: 8,
                      columnSpacing: 16,
                      columns: [
                        DataColumn(label: Text('Aspect', style: headerStyle)),
                        DataColumn(label: Text('Citation', style: headerStyle)),
                        DataColumn(label: Text('Permission', style: headerStyle)),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text('Purpose', style: cellStyle)),
                          DataCell(Text('Credits the source', style: cellStyle)),
                          DataCell(Text('Grants legal right to use', style: cellStyle)),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('Prevents', style: cellStyle)),
                          DataCell(Text('Plagiarism', style: cellStyle)),
                          DataCell(Text('Copyright infringement', style: cellStyle)),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('When needed', style: cellStyle)),
                          DataCell(Text('Every borrowed idea/quote', style: cellStyle)),
                          DataCell(Text('Beyond license / fair use', style: cellStyle)),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
