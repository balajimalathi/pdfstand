import 'package:flutter/material.dart';

/// Created by Balaji Malathi on 5/3/2025 at 21:19.
class AppInfo {
  final String version;
  final String releaseDate;
  final String developer;
  final String website;
  final Map<String, String> links;

  AppInfo({
    required this.version,
    required this.releaseDate,
    required this.developer,
    required this.website,
    required this.links,
  });
}

class SocialLink {
  final String name;
  final String url;
  final IconData icon;

  SocialLink({required this.name, required this.url, required this.icon});
}

class Link {
  final String name;

  Link({required this.name});
}

final appInfo = AppInfo(
  version: '1.0.0',
  releaseDate: 'May 1, 2025',
  developer: 'Kuber Labs',
  website: 'https://kuber.money',
  links: {"terms": "https://kuber.skndan.com/terms", "privacy": "https://kuber.skndan.com/privacy"},
);

final socialLinks = [
  SocialLink(
    name: 'Twitter',
    url: 'https://twitter.com/kuberfinance',
    icon: Icons.message,
  ),
  // SocialLink(
  //   name: 'LinkedIn',
  //   url: 'https://linkedin.com/company/kuberfinance',
  //   icon: Icons.business,
  // ),
];
