import 'package:flutter/material.dart';
import '../widgets/product_details_info.dart';
import '../widgets/product_details_view.dart';
import '../widgets/product_details_bottom_bar.dart';
import 'package:graduation_project/features/home/data/model/gift_model.dart';
import 'package:graduation_project/features/auth/domain/currency_service.dart';

class ProductDetailsView extends StatefulWidget {
  final GiftModel gift;

  const ProductDetailsView({
    super.key,
    required this.gift,
  });

  @override
  State<ProductDetailsView> createState() =>
      _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  int quantity = 1;
  bool isFavorite = false;
  String selectedTab = "Description";
  double? usdToEgp;

  @override
  void initState() {
    super.initState();
    _loadRate();
  }

  Future<void> _loadRate() async {
    try {
      final rate = await CurrencyService().getUsdToEgp();
      if (mounted) setState(() => usdToEgp = rate);
    } catch (_) {
      // لو فشل، مش هنعرض حاجة
    }
  }

  double get totalPrice {
    return widget.gift.price * quantity;
  }

  void increaseQuantity() {
    setState(() {
      quantity++;
    });
  }

  void decreaseQuantity() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  void changeTab(String tab) {
    setState(() {
      selectedTab = tab;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF8),
      body: SafeArea(
        child: Stack(
          children: [
            CustomScrollView(
              slivers: [
                ProductDetailsImage(
                  gift: widget.gift,
                  isFavorite: isFavorite,
                  onFavoriteTap: toggleFavorite,
                ),
                ProductDetailsInfo(
                  gift: widget.gift,
                  quantity: quantity,
                  totalPrice: totalPrice,
                  selectedTab: selectedTab,
                  onIncrease: increaseQuantity,
                  onDecrease: decreaseQuantity,
                  onTabChanged: changeTab,
                ),
              ],
            ),

            if (usdToEgp != null)
              Positioned(
                left: 0,
                right: 0,
                bottom: 90,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 6),
                      ],
                    ),
                    child: Text(
                      '≈ ${(totalPrice * usdToEgp!).toStringAsFixed(0)} EGP',
                      style: const TextStyle(
                        color: Color(0xFFFF654B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

            ProductDetailsBottomBar(
              isFavorite: isFavorite,
              totalPrice: totalPrice,
              onFavoriteTap: toggleFavorite,
              onAddToCart: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${widget.gift.name} added to cart',
                    ),
                    backgroundColor: const Color(0xFFFF654B),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}