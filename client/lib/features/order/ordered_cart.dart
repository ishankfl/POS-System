import 'package:client/features/order/order_details.dart';
import 'package:intl/src/intl/date_format.dart';
import 'package:client/features/order/bloc/fetch_order_bloc.dart';
import 'package:client/features/order/bloc/fetch_order_event.dart';
import 'package:client/features/order/bloc/fetch_order_state.dart';
import 'package:client/features/order/data/order_model.dart';
import 'package:client/themes/theme_provider.dart';
import 'package:client/utils/pdf_generate.dart';
import 'package:client/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderedCart extends StatelessWidget {
  const OrderedCart({super.key});

  @override
  Widget build(BuildContext context) {
    // Initiate fetching of orders when the widget is built
    context.read<OrderBloc>().add(FetchOrdersEvent());

    return Scaffold(
      // drawer: Drawer(),
      // appBar:
      //     CustomAppBar.customAppBar(context: context, title: "Ordered Cart"),
      drawer: const Drawer(),

      // appBar: AppBar(
      //   title: const Text('Ordered Cart'),
      // ),
      body: BlocBuilder<OrderBloc, OrderState>(
        builder: (context, state) {
          // Handle different states of OrderBloc
          if (state is OrderLoading) {
            // Show a loading spinner while orders are being fetched
            return const Center(child: CircularProgressIndicator());
          } else if (state is FetchOrderSuccess) {
            print(state.orderList);
            // Show the list of orders if fetching was successful
            return _buildOrderList(state.orderList);
          } else if (state is FetchOrderFailure) {
            // Show an error message if fetching failed, with a retry button
            return _buildErrorState(context, state.error);
          }

          // Default state, show a retry button in case no specific state matches
          return _buildRetryButton(context);
        },
      ),
    );
  }

  Widget _buildOrderList(List<OrderModel> orderList) {
    return ListView.builder(
      itemCount: orderList.length,
      itemBuilder: (context, index) {
        final order = orderList[index];
        print(orderList[index]);
        return InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (builder) {
              return OrderDetailsCart(
                orderModel: orderList[index],
              );
            }));
          },
          child: Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.only(
                top: 3,
                left: 5,
                bottom: 15,
                right: 8), // Slightly increased padding for better spacing
            decoration: BoxDecoration(
              color: ThemeProvider()
                  .themeData
                  .cardColor, // Use theme color for consistency
              borderRadius: BorderRadius.circular(
                  8.0), // Rounded corners for a modern look
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1), // Subtle shadow effect
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3), // Positioned shadow
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      order.transactionCode,
                      style: const TextStyle(fontWeight: FontWeight.w100),
                    ),
                    Text(DateFormat('yy-MM-dd').format(order.dateTime)),
                  ],
                ),
                Container(
                    padding: const EdgeInsets.only(left: 70),
                    alignment: Alignment.bottomLeft,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                              height: 8), // Spacing between text elements
                          Text(
                            order.customerName,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ), // Bold text for emphasis
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                  "Total items: ${order.cart.cartItems.length}"),
                              IconButton(
                                icon: const Icon(Icons.print),
                                onPressed: () {
                                  _printOrder(order);
                                },
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  // Display original price, cross it out only if there is a discount
                                  Text(
                                    "Price: \$${order.cart.grandTotal}",
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      decoration: order.discountedPrice > 0
                                          ? TextDecoration
                                              .lineThrough // Apply line-through only if discountedPrice is greater than 0
                                          : TextDecoration
                                              .none, // No line-through if no discount
                                    ),
                                  ),
                                  if (order.discountedPrice > 0) ...[
                                    const SizedBox(
                                        width:
                                            8), // Add space between the prices
                                    // Display discounted price
                                    Text(
                                      "\$${order.totalPrice}",
                                      style: const TextStyle(
                                        color: Colors.green,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          )

// Color to indicate price],),
                        ])),
                // Any additional details or actions can be added here.
                // Empty Row for future content or actions
                const Row(
                  children: [],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorState(BuildContext context, String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(error),
          const SizedBox(height: 20),
          CustomElevatedButton(
            text: "Retry",
            onPressed: () {
              context.read<OrderBloc>().add(FetchOrdersEvent());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRetryButton(BuildContext context) {
    return Center(
      child: CustomElevatedButton(
        text: "Retry",
        onPressed: () {
          context.read<OrderBloc>().add(FetchOrdersEvent());
        },
      ),
    );
  }

  void _printOrder(OrderModel order) {
    print("Order ");
    PdfGenerator().generateOrderReceipt(order);
    // Placeholder for print functionality
    // Implement actual print logic here or integrate with a print service
    // Example for debugging purpose:
    // print("Printing order: ${order.transactionCode}");
  }
}
