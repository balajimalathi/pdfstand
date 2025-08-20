/// Created by Balaji Malathi on 5/8/2025 at 12:30.
class Subscription {
  String planId;
  String title;
  String description;
  List<String> benefits;
  List<String> limitations;
  int price;

  Subscription({
    required this.planId,
    required this.title,
    required this.description,
    required this.benefits,
    required this.limitations,
    required this.price,
  });
}

List<Subscription> subscriptionList = [
  Subscription(
    planId: 'free',
    title: 'Free Plan',
    description: 'Free',
    benefits: [
      "Basic expense tracking",
      "Up to 3 budgets",
      "1 device sync",
      "30-day transaction history",
    ],
    limitations: [
      "Advanced analytics",
      "Unlimited budgets",
      "Multi-device sync",
      "Unlimited history",
      "Premium support",
    ],
    price: 0,
  ),
  Subscription(
    planId: 'premium',
    title: 'Premium Plan',
    description: '\$4.99/month',
    benefits: [
      "Basic expense tracking",
      "Up to 3 budgets",
      "1 device sync",
      "30-day transaction history",
      "Advanced analytics",
      "Unlimited budgets",
      "Multi-device sync",
      "Unlimited history",
      "Premium support",
    ],
    limitations: [],
    price: 500,
  ),
];
