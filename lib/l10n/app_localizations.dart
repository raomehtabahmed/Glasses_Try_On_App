import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app_localizations_en.dart';
import 'app_localizations_ur.dart';

abstract class AppLocalizations {
  AppLocalizations();

  static AppLocalizations? _instance;

  static AppLocalizations get instance {
    if (_instance == null) {
      throw StateError('AppLocalizations has not been initialized');
    }
    return _instance!;
  }

  static Future<AppLocalizations> load(Locale locale) async {
    _instance = _resolveInstance(locale);
    return instance;
  }

  static AppLocalizations _resolveInstance(Locale locale) {
    switch (locale.languageCode) {
      case 'ur':
        return AppLocalizationsUr();
      case 'en':
      default:
        return AppLocalizationsEn();
    }
  }

  static AppLocalizations of(BuildContext context) {
    final localizations = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    if (localizations == null) {
      throw StateError('No AppLocalizations found in context');
    }
    return localizations;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('ur'),
  ];

  // ── General ──
  String get appName;
  String get loading;
  String get error;
  String get errorOccurred;
  String get retry;
  String get tryAgainLater;
  String get cancel;
  String get save;
  String get delete;
  String get edit;
  String get search;
  String get close;
  String get back;
  String get next;
  String get done;
  String get yes;
  String get no;
  String get ok;
  String get confirm;
  String get submit;
  String get apply;
  String get clear;
  String get refresh;
  String get noData;
  String get genericError;
  String get success;
  String get warning;
  String get requiredField;
  String get invalidInput;
  String get invalidValue;

  // ── Auth ──
  String get login;
  String get signup;
  String get phoneNumber;
  String get phoneHint;
  String get sendOtp;
  String get verifyOtp;
  String get enterOtp;
  String get otpSent;
  String get otpVerification;
  String get loginSuccess;
  String get loginFailed;
  String get logout;
  String get logoutConfirm;
  String get selectRole;
  String get customerRole;
  String get adminRole;
  String get staffRole;
  String get welcomeBack;
  String get continueWithPhone;
  String get continueWithEmail;
  String get orContinueWith;

  // ── Customer Home ──
  String get home;
  String get featured;
  String get newArrivals;
  String get viewAll;
  String get tryItOn;
  String get searchProducts;
  String get categories;
  String get promotions;
  String get noProducts;
  String get noProductsSubtitle;
  String get noResultsFound;
  String get tryDifferentFilters;

  // ── Shop ──
  String get allProducts;
  String get filter;
  String get sortBy;
  String get priceRange;
  String get category;
  String get frameShape;
  String get gender;
  String get inStock;
  String get outOfStock;
  String get lowStock;
  String get noProductsFound;
  String get clearFilters;
  String get gridView;
  String get listView;
  String get allCategories;
  String get allShapes;
  String get allGenders;
  String get rectangle;
  String get round;
  String get square;
  String get catEye;
  String get aviator;
  String get wayfarer;
  String get oval;
  String get rimless;
  String get semiRimless;
  String get men;
  String get women;
  String get unisex;
  String get kids;
  String get productsFound;

  // ── Product Detail ──
  String get details;
  String get lensOptions;
  String get framePrice;
  String get basePrice;
  String get lensPrice;
  String get totalPrice;
  String get addToCart;
  String get tryOn;
  String get outOfStockMessage;
  String get selectLensOption;
  String get relatedProducts;
  String get youMayAlsoLike;
  String get brand;
  String get quantity;
  String get itemAddedToCart;

  // ── Try On ──
  String get virtualTryOn;
  String get positionFace;
  String get noFaceDetected;
  String get multipleFacesDetected;
  String get multipleFaces;
  String get poorLighting;
  String get capturePhoto;
  String get sharePhoto;
  String get selectFrame;
  String get retakePhoto;
  String get addToCartFromTryOn;

  // ── Cart ──
  String get yourCart;
  String get emptyCart;
  String get emptyCartSubtitle;
  String get startShopping;
  String get subtotal;
  String get shipping;
  String get freeShipping;
  String get total;
  String get proceedToCheckout;
  String get removeFromCart;
  String get itemAdded;
  String get itemRemoved;

  // ── Prescription ──
  String get uploadPrescription;
  String get manualEntry;
  String get sphere;
  String get cylinder;
  String get axis;
  String get pd;
  String get rightEye;
  String get leftEye;
  String get prescriptionNotes;
  String get prescriptionNotesHint;
  String get savePrescription;
  String get uploadImage;
  String get selectFile;
  String get uploadProgress;
  String get supportedFormats;
  String get uploadFailed;

  // ── Checkout ──
  String get checkout;
  String get shippingAddress;
  String get paymentMethod;
  String get orderReview;
  String get confirmOrder;
  String get jazzCash;
  String get easyPaisa;
  String get sadapay;
  String get nayapay;
  String get cod;
  String get bankTransfer;
  String get creditCard;
  String get addressSaved;
  String get paymentPending;
  String get orderPlaced;
  String get orderConfirmation;
  String get estimatedDelivery;
  String get shippingInfo;
  String get paymentInfo;
  String get orderSummary;
  String get orderItems;
  String get placeOrder;
  String get addNewAddress;
  String get addressLabel;
  String get fullName;
  String get addressLine1;
  String get addressLine2;
  String get city;
  String get province;
  String get postalCode;
  String get setDefaultAddress;
  String get selectAddress;

  // ── Orders ──
  String get myOrders;
  String get active;
  String get completed;
  String get returns;
  String get orderDetails;
  String get trackOrder;
  String get raiseDispute;
  String get orderStatus;
  String get orderDate;
  String get orderTotal;
  String get noOrders;
  String get noOrdersSubtitle;
  String get orderUpdated;
  String get orders;
  String get prescriptionDetails;

  // ── Menu / Settings ──
  String get account;
  String get myPrescriptions;
  String get settings;
  String get appSettings;
  String get language;
  String get theme;
  String get helpSupport;
  String get about;
  String get aboutUs;
  String get logoutConfirmMessage;
  String get editProfile;
  String get deleteAccount;
  String get deleteAccountConfirm;
  String get pushNotifications;
  String get clearCache;
  String get clearCacheConfirm;
  String get cacheCleared;
  String get settingsCacheCleared;
  String get settingsClearCache;
  String get settingsClearCacheConfirm;
  String get english;
  String get urdu;
  String get lightMode;
  String get darkMode;
  String get systemDefault;
  String get profileUpdated;
  String get notifications;
  String get privacyPolicy;
  String get version;
  String get takePhoto;
  String get chooseFromGallery;
  String get email;
  String get fullNameField;

  // ── Prescriptions ──
  String get prescriptionAdd;
  String get prescriptionDeleteConfirm;
  String get prescriptionDeleted;
  String get deletePrescription;
  String get noPrescriptions;
  String get noPrescriptionsSubtitle;

  // ── Help ──
  String get faq;
  String get contactUs;
  String get phone;
  String get whatsapp;
  String get workingHours;
  String get rateApp;
  String get shareApp;

  // ── Dispute ──
  String get orderNumber;
  String get disputeReason;
  String get disputeDescription;
  String get disputeRaised;

  // ── Admin Dashboard ──
  String get dashboard;
  String get adminDashboard;
  String get todaysOrders;
  String get pendingPayments;
  String get lowStockAlerts;
  String get openDisputes;
  String get recentOrders;
  String get quickActions;
  String get printing;

  // ── Admin Inventory ──
  String get inventory;
  String get manageInventory;
  String get addProduct;
  String get editProduct;
  String get deleteProduct;
  String get deleteProductConfirm;
  String get publishToShop;
  String get stockQuantity;
  String get lowStockThreshold;
  String get productSaved;
  String get productDeleted;
  String get searchProductsAdmin;
  String get productName;
  String get productDescription;
  String get productImages;
  String get addImage;
  String get addLensOption;
  String get price;
  String get skuCode;
  String get published;
  String get draft;

  // ── Admin Orders ──
  String get ordersManagement;
  String get manageOrders;
  String get accept;
  String get reject;
  String get processing;
  String get shipped;
  String get delivered;
  String get cancelled;
  String get returnRequested;
  String get restock;
  String get printReceipt;
  String get statusUpdated;
  String get notes;
  String get pending;
  String get resolveDispute;

  // ── Admin Disputes ──
  String get disputes;
  String get disputeDetails;
  String get open;
  String get underReview;
  String get resolved;
  String get rejected;
  String get resolutionNotes;
  String get refundPayment;
  String get refund;
  String get reply;
  String get sendReply;
  String get attachments;
  String get noDisputes;
  String get noNotifications;
  String get trackingNumber;

  // ── Admin Payments ──
  String get payments;
  String get managePayments;
  String get confirmPayment;
  String get paymentConfirmed;
  String get totalCollected;
  String get totalCompleted;
  String get reconciled;
  String get method;
  String get noPayments;
  String get paymentStatus;

  // ── Admin Printing ──
  String get connectPrinter;
  String get reprint;
  String get printerConnected;
  String get printerDisconnected;
  String get printSuccess;
  String get printFailed;

  // ── Admin Settings ──
  String get adminSettings;
  String get shopInfo;
  String get staffManagement;
  String get branches;
  String get saved;
  String get address;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ur'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations.load(locale);
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) {
    return false;
  }
}
