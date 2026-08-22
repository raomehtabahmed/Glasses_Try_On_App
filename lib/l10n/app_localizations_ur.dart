import 'app_localizations.dart';

class AppLocalizationsUr extends AppLocalizations {
  // ── General ──
  @override
  String get appName => '\u0627\u064a\u0648\u064a\u0626\u0631 \u0634\u0627\u067e';
  @override
  String get loading => '\u0644\u0648\u062f \u0631\u062d\u0627 \u0631\u0647\u0627 \u0647\u0627\u06cc';
  @override
  String get error => '\u062e\u0637\u0627';
  @override
  String get errorOccurred => '\u0627\u064a\u06a9 \u062e\u0637\u0627 \u067e\u0636 \u0647\u0648\u0627';
  @override
  String get retry => '\u062f\u0648\u0628\u0627\u0631\u0647 \u06a9\u0631\u06cc\u0646';
  @override
  String get tryAgainLater => '\u0628\u0631\u0627\u0626 \u0645\u0633\u0644\u0627 \u062f\u0648\u0628\u0627\u0631\u0647 \u06a9\u0631\u06cc\u0646';
  @override
  String get cancel => '\u0645\u0646\u0633\u0648\u0642';
  @override
  String get save => '\u0628\u0633\u0627\u0648\u0631\u062a\u0646\u0627';
  @override
  String get delete => '\u0645\u0637\u0641\u064a \u06a9\u0631\u06cc\u0646';
  @override
  String get edit => '\u062a\u0636\u0645\u06cc\u0646';
  @override
  String get search => '\u062a\u0644\u0627\u0634';
  @override
  String get close => '\u0628\u0646\u062f \u06a9\u0631\u06cc\u0646';
  @override
  String get back => '\u067e\u06cc\u0687\u0647';
  @override
  String get next => '\u0627\u06af\u0644\u0627';
  @override
  String get done => '\u0645\u06a9\u0645\u0644';
  @override
  String get yes => '\u0647\u0627\u0646';
  @override
  String get no => '\u0646\u0647\u06cc\u0646';
  @override
  String get ok => '\u062a\u06be\u064a\u06a9';
  @override
  String get confirm => '\u062a\u0627\u0633\u062f\u06cc\u0642 \u06a9\u0631\u06cc\u0646';
  @override
  String get submit => '\u062c\u0645\u0627\u0639 \u06a9\u0631\u06cc\u0646';
  @override
  String get apply => '\u0644\u0627\u06af\u0648 \u06a9\u0631\u06cc\u0646';
  @override
  String get clear => '\u0635\u0627\u0641 \u06a9\u0631\u06cc\u0646';
  @override
  String get refresh => '\u062a\u0631\u0648\u0627\u0637\u0632\u0646\u0647';
  @override
  String get noData => '\u06a9\u0648\u0626\u06cc \u0645\u0639\u0644\u0648\u0645\u0627\u062a \u062f\u0633\u062a\u0646\u0627\u0628\u0647 \u0646\u0647\u06cc\u0646';
  @override
  String get genericError => '\u06a9\u063c\u0644 \u062e\u0637\u0627 \u067e\u0636 \u0647\u0648\u0627\u060c \u0628\u0631\u0627\u0626 \u0645\u0633\u0644\u0627 \u062f\u0648\u0628\u0627\u0631\u0647 \u06a9\u0631\u06cc\u0646\u060c \u0634\u06a9\u0631\u06cc\u0647';
  @override
  String get success => '\u06a9\u0627\u0645\u064a\u0627\u0628';
  @override
  String get warning => '\u0627\u0637\u0644\u0627\u0639';
  @override
  String get requiredField => '\u06cc\u06d5 \u0641\u06cc\u0644\u062f \u0636\u0631\u0648\u0631\u064a \u0647\u0627\u06cc';
  @override
  String get invalidInput => '\u063a\u064a\u0631 \u0645\u0639\u062a\u0628\u0631 \u0627\u0646\u067e\u0648\u062a';
  @override
  String get invalidValue => '\u063a\u064a\u0631 \u0645\u0639\u062a\u0628\u0631 \u0642\u06cc\u0645\u062a';

  // ── Auth ──
  @override
  String get login => '\u0644\u0648\u06af\u0626\u0646';
  @override
  String get signup => '\u0635\u062d\u0628\u062a \u0646\u0627\u0645';
  @override
  String get phoneNumber => '\u0641\u0648\u0646 \u0646\u0645\u0628\u0631';
  @override
  String get phoneHint => '\u0627\u067e\u0646\u0627 \u0641\u0648\u0646 \u0646\u0645\u0628\u0631 \u062f\u0631\u062c \u06a9\u0631\u06cc\u0646';
  @override
  String get sendOtp => '\u0648\u0646 \u0622\u0626\u06cc \u0628\u0647\u06cc\u062c \u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0628\u0647\u06cc\u062c \u06a9\u0631\u06cc\u0646';
  @override
  String get verifyOtp => '\u0648\u0646 \u0622\u0626\u06cc \u062a\u0627\u0633\u062f\u06cc\u0642 \u06a9\u0631\u06cc\u0646';
  @override
  String get enterOtp => '\u0648\u0646 \u0622\u0626\u06cc \u062f\u0631\u062c \u06a9\u0631\u06cc\u0646';
  @override
  String get otpSent => '\u0648\u0646 \u0622\u0626\u06cc \u06a9\u0627\u0645\u064a\u0627\u0628\u06cc\u0647 \u0628\u0647\u06cc\u062c \u0628\u0647\u06cc\u062c \u0645\u0639\u0644\u0648\u0645\u0627\u062a';
  @override
  String get otpVerification => '\u0648\u0646 \u0622\u0626\u06cc \u062a\u0627\u0633\u062f\u06cc\u0642';
  @override
  String get loginSuccess => '\u0644\u0648\u06af\u0626\u0646 \u06a9\u0627\u0645\u064a\u0627\u0628\u06cc\u0647';
  @override
  String get loginFailed => '\u0644\u0648\u06af\u0626\u0646 \u0646\u0627\u06a9\u0627\u0645';
  @override
  String get logout => '\u0644\u0648\u06af \u0622\u0648\u067e\u062a';
  @override
  String get logoutConfirm => '\u06a9\u064a\u0627 \u0622\u067e \u06a9\u0648 \u0644\u0648\u06af \u0622\u0648\u067e\u062a \u06a9\u0631\u0646\u0627 \u0686\u0627\u0647\u062a\u0647 \u0647\u0646\u061f';
  @override
  String get selectRole => '\u06a9\u0631\u062f\u0627\u0631 \u062e\u062a\u06cc\u0627\u0628 \u06a9\u0631\u06cc\u0646';
  @override
  String get customerRole => '\u063a\u0631\u0627\u06a9\u0627\u0631';
  @override
  String get adminRole => '\u0627\u0646\u0686\u0631\u0627\u0641';
  @override
  String get staffRole => '\u0633\u062a\u0627\u0641';
  @override
  String get welcomeBack => '\u062e\u0634 \u0622\u0645\u062f\u06cc\u062f';
  @override
  String get continueWithPhone => '\u0641\u0648\u0646 \u06a9\u0632 \u0631\u0627\u0633\u062a\u0647 \u062c\u0627\u0631\u064a';
  @override
  String get continueWithEmail => '\u0627\u064a\u0645\u064a\u0644 \u06a9\u0632 \u0631\u0627\u0633\u062a\u0647 \u062c\u0627\u0631\u064a';
  @override
  String get orContinueWith => '\u06cc\u0627 \u0627\u0633 \u06a9\u0632 \u0631\u0627\u0633\u062a\u0647 \u062c\u0627\u0631\u064a';

  // ── Customer Home ──
  @override
  String get home => '\u06c1\u0648\u0645';
  @override
  String get featured => '\u0645\u0648\u0642\u0639 \u0645\u0634\u062a\u0631\u06cc';
  @override
  String get newArrivals => '\u0646\u0627\u0626\u06cc \u062f\u0631\u0627\u0645\u062f';
  @override
  String get viewAll => '\u0633\u0628 \u062f\u06cc\u06a9\u06be\u06cc\u0646';
  @override
  String get tryItOn => '\u0627\u0632\u0645\u0627\u0646 \u0644\u06af\u0647\u0646';
  @override
  String get searchProducts => '\u0645\u0634\u0631\u0648\u0639\u0627\u062a \u062a\u0644\u0627\u0634 \u06a9\u0631\u06cc\u0646';
  @override
  String get categories => '\u0635\u0646\u0641\u0628\u0631\u0646\u062f\u0647\u0627';
  @override
  String get promotions => '\u067e\u0631\u0648\u0645\u0648\u0634\u0646';
  @override
  String get noProducts => '\u06a9\u0648\u06cc \u0645\u0634\u0631\u0648\u0639\u0627\u062a \u0646\u0647\u06cc\u0646';
  @override
  String get noProductsSubtitle => '\u0641\u064a \u0627\u0635\u0644 \u0648\u0642\u062a \u06a9\u0648\u06cc \u0645\u0634\u0631\u0648\u0639\u0627\u062a \u062f\u0633\u062a\u0646\u0627\u0628\u0647 \u0646\u0647\u06cc\u0646';
  @override
  String get noResultsFound => '\u06a9\u0648\u06cc \u0646\u062a\u06cc\u062c\u0647 \u0646\u0647\u06cc\u0646\u060c \u0634\u06a9\u0631\u06cc\u0647';
  @override
  String get tryDifferentFilters => '\u0641\u06cc\u0644\u062a\u0631\u0648\u0646 \u0628\u062f\u0644 \u06a9\u0631\u06cc\u0646 \u0627\u0632\u0645\u0627\u0646 \u0644\u06af\u0647\u0646';

  // ── Shop ──
  @override
  String get allProducts => '\u062a\u0645\u0627\u0645 \u0645\u0634\u0631\u0648\u0639\u0627\u062a';
  @override
  String get filter => '\u0641\u06cc\u0644\u062a\u0631';
  @override
  String get sortBy => '\u062a\u0631\u062a\u06cc\u0628 \u062f\u06cc\u06a9\u06be\u06cc\u0646';
  @override
  String get priceRange => '\u0642\u06cc\u0645\u062a \u06a9\u0627 \u062f\u0627\u06cc\u0631\u0647';
  @override
  String get category => '\u0635\u0646\u0641\u0628\u0631\u0646\u062f\u0647';
  @override
  String get frameShape => '\u0641\u0631\u06cc\u0645 \u06a9\u0627 \u0634\u06a9\u0644';
  @override
  String get gender => '\u062c\u0646\u0633';
  @override
  String get inStock => '\u0633\u062a\u0648\u06a9 \u0645\u064a\u06ba \u0647\u0627\u06cc';
  @override
  String get outOfStock => '\u0633\u062a\u0648\u06a9 \u062e\u0627\u0644\u06cc';
  @override
  String get lowStock => '\u06a9\u0645 \u0633\u062a\u0648\u06a9';
  @override
  String get noProductsFound => '\u06a9\u0648\u06cc \u0645\u0634\u0631\u0648\u0639 \u0646\u0647\u06cc\u0646';
  @override
  String get clearFilters => '\u0641\u06cc\u0644\u062a\u0631 \u0635\u0627\u0641 \u06a9\u0631\u06cc\u0646';
  @override
  String get gridView => '\u06af\u0631\u0686 \u0645\u0646\u0638\u0631';
  @override
  String get listView => '\u0641\u0647\u0631\u0633\u062a \u0645\u0646\u0638\u0631';
  @override
  String get allCategories => '\u062a\u0645\u0627\u0645 \u0635\u0646\u0641\u0628\u0631\u0646\u062f\u0647\u0627';
  @override
  String get allShapes => '\u062a\u0645\u0627\u0645 \u0634\u06a9\u0644\u0647\u0627';
  @override
  String get allGenders => '\u062a\u0645\u0627\u0645 \u062c\u0646\u0633\u0648\u0646';
  @override
  String get rectangle => '\u0633\u062a\u0648\u0631\u0647\u200c\u0627\u06cc';
  @override
  String get round => '\u06af\u0648\u0644';
  @override
  String get square => '\u0645\u0631\u0628\u0639';
  @override
  String get catEye => '\u0628\u0631\u0632\u0627\u0646\u06af\u0648\u0634\u064b\u06cc';
  @override
  String get aviator => '\u0627\u06cc\u0648\u06cc\u06cc\u067e\u0637';
  @override
  String get wayfarer => '\u0648\u06cc\u0641\u0631\u06cc\u0631';
  @override
  String get oval => '\u0628\u06cc\u0636\u0648\u06cc';
  @override
  String get rimless => '\u0628\u062f\u0648\u0646 \u0641\u0631\u06cc\u0645';
  @override
  String get semiRimless => '\u0646\u06cc\u0645\u0632 \u0628\u062f\u0648\u0646 \u0641\u0631\u06cc\u0645';
  @override
  String get men => '\u0645\u0631\u062f';
  @override
  String get women => '\u0639\u0648\u0631\u062a';
  @override
  String get unisex => '\u062f\u0648 \u062c\u0646\u0633\u0648\u0646 \u06a9\u0648';
  @override
  String get kids => '\u0628\u0637\u0647';
  @override
  String get productsFound => '\u0645\u0634\u0631\u0648\u0639\u0627\u062a \u0645\u0644\u0627 \u0647\u0648\u0626\u06cc';

  // ── Product Detail ──
  @override
  String get details => '\u062a\u0641\u0635\u064a\u0644\u0627\u062a';
  @override
  String get lensOptions => '\u0639\u062f\u0633\u06cc\u0627\u062a \u0644\u06cc\u0646\u0632';
  @override
  String get framePrice => '\u0641\u0631\u06cc\u0645 \u06a9\u06cc \u0642\u06cc\u0645\u062a';
  @override
  String get basePrice => '\u0628\u0646\u06cc\u0627\u062f\u06cc \u0642\u06cc\u0645\u062a';
  @override
  String get lensPrice => '\u0644\u06cc\u0646\u0632 \u06a9\u06cc \u0642\u06cc\u0645\u062a';
  @override
  String get totalPrice => '\u06a9\u0644 \u0642\u06cc\u0645\u062a';
  @override
  String get addToCart => '\u06a9\u0627\u0631\u0677 \u0645\u064a\u06ba \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';
  @override
  String get tryOn => '\u0627\u0632\u0645\u0627\u0646 \u0644\u06af\u0647\u0646';
  @override
  String get outOfStockMessage => '\u064a\u0647 \u0645\u0634\u0631\u0648\u0639 \u0641\u064a \u0627\u0635\u0644 \u0648\u0642\u062a \u062f\u0633\u062a\u0646\u0627\u0628\u0647 \u0646\u0647\u06cc\u0646';
  @override
  String get selectLensOption => '\u0644\u06cc\u0646\u0632 \u06a9\u06cc \u0627\u064a\u06a9 \u0627\u0646\u062a\u062e\u0627\u0628 \u06a9\u0631\u06cc\u0646';
  @override
  String get relatedProducts => '\u0645\u0634\u062a\u0628\u0647 \u0645\u0634\u0631\u0648\u0639\u0627\u062a';
  @override
  String get youMayAlsoLike => '\u0622\u067e \u06a9\u0648 \u0627\u0633 \u0628\u0631\u0627\u0647 \u067e\u0633\u0646\u062f \u0622\u06cc\u062f';
  @override
  String get brand => '\u0628\u0631\u0627\u0646\u062f';
  @override
  String get quantity => '\u062a\u0639\u062f\u0627\u062f';
  @override
  String get itemAddedToCart => '\u0645\u0634\u0631\u0648\u0639 \u06a9\u0627\u0631\u0677 \u0645\u064a\u06ba \u0634\u0627\u0645\u0644 \u06a9\u0631\u064a\u0627 \u06af\u064a\u0627';

  // ── Try On ──
  @override
  String get virtualTryOn => '\u0645\u062c\u0627\u0632\u064a \u0627\u0632\u0645\u0627\u0646';
  @override
  String get positionFace => '\u0627\u067e\u0646\u06a9 \u0686\u0647\u0631\u06c1 \u0627\u0633\u062a\u0642\u0631\u0627\u0631 \u06a9\u0631\u06cc\u0646';
  @override
  String get noFaceDetected => '\u06a9\u0648\u06cc \u0686\u0647\u0631\u06c1 \u0646\u0647\u06cc\u0646 \u0645\u0644\u0648\u0645\u0627 \u06a9\u06cc \u062c\u0627\u06cc\u0639';
  @override
  String get multipleFacesDetected => '\u0645\u062a\u0639\u062f\u062f \u0686\u0647\u0631\u06c1\u0647\u0627 \u0645\u0644\u0648\u0645\u0627 \u06a9\u06cc \u062c\u0627\u06cc\u0639';
  @override
  String get multipleFaces => '\u0645\u062a\u0639\u062f\u062f \u0686\u0647\u0631\u06c1\u0647\u0627 \u0645\u0644\u0648\u0645\u0627 \u06a9\u06cc \u062c\u0627\u06cc\u0639';
  @override
  String get poorLighting => '\u063a\u0630\u06cc\u0631 \u0631\u0648\u0634\u0646\u0646\u06cc \u0645\u0644\u0648\u0645\u0627 \u06a9\u06cc \u062c\u0627\u06cc\u0639';
  @override
  String get capturePhoto => '\u062a\u0635\u0648\u06cc\u0631 \u06a9\u0634\u06cc\u062f\u0646';
  @override
  String get sharePhoto => '\u062a\u0635\u0648\u06cc\u0631 \u0634\u0631\u064a\u06a9 \u06a9\u0631\u06cc\u0646';
  @override
  String get selectFrame => '\u0641\u0631\u06cc\u0645 \u062e\u062a\u06cc\u0627\u0628 \u06a9\u0631\u06cc\u0646';
  @override
  String get retakePhoto => '\u062a\u0635\u0648\u06cc\u0631 \u062f\u0648\u0628\u0627\u0631\u0647 \u06a9\u0634\u06cc\u062f\u0646';
  @override
  String get addToCartFromTryOn => '\u06a9\u0627\u0631\u0677 \u0645\u064a\u06ba \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';

  // ── Cart ──
  @override
  String get yourCart => '\u0622\u067e \u06a9\u0627 \u06a9\u0627\u0631\u0677';
  @override
  String get emptyCart => '\u0622\u067e \u06a9\u0627 \u06a9\u0627\u0631\u0677 \u062e\u0627\u0644\u06cc \u0647\u0627\u06cc';
  @override
  String get emptyCartSubtitle => '\u0634\u0631\u0648\u0639 \u0634\u062f\u0646 \u06a9\u0648 \u0645\u0634\u0631\u0648\u0639\u0627\u062a \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';
  @override
  String get startShopping => '\u062e\u0631\u06cc\u062f\u0646\u06cc \u0634\u0631\u0648\u0639 \u06a9\u0631\u06cc\u0646';
  @override
  String get subtotal => '\u062c\u0645\u0639\u06cc';
  @override
  String get shipping => '\u062a\u0634\u0648\u06cc\u0642';
  @override
  String get freeShipping => '\u0645\u0641\u062a';
  @override
  String get total => '\u06a9\u0644';
  @override
  String get proceedToCheckout => '\u062a\u0633\u0648\u06cc\u0647 \u06a9\u0631\u06cc\u0646';
  @override
  String get removeFromCart => '\u06a9\u0627\u0631\u0677 \u0645\u064a\u06ba \u0633\u06d2 \u0647\u062a\u0627';
  @override
  String get itemAdded => '\u0645\u0634\u0631\u0648\u0639 \u0634\u0627\u0645\u0644';
  @override
  String get itemRemoved => '\u0645\u0634\u0631\u0648\u0639 \u0633\u06d2 \u067e\u062a \u0686\u06a9\u0627\u06cc\u0627';

  // ── Prescription ──
  @override
  String get uploadPrescription => '\u0646\u0633\u062e\u0647 \u0627\u067e\u0644\u0648\u0688 \u06a9\u0631\u06cc\u0646';
  @override
  String get manualEntry => '\u062f\u0633\u062a\u06cc \u062f\u0631\u062c \u06a9\u0631\u06cc\u0646';
  @override
  String get sphere => '\u0633\u0641\u06cc\u0631';
  @override
  String get cylinder => '\u0633\u0644\u0646\u062f\u0631';
  @override
  String get axis => '\u062e\u0637';
  @override
  String get pd => '\u063a\u0636\u0627 \u06a9\u0627 \u0641\u0627\u0635\u0644\u06c1';
  @override
  String get rightEye => '\u062f\u0627\u0626\u0646\u06cc \u06a9\u06cc \u0622\u0646\u06a9\u06c1';
  @override
  String get leftEye => '\u0628\u0627\u0626\u0646\u06cc \u06a9\u06cc \u0622\u0646\u06a9\u06c1';
  @override
  String get prescriptionNotes => '\u0646\u0633\u062e\u0647 \u06a9\u06cc \u0646\u0648\u062a\u0633';
  @override
  String get prescriptionNotesHint => '\u06a9\u0648\u0626\u06cc \u0627\u0637\u0644\u0627\u0639\u0627\u062a \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';
  @override
  String get savePrescription => '\u0646\u0633\u062e\u0647 \u0645\u064a\u06ba \u0628\u0633\u0627\u0648\u0631\u062a\u0646\u0627';
  @override
  String get uploadImage => '\u062a\u0635\u0648\u06cc\u0631 \u0627\u067e\u0644\u0648\u0688 \u06a9\u0631\u06cc\u0646';
  @override
  String get selectFile => '\u0641\u0627\u06cc\u0644 \u062e\u062a\u064a\u0627\u0628 \u06a9\u0631\u06cc\u0646';
  @override
  String get uploadProgress => '\u0627\u067e\u0644\u0648\u0688 \u0647\u0648 \u0631\u062d\u0627 \u0631\u0647\u0627 \u0647\u0627\u06cc...';
  @override
  String get supportedFormats => '\u0645\u062a\u0639\u0644\u0642 \u0641\u0627\u0631\u0645\u06cc\u062a\u0647\u0627: JPG, PNG, PDF';
  @override
  String get uploadFailed => '\u0627\u067e\u0644\u0648\u0688 \u0646\u0627\u06a9\u0627\u0645 \u0647\u0648\u0627\u060c \u0628\u0631\u0627\u0626 \u0645\u0633\u0644\u0627 \u062f\u0648\u0628\u0627\u0631\u0647 \u06a9\u0631\u06cc\u0646';

  // ── Checkout ──
  @override
  String get checkout => '\u062a\u0633\u0648\u06cc\u0647 \u06a9\u0631\u06cc\u0646';
  @override
  String get shippingAddress => '\u062a\u0634\u0648\u06cc\u0642 \u067e\u062a\u0647';
  @override
  String get paymentMethod => '\u0627\u0635\u0644\u06c1 \u06a9\u0627 \u0637\u0631\u06cc\u0642\u06c1';
  @override
  String get orderReview => '\u0627\u0631\u0636\u0627 \u0631\u0648\u06cc\u062a \u06a9\u0631\u06cc\u0646';
  @override
  String get confirmOrder => '\u0627\u0631\u0636\u0627 \u062a\u0633\u062f\u06cc\u0642 \u06a9\u0631\u06cc\u0646';
  @override
  String get jazzCash => '\u062c\u0632 \u06a9\u06cc\u0634';
  @override
  String get easyPaisa => '\u0627\u064a\u0632\u06cc \u067e\u0627\u0626\u0633\u06c1';
  @override
  String get sadapay => '\u0633\u0627\u062f\u0627 \u067e\u0627\u0626\u0633\u06c1';
  @override
  String get nayapay => '\u0646\u0627\u062a\u0627 \u067e\u0627\u0626\u0633\u06c1';
  @override
  String get cod => '\u0645\u0644 \u062e\u0637\u0648\u062b \u067e\u0631 \u062a\u0648\u0633\u06cc\u0644\u06c1\u06c1';
  @override
  String get bankTransfer => '\u0628\u06cc\u0646\u06a9 \u062a\u0631\u0627\u0646\u0633\u0641\u0631';
  @override
  String get creditCard => '\u06a9\u0631\u06cc\u062f \u06a9\u0627\u0631\u0688';
  @override
  String get addressSaved => '\u067e\u062a\u0647 \u0645\u064a\u06ba \u0628\u0633\u0627\u0648\u0631\u062a\u0646\u0627 \u06af\u06cc\u0627';
  @override
  String get paymentPending => '\u0627\u0635\u0644\u06c1 \u062a\u0639\u0644\u0642';
  @override
  String get orderPlaced => '\u0627\u0631\u0636\u0627 \u0635\u062f\u0631 \u06a9\u0631 \u062f\u06cc\u0627 \u06af\u064a\u0627';
  @override
  String get orderConfirmation => '\u0627\u0631\u0636\u0627 \u062a\u0633\u062f\u06cc\u0642';
  @override
  String get estimatedDelivery => '\u062a\u0642\u0631\u06cc\u0628\u06cc \u062a\u0634\u0648\u06cc\u0642';
  @override
  String get shippingInfo => '\u062a\u0634\u0648\u06cc\u0642 \u0645\u0639\u0644\u0648\u0645\u0627\u062a';
  @override
  String get paymentInfo => '\u0627\u0635\u0644\u06c1 \u0645\u0639\u0644\u0648\u0645\u0627\u062a';
  @override
  String get orderSummary => '\u0627\u0631\u0636\u0627 \u062e\u0644\u0635\u06c1';
  @override
  String get orderItems => '\u0627\u0631\u0636\u0627 \u06a9\u06cc \u0645\u0634\u0631\u0648\u0639\u0627\u062a';
  @override
  String get placeOrder => '\u0627\u0631\u0636\u0627 \u062f\u06cc\u06a9\u0646';
  @override
  String get addNewAddress => '\u0646\u062f\u06cc \u067e\u062a\u0647 \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';
  @override
  String get addressLabel => '\u0645\u06a9\u0645\u0644 \u0646\u0627\u0645';
  @override
  String get fullName => '\u0645\u06a9\u0645\u0644 \u0646\u0627\u0645';
  @override
  String get addressLine1 => '\u067e\u062a\u0647 \u0644\u0627\u06cc\u0646 1';
  @override
  String get addressLine2 => '\u067e\u062a\u0647 \u0644\u0627\u06cc\u0646 2';
  @override
  String get city => '\u0634\u0647\u0631';
  @override
  String get province => '\u0635\u0648\u0628\u06c1';
  @override
  String get postalCode => '\u067e\u0633\u062a\u0627\u0644\u06cc \u06a9\u0648\u0688';
  @override
  String get setDefaultAddress => '\u062f\u0641\u0639\u06cc \u067e\u062a\u0647 \u06a9\u06a9\u0631\u06cc\u0646';
  @override
  String get selectAddress => '\u067e\u062a\u0647 \u062e\u062a\u06cc\u0627\u0628 \u06a9\u0631\u06cc\u0646';

  // ── Orders ──
  @override
  String get myOrders => '\u0645\u064a\u0646 \u0627\u0631\u0636\u0627\u0626';
  @override
  String get active => '\u0641\u0639\u0627\u0644';
  @override
  String get completed => '\u0645\u06a9\u0645\u0644';
  @override
  String get returns => '\u0648\u0627\u067e\u0633';
  @override
  String get orderDetails => '\u0627\u0631\u0636\u0627 \u06a9\u06cc \u062a\u0641\u0635\u064a\u0644\u0627\u062a';
  @override
  String get trackOrder => '\u0627\u0631\u0636\u0627 \u062a\u0631\u0627\u06a9 \u06a9\u0631\u06cc\u0646';
  @override
  String get raiseDispute => '\u0627\u0634\u062a\u06a9\u0627\u0645\u0646\u0627\u0645\u0627 \u062f\u0631\u062c \u06a9\u0631\u06cc\u0646';
  @override
  String get orderStatus => '\u0627\u0631\u0636\u0627 \u06a9\u06cc \u0633\u062a\u0627\u062a\u0633';
  @override
  String get orderDate => '\u0627\u0631\u0636\u0627 \u06a9\u06cc \u062a\u0627\u0631\u06cc\u062e';
  @override
  String get orderTotal => '\u0627\u0631\u0636\u0627 \u06a9\u0644';
  @override
  String get noOrders => '\u06a9\u0648\u06cc \u0627\u0631\u0636\u0627\u0626 \u0646\u0647\u06cc\u0646';
  @override
  String get noOrdersSubtitle => '\u0622\u067e \u0646\u0647 \u0627\u0628\u062d\u0627\u062b \u062e\u06a9\u0645\u062a \u0628\u0631\u0627\u06cc \u06a9\u0648\u06cc \u0627\u0631\u0636\u0627 \u0646\u0647\u06cc\u0646';
  @override
  String get orderUpdated => '\u0627\u0631\u0636\u0627 \u062a\u0639\u062f\u06cc\u0644 \u06a9\u0631 \u062f\u06cc\u0627';
  @override
  String get orders => '\u0627\u0631\u0636\u0627\u0626';
  @override
  String get prescriptionDetails => '\u0646\u0633\u062e\u0647 \u06a9\u06cc \u062a\u0641\u0635\u064a\u0644\u0627\u062a';

  // ── Menu / Settings ──
  @override
  String get account => '\u0627\u06a9\u0627\u0688\u0646\u0677';
  @override
  String get myPrescriptions => '\u0645\u064a\u0646 \u0646\u0633\u062e\u0647\u0627\u062a';
  @override
  String get settings => '\u062a\u0639\u064a\u0646\u0627\u062a';
  @override
  String get appSettings => '\u0627\u067e\u0644\u06cc\u06a9\u06cc\u0634\u0646\u0646 \u062a\u0639\u064a\u0646\u0627\u062a';
  @override
  String get language => '\u0632\u0628\u0627\u0646';
  @override
  String get theme => '\u062b\u0645\u0646\u0647';
  @override
  String get helpSupport => '\u0645\u0639\u0627\u0648\u0646\u062a \u0648 \u062a\u0639\u0648\u0646';
  @override
  String get about => '\u0645\u0639\u0631\u0641\u06cc';
  @override
  String get aboutUs => '\u0645\u0639\u0631\u0641\u06cc \u06c1\u0645\u0627\u0631\u064a';
  @override
  String get logoutConfirmMessage => '\u06a9\u064a\u0627 \u0622\u067e \u06a9\u0648 \u0644\u0648\u06af \u0622\u0648\u067e\u062a \u06a9\u0631\u0646\u0627 \u0686\u0627\u0647\u062a\u0647 \u0647\u0646\u061f';
  @override
  String get editProfile => '\u067e\u0631\u0648\u0641\u0627\u0626\u0644 \u062a\u0636\u0645\u06cc\u0646';
  @override
  String get deleteAccount => '\u0627\u06a9\u0627\u0688\u0646\u0677 \u0645\u0637\u0641\u064a \u06a9\u0631\u06cc\u0646';
  @override
  String get deleteAccountConfirm =>
      '\u06a9\u064a\u0627 \u0622\u067e \u06a9\u0648 \u0627\u06a9\u0627\u0688\u0646\u0677 \u0645\u0637\u0641\u064a \u06a9\u0631\u0646\u0627 \u0686\u0627\u0647\u062a\u0647 \u0647\u0646\u061f \u06cc\u06d5 \u0627\u0635\u0644 \u06a9\u0631\u063a\u0627\u0631 \u0646\u0647\u06cc\u0646\u060c \u0627\u0633 \u062c\u0635\u0645 \u0646\u0647\u06cc\u0646 \u0648\u0627\u067e\u0633 \u06a9\u06cc\u0627 \u062c\u0627 \u0633\u06a9\u062a\u0647 \u0647\u0627\u06cc\u060c \u0635\u0641\u06c1 \u0646\u0647\u06cc\u0646\u060c \u06a9\u0631\u063a\u0627\u0631 \u0646\u0647\u06cc\u0646 \u0648\u0627\u067e\u0633 \u06a9\u0631\u06cc\u0646\u060c \u062f\u0631 \u0635\u0648\u0631\u062a \u0645\u064a\u0644 \u0645\u0637\u0644\u0642\u0627\u062a \u062d\u0636\u0631 \u0645\u06cc\u0634\u0648\u0646\u062f\u0647 \u0634\u0648\u062f\u0647 \u0627\u0633\u062a\u06cc\u0639\u0627\u062f \u06a9\u0631\u063a\u0627\u0631 \u0645\u06cc\u0634\u0648\u0646\u062f\u0647 \u0627\u0633\u062a.';
  @override
  String get pushNotifications => '\u067e\u0634 \u0646\u0648\u062a\u06cc\u0641\u06cc\u06a9\u06cc\u0634\u0646\u0646';
  @override
  String get clearCache => '\u06a9\u06cc\u0634 \u0635\u0627\u0641 \u06a9\u0631\u06cc\u0646';
  @override
  String get clearCacheConfirm => '\u06a9\u064a\u0627 \u0622\u067e \u06a9\u0648 \u06a9\u06cc\u0634 \u0635\u0627\u0641 \u06a9\u0631\u0646\u0627 \u0686\u0627\u0647\u062a\u0647 \u0647\u0646\u061f';
  @override
  String get cacheCleared => '\u06a9\u06cc\u0634 \u0635\u0627\u0641 \u06a9\u0631 \u062f\u06cc\u0627';
  @override
  String get settingsCacheCleared => '\u06a9\u06cc\u0634 \u0635\u0627\u0641 \u06a9\u0631 \u062f\u06cc\u0627';
  @override
  String get settingsClearCache => '\u06a9\u06cc\u0634 \u0635\u0627\u0641 \u06a9\u0631\u06cc\u0646';
  @override
  String get settingsClearCacheConfirm => '\u06a9\u064a\u0627 \u0622\u067e \u06a9\u0648 \u06a9\u06cc\u0634 \u0635\u0627\u0641 \u06a9\u0631\u0646\u0627 \u0686\u0627\u0647\u062a\u0647 \u0647\u0646\u061f';
  @override
  String get english => '\u0627\u0646\u063a\u0631\u06d5\u0632\u06cc';
  @override
  String get urdu => '\u0627\u0631\u062f\u0648';
  @override
  String get lightMode => '\u062d\u0644\u0648\u06cc';
  @override
  String get darkMode => '\u06a9\u06cc \u0631\u0646\u06af\u06cc\u0646';
  @override
  String get systemDefault => '\u0633\u064a\u0633\u062a\u0645 \u062f\u0641\u0639\u06cc';
  @override
  String get profileUpdated => '\u067e\u0631\u0648\u0641\u0627\u0626\u0644 \u06a9\u0627\u0645\u064a\u0627\u0628\u06cc \u062a\u0639\u062f\u06cc\u0644 \u06a9\u0631 \u062f\u06cc\u0627';
  @override
  String get notifications => '\u0646\u0648\u062a\u06cc\u0641\u06cc\u06a9\u06cc\u0634\u0646\u0646';
  @override
  String get privacyPolicy => '\u062d\u0631\u06cc\u0627\u0633\u06cc \u067e\u0627\u0644\u0648\u0633\u06cc';
  @override
  String get version => '\u0648\u0631\u0632\u0646';
  @override
  String get takePhoto => '\u062a\u0635\u0648\u06cc\u0631 \u06a9\u0634\u06cc\u062f\u0646';
  @override
  String get chooseFromGallery => '\u06af\u0627\u0644\u0631\u06cc \u0633\u06d2 \u0627\u0646\u062a\u062e\u0627\u0628 \u06a9\u0631\u06cc\u0646';
  @override
  String get email => '\u0627\u064a\u0645\u064a\u0644';
  @override
  String get fullNameField => '\u0645\u06a9\u0645\u0644 \u0646\u0627\u0645';

  // ── Prescriptions ──
  @override
  String get prescriptionAdd => '\u0646\u0633\u062e\u0647 \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';
  @override
  String get prescriptionDeleteConfirm =>
      '\u06a9\u064a\u0627 \u0622\u067e \u06a9\u0648 \u0627\u0633 \u0646\u0633\u062e\u0647 \u0645\u0637\u0641\u064a \u06a9\u0631\u0646\u0627 \u0686\u0627\u0647\u062a\u0647 \u0647\u0646\u061f';
  @override
  String get prescriptionDeleted => '\u0646\u0633\u062e\u0647 \u0645\u0637\u0641\u064a \u06a9\u0631 \u062f\u06cc\u0627';
  @override
  String get deletePrescription => '\u0646\u0633\u062e\u0647 \u0645\u0637\u0641\u064a \u06a9\u0631\u06cc\u0646';
  @override
  String get noPrescriptions => '\u06a9\u0648\u06cc \u0646\u0633\u062e\u0647 \u0646\u0647\u06cc\u0646';
  @override
  String get noPrescriptionsSubtitle => '\u0622\u067e \u0646\u0647 \u0627\u0628\u062d\u0627\u062b \u0646\u0633\u062e\u0647\u0627\u062a \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0647 \u0647\u0646\u06cc\u062f';

  // ── Help ──
  @override
  String get faq => '\u0627\u0633\u062a\u0641\u0648\u0627\u0626\u0644 \u0645\u0631\u062a\u0628\u0637\u06c1\u06c1\u06d2';
  @override
  String get contactUs => '\u0631\u0627\u0628\u0637\u06c1\u06d2 \u06a9\u0631\u06cc\u0646';
  @override
  String get phone => '\u0641\u0648\u0646';
  @override
  String get whatsapp => '\u0648\u0648\u062a\u0633\u0627\u067e';
  @override
  String get workingHours => '\u06a9\u0627\u0645 \u06a9\u0631\u0646\u06d2 \u06a9\u0648\u0639';
  @override
  String get rateApp => '\u0627\u067e\u0644\u06cc\u06a9\u06cc\u0634\u0646\u0646 \u0631\u06cc\u062a\u06cc\u0646\u06af \u062f\u06cc\u0646';
  @override
  String get shareApp => '\u0627\u067e\u0644\u06cc\u06a9\u06cc\u0634\u0646\u0646 \u0634\u0631\u06cc\u06a9 \u06a9\u0631\u06cc\u0646';

  // ── Dispute ──
  @override
  String get orderNumber => '\u0627\u0631\u0636\u0627 \u0646\u0645\u0628\u0631';
  @override
  String get disputeReason => '\u0627\u0634\u062a\u06a9\u0627\u0645\u0646\u0627\u0645\u0627 \u06a9\u064a \u0633\u0628\u0628';
  @override
  String get disputeDescription => '\u0627\u067e\u0646\u06a9 \u0645\u0633\u0626\u0644\u062a \u0628\u064a\u0627\u0646 \u06a9\u0631\u06cc\u0646';
  @override
  String get disputeRaised => '\u0627\u0634\u062a\u06a9\u0627\u0645\u0646\u0627\u0645\u0627 \u06a9\u0627\u0645\u064a\u0627\u0628\u06cc \u062f\u0631\u062c \u06a9\u0631 \u062f\u06cc\u0627';

  // ── Admin Dashboard ──
  @override
  String get dashboard => '\u062f\u06cc\u0634\u0628\u0648\u0631\u0688';
  @override
  String get adminDashboard => '\u0627\u0646\u0686\u0631\u0627\u0641 \u062f\u06cc\u0634\u0628\u0648\u0631\u0688';
  @override
  String get todaysOrders => '\u0622\u062c \u06a9\u06d2 \u0627\u0631\u0636\u0627\u0626';
  @override
  String get pendingPayments => '\u0632\u0631\u06cc\u0646 \u0627\u0635\u0644\u06c1\u0627\u0626';
  @override
  String get lowStockAlerts => '\u06a9\u0645 \u0633\u062a\u0648\u06a9 \u06a9\u06cc \u0627\u0637\u0644\u0627\u0639\u0627\u062a';
  @override
  String get openDisputes => '\u06a9\u0648\u0644\u0647 \u0627\u0634\u062a\u06a9\u0627\u0645\u0646\u0627\u0645\u0627\u062a';
  @override
  String get recentOrders => '\u062a\u0627\u0632\u0647 \u06a9\u06d2 \u0627\u0631\u0636\u0627\u0626';
  @override
  String get quickActions => '\u062a\u0632 \u0627\u0635\u0644\u06c1';
  @override
  String get printing => '\u067e\u0631\u0646\u062a\u06cc\u0646\u06af';

  // ── Admin Inventory ──
  @override
  String get inventory => '\u0645\u064a\u0646\u062a\u0631\u06cc';
  @override
  String get manageInventory => '\u0645\u06cc\u0646\u062a\u0631\u06cc \u06a9\u0627 \u0627\u0646\u062a\u0638\u0627\u0645';
  @override
  String get addProduct => '\u0645\u0634\u0631\u0648\u0639 \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';
  @override
  String get editProduct => '\u0645\u0634\u0631\u0648\u0639 \u062a\u0636\u0645\u06cc\u0646 \u06a9\u0631\u06cc\u0646';
  @override
  String get deleteProduct => '\u0645\u0634\u0631\u0648\u0639 \u0645\u0637\u0641\u064a \u06a9\u0631\u06cc\u0646';
  @override
  String get deleteProductConfirm => '\u06a9\u064a\u0627 \u0622\u067e \u06a9\u0648 \u0627\u0633 \u0645\u0634\u0631\u0648\u0639 \u0645\u0637\u0641\u064a \u06a9\u0631\u0646\u0627 \u0686\u0627\u0647\u062a\u0647 \u0647\u0646\u061f';
  @override
  String get publishToShop => '\u0634\u0627\u067e \u0645\u064a\u06ba \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';
  @override
  String get stockQuantity => '\u0633\u062a\u0648\u06a9 \u062a\u0639\u062f\u0627\u062f';
  @override
  String get lowStockThreshold => '\u06a9\u0645 \u0633\u062a\u0648\u06a9 \u06a9\u06cc \u062d\u062f';
  @override
  String get productSaved => '\u0645\u0634\u0631\u0648\u0639 \u06a9\u0627\u0645\u064a\u0627\u0628\u06cc \u0628\u0633\u0627\u0648\u0631\u062a\u0646\u0627 \u06af\u06cc\u0627';
  @override
  String get productDeleted => '\u0645\u0634\u0631\u0648\u0639 \u0645\u0637\u0641\u064a \u06a9\u0631 \u062f\u06cc\u0627';
  @override
  String get searchProductsAdmin => '\u0645\u0634\u0631\u0648\u0639\u0627\u062a \u062a\u0644\u0627\u0634 \u06a9\u0631\u06cc\u0646';
  @override
  String get productName => '\u0645\u0634\u0631\u0648\u0639 \u06a9\u0627 \u0646\u0627\u0645';
  @override
  String get productDescription => '\u062a\u0641\u0635\u064a\u0644\u0627\u062a';
  @override
  String get productImages => '\u0645\u0634\u0631\u0648\u0639 \u06a9\u06d2 \u062a\u0635\u0627\u0648\u06cc\u0631';
  @override
  String get addImage => '\u062a\u0635\u0648\u06cc\u0631 \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';
  @override
  String get addLensOption => '\u0644\u06cc\u0646\u0632 \u06a9\u06cc \u0627\u064a\u06a9 \u0634\u0627\u0645\u0644 \u06a9\u0631\u06cc\u0646';
  @override
  String get price => '\u0642\u06cc\u0645\u062a';
  @override
  String get skuCode => '\u0627\u0633\u06a9\u06cc\u0648 \u06a9\u0648\u0688';
  @override
  String get published => '\u0634\u0627\u0645\u0644 \u0634\u062f\u0647';
  @override
  String get draft => '\u0645\u0642\u0631\u0636\u0647';

  // ── Admin Orders ──
  @override
  String get ordersManagement => '\u0627\u0631\u0636\u0627\u0626 \u06a9\u0627 \u0627\u0646\u062a\u0638\u0627\u0645';
  @override
  String get manageOrders => '\u0627\u0631\u0636\u0627\u0626 \u06a9\u0627 \u0627\u0646\u062a\u0638\u0627\u0645';
  @override
  String get accept => '\u0642\u0628\u0648\u0644';
  @override
  String get reject => '\u0645\u0633\u062a\u062d\u062f';
  @override
  String get processing => '\u062a\u0635\u0631\u064a\u06d2\u060c \u062c\u0627\u0631\u064a \u0647\u0627\u06cc';
  @override
  String get shipped => '\u0628\u06be\u06cc\u062c\u0627 \u062f\u06cc\u0627';
  @override
  String get delivered => '\u062a\u0648\u0633\u064a\u0644 \u06a9\u0631 \u062f\u06cc\u0627';
  @override
  String get cancelled => '\u0645\u0646\u0633\u0648\u0642';
  @override
  String get returnRequested => '\u0648\u0627\u067e\u0633 \u06a9\u06cc \u062f\u0631\u062e\u0648\u0627\u0633\u062a';
  @override
  String get restock => '\u0633\u062a\u0648\u06a9 \u0628\u06be\u0631\u0646\u0627 \u06a9\u0631\u06cc\u0646';
  @override
  String get printReceipt => '\u0631\u0633\u06cc\u062f \u067e\u0631\u0646\u062a \u06a9\u0631\u06cc\u0646';
  @override
  String get statusUpdated => '\u0633\u062a\u0627\u062a\u0633 \u062a\u0639\u062f\u06cc\u0644 \u06a9\u0631 \u062f\u06cc\u0627';
  @override
  String get notes => '\u0646\u0648\u062a\u0633';
  @override
  String get pending => '\u0632\u0631\u06cc\u0646';
  @override
  String get resolveDispute => '\u0627\u0634\u062a\u06a9\u0627\u0645\u0646\u0627\u0645\u0627 \u062d\u0644 \u06a9\u0631\u06cc\u0646';

  // ── Admin Disputes ──
  @override
  String get disputes => '\u0627\u0634\u062a\u06a9\u0627\u0645\u0646\u0627\u0645\u0627\u062a';
  @override
  String get disputeDetails => '\u0627\u0634\u062a\u06a9\u0627\u0645\u0646\u0627\u0645\u0627 \u06a9\u06cc \u062a\u0641\u0635\u064a\u0644\u0627\u062a';
  @override
  String get open => '\u062e\u0648\u0644\u0627';
  @override
  String get underReview => '\u062c\u0635\u0645 \u0639\u0646\u0648\u0627\u0646 \u067e\u0631';
  @override
  String get resolved => '\u062d\u0644 \u0634\u062f\u0647';
  @override
  String get rejected => '\u0645\u0633\u062a\u062d\u062f';
  @override
  String get resolutionNotes => '\u062d\u0644 \u06a9\u064a \u0646\u0648\u062a\u0633';
  @override
  String get refundPayment => '\u0631\u0633\u06d2 \u0627\u0635\u0644\u06c1';
  @override
  String get refund => '\u0631\u0633\u06d2';
  @override
  String get reply => '\u062c\u0648\u0627\u0628';
  @override
  String get sendReply => '\u062c\u0648\u0627\u0628 \u0628\u06be\u06cc\u062c\u06cc\u0646';
  @override
  String get attachments => '\u0645\u0635\u0644\u062d\u06cc\u0627\u062a';
  @override
  String get noDisputes => '\u06a9\u0648\u06cc \u0627\u0634\u062a\u06a9\u0627\u0645\u0646\u0627\u0645\u0627\u062a \u0646\u0647\u06cc\u0646';
  @override
  String get noNotifications => '\u06a9\u0648\u06cc \u0646\u0648\u062a\u06cc\u0641\u06cc\u06a9\u06cc\u0634\u0646\u0646 \u0646\u0647\u06cc\u0646';
  @override
  String get trackingNumber => '\u062a\u0631\u0627\u06a9 \u0646\u0645\u0628\u0631';

  // ── Admin Payments ──
  @override
  String get payments => '\u0627\u0635\u0644\u06c1\u0627\u0626';
  @override
  String get managePayments => '\u0627\u0635\u0644\u06c1\u0627\u0626 \u06a9\u0627 \u0627\u0646\u062a\u0638\u0627\u0645';
  @override
  String get confirmPayment => '\u0627\u0635\u0644\u06c1 \u062a\u0633\u062f\u06cc\u0642 \u06a9\u0631\u06cc\u0646';
  @override
  String get paymentConfirmed => '\u0627\u0635\u0644\u06c1 \u062a\u0633\u062f\u06cc\u0642 \u06a9\u0631 \u062f\u06cc\u0627';
  @override
  String get totalCollected => '\u06a9\u0644 \u0645\u062c\u0645\u0648\u0639';
  @override
  String get totalCompleted => '\u06a9\u0644 \u0645\u06a9\u0645\u0644';
  @override
  String get reconciled => '\u0645\u0644\u0627\u06cc\u0645\u0641\u0635\u0644';
  @override
  String get method => '\u0637\u0631\u06cc\u0642\u06c1';
  @override
  String get noPayments => '\u06a9\u0648\u06cc \u0627\u0635\u0644\u06c1 \u0646\u0647\u06cc\u0646';
  @override
  String get paymentStatus => '\u0627\u0635\u0644\u06c1 \u06a9\u06cc \u0633\u062a\u0627\u062a\u0633';

  // ── Admin Printing ──
  @override
  String get connectPrinter => '\u067e\u0631\u0646\u062a\u0631 \u06a9\u0648 \u0631\u0627\u0628\u0637\u06c1\u06d2 \u06a9\u0631\u06cc\u0646';
  @override
  String get reprint => '\u062f\u0648\u0628\u0627\u0631\u0647 \u067e\u0631\u0646\u062a';
  @override
  String get printerConnected => '\u067e\u0631\u0646\u062a\u0631 \u06a9\u0648 \u0631\u0627\u0628\u0637\u06c1\u06d2 \u0647\u0648 \u0686\u06a9\u06cc';
  @override
  String get printerDisconnected => '\u067e\u0631\u0646\u062a\u0631 \u06a9\u0627 \u0627\u0633\u0644\u0637\u0646\u0627\u0645 \u06cc\u06cc \u06c1\u0648\u0627';
  @override
  String get printSuccess => '\u067e\u0631\u0646\u062a \u06a9\u0627\u0645\u064a\u0627\u0628\u06cc';
  @override
  String get printFailed => '\u067e\u0631\u0646\u062a \u0646\u0627\u06a9\u0627\u0645';

  // ── Admin Settings ──
  @override
  String get adminSettings => '\u0627\u0646\u0686\u0631\u0627\u0641 \u062a\u0639\u064a\u0646\u0627\u062a';
  @override
  String get shopInfo => '\u0634\u0627\u067e \u06a9\u06cc \u0645\u0639\u0644\u0648\u0645\u0627\u062a';
  @override
  String get staffManagement => '\u0633\u062a\u0627\u0641 \u06a9\u0627 \u0627\u0646\u062a\u0638\u0627\u0645';
  @override
  String get branches => '\u0628\u0631\u0627\u0646\u0688\u06cc\u0632\u06cc\u0627\u0646';
  @override
  String get saved => '\u0628\u0633\u0627\u0648\u0631\u062a\u0646\u0627';
  @override
  String get address => '\u067e\u062a\u0647';
}
