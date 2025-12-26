// import 'package:cloud_firestore/cloud_firestore.dart';

// import '../../../../../app/constants/app_const.dart';
// import '../../../../../core/errors/exception.dart';

// abstract class CartRemoteDataSource {
//   Future<void> createCart(String uid, Map<String, dynamic> map);
//   Future<Map<String, dynamic>> getCart(String uid);
//   Future<void> clearCart(String uid);
//   Future<void> updateCart(String uid, Map<String, dynamic> map);
//   Future<void> deleteCart(String uid);
// }

// class CartRemoteDataSourceImpl implements CartRemoteDataSource {
//   final FirebaseFirestore firestore;
//   final String _carts = "carts";

//   CartRemoteDataSourceImpl(this.firestore);

//   @override
//   Future<void> createCart(String uid, Map<String, dynamic> map) async {
//     try {
//       await firestore.collection(_carts).doc(uid).set(
//             map,
//             SetOptions(merge: true),
//           );
//     } on FirebaseException {
//       rethrow;
//     } on UnimplementedError catch (e) {
//       throw DatabaseException(e.message ?? '');
//     }
//   }

//   @override
//   Future<Map<String, dynamic>> getCart(String uid) async {
//     try {
//       final result = await firestore.collection(_carts).doc(uid).get();
//       if (result.exists) {
//         return result.data()!;
//       } else {
//         throw DatabaseException(AppStringConst.objectNotFoundMessage);
//       }
//     } on FirebaseException {
//       rethrow;
//     } on UnimplementedError catch (e) {
//       throw DatabaseException(e.message ?? '');
//     }
//   }

//   @override
//   Future<void> clearCart(String uid) async {
//     try {
//       await firestore.collection(_carts).doc(uid).update({'bags': []});
//     } on FirebaseException {
//       rethrow;
//     } on UnimplementedError catch (e) {
//       throw DatabaseException(e.message ?? '');
//     }
//   }

//   @override
//   Future<void> updateCart(String uid, Map<String, dynamic> map) async {
//     try {
//       await firestore.collection(_carts).doc(uid).update(map);
//     } on FirebaseException {
//       rethrow;
//     } on UnimplementedError catch (e) {
//       throw DatabaseException(e.message ?? '');
//     }
//   }

//   @override
//   Future<void> deleteCart(String uid) async {
//     try {
//       await firestore.collection(_carts).doc(uid).delete();
//     } on FirebaseException {
//       rethrow;
//     } on UnimplementedError catch (e) {
//       throw DatabaseException(e.message ?? '');
//     }
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../app/constants/app_const.dart';
import '../../../../../core/errors/exception.dart';

abstract class CartRemoteDataSource {
  Future<void> createCart(String uid, Map<String, dynamic> map);
  Future<Map<String, dynamic>> getCart(String uid);
  Future<void> clearCart(String uid);
  Future<void> updateCart(String uid, Map<String, dynamic> map);
  Future<void> deleteCart(String uid);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final FirebaseFirestore firestore;
  final String _carts = "carts";

  CartRemoteDataSourceImpl(this.firestore);

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      firestore.collection(_carts).doc(uid);

  @override
  Future<void> createCart(String uid, Map<String, dynamic> map) async {
    try {
      await _doc(uid).set(map, SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw DatabaseException(e.message ?? '');
    }
  }

  @override
  Future<Map<String, dynamic>> getCart(String uid) async {
    try {
      final snap = await _doc(uid).get();

      if (!snap.exists || snap.data() == null) {
        await createCart(uid, {'bags': []});
        return {'bags': []};
      }

      return snap.data()!;
    } on FirebaseException catch (e) {
      throw DatabaseException(e.message ?? '');
    }
  }

  @override
  Future<void> clearCart(String uid) async {
    try {
      await _doc(uid).set({'bags': []}, SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw DatabaseException(e.message ?? '');
    }
  }

  @override
  Future<void> updateCart(String uid, Map<String, dynamic> map) async {
    try {
      await _doc(uid).set(map, SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw DatabaseException(e.message ?? '');
    }
  }

  @override
  Future<void> deleteCart(String uid) async {
    try {
      await _doc(uid).delete();
    } on FirebaseException catch (e) {
      throw DatabaseException(e.message ?? '');
    }
  }
}
