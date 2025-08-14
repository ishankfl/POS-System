import 'package:client/utils/app_bar_cubit.dart';
import 'package:client/utils/pdf_generate.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart'; // For date formatting
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:client/constants/app_urls.dart';
import 'package:client/features/home/bloc/home_bloc.dart';
import 'package:client/features/home/bloc/home_event.dart';
import 'package:client/features/home/bloc/home_state.dart';
import 'package:client/features/home/data/home_model.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<HomeBloc>().add(HomePageOpened());
    return Scaffold(
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          context.read<AppBarTitleCubit>().addTItle(textTitle: "Hello");
          if (state is HomeFetchSuccess) {
            List<DailySales> dailySales = state.homes.dailySales ?? [];
            print("Daily sales: $dailySales");

            // Create a list of dates for the last 7 days
            List<DateTime> lastSevenDays = List.generate(7, (index) {
              return DateTime.now()
                  .subtract(Duration(days: 6 - index))
                  .toLocal();
            });
            print("Last Seven days $lastSevenDays");

            // Initialize daily orders with zeros
            List<int> dailyOrders = List.filled(7, 0);
            print("dailyOrders $dailyOrders");

            Map<String, int> salesMap = {};

            // Populate salesMap with sales data
            for (var sale in dailySales) {
              DateTime saleDate = DateTime.parse(sale.date).toLocal();
              String formattedDate = DateFormat('yyyy-MM-dd').format(saleDate);
              if (lastSevenDays.any((date) =>
                  date.year == saleDate.year &&
                  date.month == saleDate.month &&
                  date.day == saleDate.day)) {
                salesMap[formattedDate] = sale.totalQuantitySold;
              }
            }
            print("salesMap $salesMap");

            // Map the sales data to dailyOrders
            for (int i = 0; i < lastSevenDays.length; i++) {
              DateTime date = lastSevenDays[i];
              String formattedDate = DateFormat('yyyy-MM-dd').format(date);
              dailyOrders[i] = salesMap[formattedDate] ?? 0;
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header for Most Sold Items
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "Most Sold Items",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Container(
                      // width: MediaQuery.of(context).size.width,
                      alignment: Alignment.centerRight,
                      margin: const EdgeInsets.only(right: 10),
                      // color: Colors.red,
                      child: InkWell(
                        child: const Icon(Icons.download),
                        onTap: () async {
                          bool value = await PdfGenerator()
                              .generateFoodSalesReport(
                                  state.homes.foodSalesList!);
                          if (value == true) {
                            const CustomSnackBar.success(
                                message:
                                    "Food Sales PDF saved successfully with named food_sales_report.pdf ");
                          }
                          // context.read<MakeOrderBloc>().add(MakeOrderBtnClicked());
                          // context.read<CartBloc>().add(CartPageOpened());
                        },
                      ),
                    ),
                  ],
                ),
                // List of Most Sold Items in a horizontal row
                SizedBox(
                  height: 190, // Set a fixed height for the row
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal, // Scroll horizontally
                    itemCount: state.homes.foodSalesList?.length ?? 0,
                    itemBuilder: (context, index) {
                      var item = state.homes.foodSalesList![index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 10.0),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ClipOval(
                                child: Image.network(
                                  "${AppUrls.baseUrl}/media/${item.foodImage}",
                                  width: 90,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Text(item.foodName ?? "Unknown",
                                  style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text(
                                '\$${item.foodPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontSize: 15, color: Colors.red),
                              ),
                              Text("Sold: ${item.totalQuantitySold}"),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),
                // Header for the Chart
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "Daily Orders for the Last Week",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Container(
                      // width: MediaQuery.of(context).size.width,
                      alignment: Alignment.centerRight,
                      margin: const EdgeInsets.only(right: 10),
                      // color: Colors.red,
                      child: InkWell(
                        child: Container(
                          // width: 200,
                          // alignment: Alignment.centerRight,
                          child: const Icon(Icons.download),
                        ),
                        onTap: () {
                          PdfGenerator().generateDailySalesReport(dailySales);
                          // context.read<MakeOrderBloc>().add(MakeOrderBtnClicked());
                          // context.read<CartBloc>().add(CartPageOpened());
                        },
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsets.all(5),
                  child: SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: dailyOrders.isNotEmpty
                            ? dailyOrders.reduce((a, b) => a > b ? a : b) * 1.2
                            : 10.0, // Default value if no data
                        barTouchData: BarTouchData(
                          touchTooltipData: BarTouchTooltipData(),
                          touchCallback: (FlTouchEvent event, response) {},
                          handleBuiltInTouches: true,
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                DateTime date = lastSevenDays[value.toInt()];
                                return SideTitleWidget(
                                    axisSide: AxisSide.top,
                                    // axisSide: meta.axisSide,
                                    // space: 10,
                                    child: SingleChildScrollView(
                                      child: Column(
                                        children: [
                                          Text(
                                            DateFormat('MM/d').format(
                                                date), // Change format as needed
                                          ),
                                          Text(
                                            DateFormat(' d').format(
                                                date), // Change format as needed
                                          ),
                                        ],
                                      ),
                                    ));
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 40,
                              getTitlesWidget: (value, meta) {
                                if (value == 0) {
                                  return const Text('0');
                                }
                                if (value % 10 == 0) {
                                  return Text(value.toInt().toString());
                                }
                                return const Text('');
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(
                          show: false,
                        ),
                        barGroups: dailyOrders.asMap().entries.map((entry) {
                          int index = entry.key;
                          int value = entry.value;
                          return BarChartGroupData(
                            x: index,
                            barRods: [
                              BarChartRodData(
                                toY: value.toDouble(),
                                color: Colors.blue,
                                width: 20,
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),

                // Additional content can be placed below
                const Expanded(
                  child: Center(
                      // child: Text('Other content goes here'),
                      ),
                ),
              ],
            );
          }
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is HomeFetchFailure) {
            return const Center(
                child: InkWell(child: Text('Failed to fetch data')));
          }
          return const Center(
              child: InkWell(child: Text('Failed to fetch data')));
        },
      ),
    );
  }
}
