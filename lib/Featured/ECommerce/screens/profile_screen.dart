import 'package:balancika_demo/Featured/ECommerce/core/format.dart';
import 'package:balancika_demo/Featured/ECommerce/models/dish.dart';
import 'package:balancika_demo/Featured/ECommerce/models/order.dart';
import 'package:balancika_demo/Featured/ECommerce/models/user_profile.dart';
import 'package:balancika_demo/Featured/ECommerce/screens/dish_detail_screen.dart';
import 'package:balancika_demo/Featured/ECommerce/screens/edit_profile.dart';
import 'package:balancika_demo/Featured/ECommerce/screens/edit_screen.dart';
import 'package:balancika_demo/Featured/ECommerce/screens/help_support.dart';
import 'package:balancika_demo/Featured/ECommerce/screens/login_screen.dart';
import 'package:balancika_demo/Featured/ECommerce/screens/payment_method.dart';
import 'package:balancika_demo/Featured/ECommerce/state/app_scope.dart';
import 'package:balancika_demo/Featured/ECommerce/state/app_store.dart';
import 'package:balancika_demo/Featured/ECommerce/theme/app_theme.dart';
import 'package:balancika_demo/Featured/ECommerce/widgets/dish_image.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _orderUpdatesEnabled = true;

  @override
  Widget build(BuildContext context) {
    final AppStore store = AppScope.of(context);
    final UserProfile user = store.userProfile;
    final List<Dish> favorites = store.favorites
        .map(store.dishById)
        .whereType<Dish>()
        .toList();
    final int orderCount = store.orders.length;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: <Widget>[
            // ---------- Top Header ----------
            const Text(
              'Profile',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppColors.coffee,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'Account, addresses & support',
              style: TextStyle(fontSize: 12.5, color: AppColors.taupe),
            ),
            const SizedBox(height: 16),

            // ---------- User Profile Card ----------
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.stroke),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x0A2D1B12),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 58,
                    height: 58,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFBE5D6),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      user.initials,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.terracottaDeep,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          user.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.coffee,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user.phone,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.taupe,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          user.email,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.taupe,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Tooltip(
                    message: 'Edit profile',
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EditProfileScreen(),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.stroke),
                        ),
                        child: const Text(
                          'Edit',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.terracottaDeep,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // ---------- Section 1: YOUR ACCOUNT ----------
            const Text(
              'YOUR ACCOUNT',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.taupe,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.stroke),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: <Widget>[
                  _AccountTile(
                    icon: Icons.location_on,
                    iconBg: const Color(0xFFFBE5D6),
                    iconColor: AppColors.terracottaDeep,
                    title: 'Saved addresses',
                    subtitle: 'Home · St 240, Daun Penh',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditAddressScreen(),
                      ),
                    ),
                  ),
                  const Divider(indent: 64, endIndent: 16),
                  _AccountTile(
                    icon: Icons.credit_card,
                    iconBg: AppColors.sand,
                    iconColor: AppColors.coffee,
                    title: 'Payment methods',
                    subtitle: 'Cash, ABA Bank, ACLEDA, Other',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PaymentMethodScreen(),
                      ),
                    ),
                  ),
                  const Divider(indent: 64, endIndent: 16),
                  _AccountTile(
                    icon: Icons.help_outline,
                    iconBg: AppColors.sand,
                    iconColor: AppColors.coffee,
                    title: 'Help & Support',
                    subtitle: 'Live chat, call & FAQs',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HelpSupport(),
                      ),
                    ),
                  ),
                  const Divider(indent: 64, endIndent: 16),
                  _AccountTile(
                    icon: Icons.support_agent,
                    iconBg: const Color(0xFFE6F4EA),
                    iconColor: const Color(0xFF1E8E3E),
                    title: 'Live chat',
                    subtitleWidget: const Text.rich(
                      TextSpan(
                        children: <TextSpan>[
                          TextSpan(
                            text: 'Sophea is online',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1E8E3E),
                            ),
                          ),
                          TextSpan(
                            text: ' · ~2 min reply',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.taupe,
                            ),
                          ),
                        ],
                      ),
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HelpSupport(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // ---------- Section 2: PREFERENCES ----------
            const Text(
              'PREFERENCES',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.taupe,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.stroke),
              ),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: AppColors.sand,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.notifications_none,
                      size: 19,
                      color: AppColors.coffee,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Order updates',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.coffee,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Rider & kitchen status alerts',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.taupe,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _orderUpdatesEnabled,
                    activeTrackColor: AppColors.terracotta,
                    onChanged: (bool value) {
                      setState(() {
                        _orderUpdatesEnabled = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ---------- Favorites Section ----------
            if (favorites.isNotEmpty) ...<Widget>[
              Row(
                children: <Widget>[
                  const Text(
                    'Favorites',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.coffee,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${favorites.length}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.taupe,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 152,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: favorites.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (BuildContext context, int index) {
                    final Dish dish = favorites[index];
                    return SizedBox(
                      width: 148,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppColors.stroke),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Material(
                            color: Colors.white,
                            child: InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        DishDetailScreen(dish: dish),
                                  ),
                                );
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  SizedBox(
                                    width: double.infinity,
                                    height: 92,
                                    child: DishImage(image: dish.image),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      10,
                                      8,
                                      10,
                                      10,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          dish.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.coffee,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          rupiah(dish.price),
                                          style: const TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.terracottaDeep,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],

            // ---------- Order History Section ----------
            if (store.orders.isNotEmpty) ...<Widget>[
              Row(
                children: <Widget>[
                  const Text(
                    'Order History',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.coffee,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$orderCount ${orderCount == 1 ? 'order' : 'orders'}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.taupe,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              for (final Order order in store.orders)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _OrderCard(order: order),
                ),
              const SizedBox(height: 16),
            ],

            const SizedBox(height: 12),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.black,
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RestaurantLoginScreen(),
                  ),
                  (route) => false,
                );
              },

              child: const Text(
                'LOGOUT',
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 12),
            const Center(
              child: Text(
                'Balancika Demo · version 1.0.0',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.taupe,
                  textBaseline: TextBaseline.alphabetic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountTile extends StatelessWidget {
  const _AccountTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    this.subtitle,
    this.subtitleWidget,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final Widget? subtitleWidget;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: <Widget>[
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, size: 19, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.coffee,
                    ),
                  ),
                  const SizedBox(height: 2),
                  if (subtitleWidget != null)
                    subtitleWidget!
                  else if (subtitle != null)
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.taupe,
                      ),
                    ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: AppColors.taupe,
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                order.id,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.coffee,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: order.status.background,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  order.status.label,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    color: order.status.foreground,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                formatDateTime(order.placedAt),
                style: const TextStyle(fontSize: 10, color: AppColors.taupe),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            order.lines
                .map((OrderLine line) => '${line.quantity} × ${line.name}')
                .join(' · '),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11.5,
              height: 1.5,
              color: AppColors.taupe,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Icon(order.mode.icon, size: 14, color: AppColors.taupe),
              const SizedBox(width: 4),
              Text(
                order.mode.label,
                style: const TextStyle(fontSize: 10.5, color: AppColors.taupe),
              ),
              const Spacer(),
              Text(
                rupiah(order.total),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.terracottaDeep,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
