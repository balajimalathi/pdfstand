import 'package:pdfstand/core/storage/storage_manager.dart';
import 'package:qlevar_router/qlevar_router.dart';

/// Created by Balaji Malathi on 8/20/2025 at 16:10.
class AuthMiddleware extends QMiddleware {

  @override
  Future<QNameRedirect?> redirectGuardToName(String path) {
    // TODO: implement redirectGuardToName
    return super.redirectGuardToName(path);
  }

  @override
  Future<String?> redirectGuard(String path) async {
    print("redirect guard");
    return (await StorageManager.instance.get<bool>("loggedin") ?? false)
      ? '/app/home'
      : '/';
  }
}
