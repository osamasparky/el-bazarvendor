import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartSampleData {
  ChartSampleData({
    required this.x,
    required this.y,
    required this.secondSeriesYValue,
  });
  final String x;
  final double y;
  final double secondSeriesYValue;
}

/// The server sends English month names.
String _monthName(String name) {
  final month = DateFormat.MMMM('en').tryParse(name);
  return month == null ? name : DateFormat.MMMM('ar_EG').format(month);
}

class LineChartDesign extends HookConsumerWidget {
  const LineChartDesign({
    super.key,
    required this.data,
  });

  final Map<String, YearlyData> data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<ChartSampleData> chartData = data.entries.map((entry) {
      return ChartSampleData(
        x: _monthName(entry.key),
        y: entry.value.total.toDouble(),
        secondSeriesYValue: entry.value.digital.toDouble(),
      );
    }).toList();

    return AspectRatio(
      aspectRatio: 16 / 10,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: SfCartesianChart(
              title: ChartTitle(text: TR.current.order_overview),
              legend: const Legend(isVisible: true),
              plotAreaBorderWidth: 0,
              primaryXAxis: const CategoryAxis(
                majorGridLines: MajorGridLines(width: 0),
                edgeLabelPlacement: EdgeLabelPlacement.shift,
              ),
              primaryYAxis: const NumericAxis(
                minimum: 0,
                majorGridLines: MajorGridLines(width: 0),
              ),
              series: <CartesianSeries>[
                LineSeries<ChartSampleData, String>(
                  dataSource: chartData,
                  xValueMapper: (ChartSampleData data, _) => data.x,
                  yValueMapper: (ChartSampleData data, _) => data.y,
                  name: TR.current.physical_label,
                  markerSettings: const MarkerSettings(isVisible: true),
                ),
                LineSeries<ChartSampleData, String>(
                  dataSource: chartData,
                  xValueMapper: (ChartSampleData data, _) => data.x,
                  yValueMapper: (ChartSampleData data, _) =>
                      data.secondSeriesYValue,
                  name: TR.current.digital_label,
                  markerSettings: const MarkerSettings(isVisible: true),
                ),
              ],
              tooltipBehavior: TooltipBehavior(
                enable: true,
                color: context.colors.onPrimaryContainer,
                textStyle: TextStyle(
                  color: context.colors.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
