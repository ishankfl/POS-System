// ignore_for_file: non_constant_identifier_names, prefer_const_constructors

import 'package:client/constants/app_urls.dart';
import 'package:client/constants/exports.dart';
import 'package:client/features/cart/bloc/cart_bloc.dart';
import 'package:client/features/cart/bloc/cart_event.dart';
import 'package:client/features/cart/bloc/cart_state.dart';
import 'package:client/features/cart/bloc/make_order_bloc.dart';
import 'package:client/features/cart/bloc/make_order_event.dart';
import 'package:client/features/cart/bloc/make_order_state.dart';
import 'package:client/features/cart/data/cart_model.dart';
import 'package:client/features/food/bloc/food_bloc.dart';
import 'package:client/features/food/bloc/food_event.dart';
import 'package:client/features/food/bloc/food_state.dart';
import 'package:client/features/onboarding/onboarding.dart';
import 'package:client/themes/theme_provider.dart';
import 'package:client/widgets/custom_app_bar.dart';
import 'package:client/widgets/custom_elevated_button.dart';
import 'package:client/widgets/custom_side_bar.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

// Import your food model file
import 'package:client/features/food/data/food_mode.dart';
import 'package:flutter/services.dart';

class CartItemView extends StatefulWidget {
  const CartItemView({super.key});

  @override
  _CartItemViewState createState() => _CartItemViewState();
}

class _CartItemViewState extends State<CartItemView> {
  // Sample data for available food items to add to the cart
  List<Food> _availableFoods = [];

  List<Food> _filteredFoods = [];
  final TextEditingController _searchController = TextEditingController();

  // List to hold items added to the cart
  List<CartItemModel> cartItems = [];

  @override
  void initState() {
    super.initState();
    _filteredFoods = List.from(_availableFoods);
    _searchController.addListener(_filterFoods);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Method to filter foods based on search query
  void _filterFoods() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredFoods = _availableFoods.where((food) {
        return food.name.toLowerCase().contains(query);
      }).toList();
    });
  }

  // Method to update the total price of a specific cart item
  void _updateTotalPrice(int index) {
    cartItems[index].totalPrice =
        cartItems[index].quantity * cartItems[index].food.price;
  }

  void _addToCart(Food food) {
    setState(() {
      // Check if the item is already in the cart
      final existingItemIndex =
          cartItems.indexWhere((item) => item.food.id == food.id);

      if (existingItemIndex >= 0) {
        // If the item is already in the cart, increase its quantity
        cartItems[existingItemIndex].quantity++;
        cartItems[existingItemIndex].totalPrice += food.price;
      } else {
        // If the item is not in the cart, add it as a new entry
        cartItems.add(CartItemModel(
          id: cartItems.length + 1, // Use a unique ID for each cart item
          food: food,
          quantity: 1,
          totalPrice: food.price,
          cartNo: 2, // Assign a cart number if needed
        ));
      }

      context.read<CartBloc>().add(CartItemAddClicked(food: food));

      // Recalculate total cost after modifying the cart
      _calculateTotalCost();
    });
  }

  void _increaseQuantity(int index) {
    setState(() {
      cartItems[index].quantity++;
      _updateTotalPrice(index);

      context.read<CartBloc>().add(CartItemQuantityChange(
          cartitemId: cartItems[index].id,
          quantity: cartItems[index].quantity,
          foodId: cartItems[index].food.id));

      // Recalculate total cost after increasing quantity
      _calculateTotalCost();
    });
  }

  void _decreaseQuantity(int index) {
    setState(() {
      if (cartItems[index].quantity > 1) {
        cartItems[index].quantity--;
        _updateTotalPrice(index);
      } else {
        // Remove the item from the cart if quantity is less than 1
        cartItems.removeAt(index);
      }

      context.read<CartBloc>().add(CartItemQuantityChange(
          cartitemId: cartItems[index].id,
          quantity: cartItems[index].quantity,
          foodId: cartItems[index].food.id));

      // Recalculate total cost after decreasing quantity
      _calculateTotalCost();
    });
  }

  double totalCost = 0.0;

  // Method to calculate the total cost of all items in the cart
  // double _calculateTotalCost() {
  //   for (var item in cartItems) {
  //     totalCost += item.totalPrice;
  //   }
  //   return totalCost;
  // }
  double _calculateTotalCost() {
    // Reset the total cost to 0 before calculating
    totalCost = 0.0;
    for (var item in cartItems) {
      totalCost += item.totalPrice;
    }
    return totalCost;
  }

  @override
  Widget build(BuildContext context) {
    context.read<CartBloc>().add(CartPageOpened());

    return BlocListener<MakeOrderBloc, MakeOrderState>(
      listener: (context, state) {
        if (state is MakeOrderSuccess) {
          setState(() {
            cartItems.clear();
            totalCost = 0;
            _calculateTotalCost();
          });
          CustomSnackbar.showSuccess(context, "Successfully Ordered");
          // setState(() {

          // context.read<CartBloc>().close();
          // Navigator.pushReplacementNamed(context, '/order-success');
        }
        if (state is MakeOrderFailure) {
          CustomSnackbar.showError(context, "Failed to Order");
        }
        // TODO: implement listener
      },
      child: Scaffold(
        drawer: const Drawer(),
        appBar: CustomAppBar.customAppBar(context: context, needBackBtn: true),
        body: Column(
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Search',
                  suffixIcon: Icon(Icons.search),
                ),
              ),
            ),
            // Displaying cart items
            BlocBuilder<CartBloc, CartState>(
              builder: (context, state) {
                if (state is CartFetchSuccess) {
                  cartItems = state.carts.cartItems;
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.carts.cartItems.length,
                      itemBuilder: (context, index) {
                        return Card(
                            color: ThemeProvider().themeData.cardColor,
                            elevation: 4.0,
                            margin: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 16.0),
                            child: ListTile(
                              title: Text(
                                state.carts.cartItems[index].food.name
                                    .toString(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Row(
                                // crossAxisAlignment: CrossAxisAlignment.center,
                                // mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize
                                    .max, // Set to max to expand the Row to the full width of the Container
                                children: [
                                  IconButton(
                                    color: Colors.red,
                                    icon: const Icon(Icons.remove),
                                    onPressed: () => _decreaseQuantity(index),
                                  ),
                                  Text(
                                    '${state.carts.cartItems[index].quantity}',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  IconButton(
                                    color: Colors.red,
                                    icon: const Icon(Icons.add),
                                    onPressed: () => _increaseQuantity(index),
                                  ),
                                ],
                              ),
                              trailing: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      child: Icon(Icons.delete),
                                      onTap: () {},
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      '\$${state.carts.cartItems[index].totalPrice}',
                                      style: const TextStyle(
                                          color: Colors.red,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    )
                                  ],
                                ),
                              ),
                              autofocus: true,
                              leading:
                                  state.carts.cartItems[index].food.image !=
                                          null
                                      ? Image.network(
                                          AppUrls.baseUrl +
                                              state.carts.cartItems[index].food
                                                  .image
                                                  .toString(),
                                          width: 50,
                                          height: 50,
                                        )
                                      : Container(),
                            ));
                      },
                    ),
                  );
                }
                if (state is CartLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is CartFetchFailure) {
                  return Center(
                    child: ElevatedButton(
                        onPressed: () {},
                        child: CustomElevatedButton(
                          text: "Retry",
                          onPressed: () {
                            context.read<CartBloc>().add(CartPageOpened());
                          },
                        )),
                  );
                }
                context.read<CartBloc>().add(CartPageOpened());
                return InkWell(
                  onTap: () {
                    context.read<CartBloc>().add(CartPageOpened());
                  },
                  child: Icon(
                    Icons.refresh,
                  ),
                );
              },
            ),
            // Displaying the total cost
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Cost',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '\$${_calculateTotalCost().toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  // InkWell(
                  //   child: Container(
                  //       padding: const EdgeInsets.all(10),
                  //       decoration: BoxDecoration(
                  //           color: actionColor,
                  //           borderRadius:
                  //               const BorderRadius.all(Radius.circular(5))),
                  //       child: const Text(
                  //         "Make Order",
                  //         // style: ,
                  //       )),
                  //   onTap: () {

                  //     context.read<MakeOrderBloc>().add(MakeOrderBtnClicked());
                  //     // totalCost = 0;

                  //     context.read<CartBloc>().add(CartPageOpened());
                  //   },
                  // )
                  InkWell(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: actionColor,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(5)),
                      ),
                      child: const Text(
                        "Make Order",
                      ),
                    ),
                    onTap: () {
                      // Show the dialog when the button is clicked
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          final TextEditingController customerNameController =
                              TextEditingController();
                          final TextEditingController discountController =
                              TextEditingController();
                          return AlertDialog(
                            title: const Text("Order Details"),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextField(
                                  controller: customerNameController,
                                  decoration: const InputDecoration(
                                      labelText: "Customer Name"),
                                ),
                                TextField(
                                  controller: discountController,
                                  decoration: const InputDecoration(
                                      labelText: "Discount %"),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'[0-9]')),
                                  ],
                                ),
                              ],
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () {
                                  // Validate discount input
                                  int? discount =
                                      int.tryParse(discountController.text);
                                  if (discount == null ||
                                      discount < 1 ||
                                      discount > 50) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              "Please enter a discount between 1 and 50")),
                                    );
                                  } else {
                                    // Use the customer name and discount values
                                    String customerName =
                                        customerNameController.text;

                                    // Dispatch your events
                                    context.read<MakeOrderBloc>().add(
                                        MakeOrderBtnClicked(
                                            discountPercent: discount,
                                            fullName: customerName));
                                    context
                                        .read<CartBloc>()
                                        .add(CartPageOpened());

                                    // Close the dialog
                                    Navigator.of(context).pop();
                                  }
                                },
                                child: const Text("Submit"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  )
                ],
              ),
            ),
            // Bottom container with available items
            AvailableFoods(context),
          ],
        ),
      ),
    );
  }

// Cart Item Available foods
  Container AvailableFoods(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      color: ThemeProvider().themeData.cardColor,
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          const Text(
            'Available Items',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: BlocBuilder<FoodBloc, FoodState>(
              builder: (context, state) {
                if (state is FoodLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is FoodFetchSuccess) {
                  _availableFoods = state.foods;
                  return Row(
                    children: _availableFoods.map((food) {
                      return GestureDetector(
                        onTap: () => _addToCart(food),
                        child: Container(
                          width: 150,
                          child: Card(
                            margin: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                children: [
                                  Text(
                                    food.name,
                                    style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '\$${food.price.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                        fontSize: 15, color: Colors.red),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                }
                if (state is FoodFailure) {
                  return const Center(
                    child: CustomElevatedButton(text: "Retry"),
                  );
                }

                context.read<FoodBloc>().add(FoodPageOpened());
                return ElevatedButton(
                    onPressed: () {
                      // print("Hello");
                      context.read<FoodBloc>().add(FoodPageOpened());
                    },
                    child: const Text("Try Again"));
              },
            ),
          ),
        ],
      ),
    );
  }
}
