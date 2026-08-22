import 'app_localizations.dart';

class AppLocalizationsEn extends AppLocalizations {
  // ── General ──
  @override
  String get appName => 'Eyewear Shop';
  @override
  String get loading => 'Loading';
  @override
  String get error => 'Error';
  @override
  String get errorOccurred => 'An error occurred';
  @override
  String get retry => 'Retry';
  @override
  String get tryAgainLater => 'Please try again later';
  @override
  String get cancel => 'Cancel';
  @override
  String get save => 'Save';
  @override
  String get delete => 'Delete';
  @override
  String get edit => 'Edit';
  @override
  String get search => 'Search';
  @override
  String get close => 'Close';
  @override
  String get back => 'Back';
  @override
  String get next => 'Next';
  @override
  String get done => 'Done';
  @override
  String get yes => 'Yes';
  @override
  String get no => 'No';
  @override
  String get ok => 'OK';
  @override
  String get confirm => 'Confirm';
  @override
  String get submit => 'Submit';
  @override
  String get apply => 'Apply';
  @override
  String get clear => 'Clear';
  @override
  String get refresh => 'Refresh';
  @override
  String get noData => 'No data available';
  @override
  String get genericError => 'Something went wrong. Please try again.';
  @override
  String get success => 'Success';
  @override
  String get warning => 'Warning';
  @override
  String get requiredField => 'This field is required';
  @override
  String get invalidInput => 'Invalid input';
  @override
  String get invalidValue => 'Invalid value';

  // ── Auth ──
  @override
  String get login => 'Login';
  @override
  String get signup => 'Sign Up';
  @override
  String get phoneNumber => 'Phone Number';
  @override
  String get phoneHint => 'Enter your phone number';
  @override
  String get sendOtp => 'Send OTP';
  @override
  String get verifyOtp => 'Verify OTP';
  @override
  String get enterOtp => 'Enter OTP';
  @override
  String get otpSent => 'OTP sent successfully';
  @override
  String get otpVerification => 'OTP Verification';
  @override
  String get loginSuccess => 'Login successful';
  @override
  String get loginFailed => 'Login failed';
  @override
  String get logout => 'Logout';
  @override
  String get logoutConfirm => 'Are you sure you want to logout?';
  @override
  String get selectRole => 'Select Role';
  @override
  String get customerRole => 'Customer';
  @override
  String get adminRole => 'Admin';
  @override
  String get staffRole => 'Staff';
  @override
  String get welcomeBack => 'Welcome Back';
  @override
  String get continueWithPhone => 'Continue with Phone';
  @override
  String get continueWithEmail => 'Continue with Email';
  @override
  String get orContinueWith => 'Or continue with';

  // ── Customer Home ──
  @override
  String get home => 'Home';
  @override
  String get featured => 'Featured';
  @override
  String get newArrivals => 'New Arrivals';
  @override
  String get viewAll => 'View All';
  @override
  String get tryItOn => 'Try It On';
  @override
  String get searchProducts => 'Search Products';
  @override
  String get categories => 'Categories';
  @override
  String get promotions => 'Promotions';
  @override
  String get noProducts => 'No Products';
  @override
  String get noProductsSubtitle => 'No products available at the moment';
  @override
  String get noResultsFound => 'No results found';
  @override
  String get tryDifferentFilters => 'Try adjusting your filters';

  // ── Shop ──
  @override
  String get allProducts => 'All Products';
  @override
  String get filter => 'Filter';
  @override
  String get sortBy => 'Sort By';
  @override
  String get priceRange => 'Price Range';
  @override
  String get category => 'Category';
  @override
  String get frameShape => 'Frame Shape';
  @override
  String get gender => 'Gender';
  @override
  String get inStock => 'In Stock';
  @override
  String get outOfStock => 'Out of Stock';
  @override
  String get lowStock => 'Low Stock';
  @override
  String get noProductsFound => 'No products found';
  @override
  String get clearFilters => 'Clear Filters';
  @override
  String get gridView => 'Grid View';
  @override
  String get listView => 'List View';
  @override
  String get allCategories => 'All Categories';
  @override
  String get allShapes => 'All Shapes';
  @override
  String get allGenders => 'All Genders';
  @override
  String get rectangle => 'Rectangle';
  @override
  String get round => 'Round';
  @override
  String get square => 'Square';
  @override
  String get catEye => 'Cat Eye';
  @override
  String get aviator => 'Aviator';
  @override
  String get wayfarer => 'Wayfarer';
  @override
  String get oval => 'Oval';
  @override
  String get rimless => 'Rimless';
  @override
  String get semiRimless => 'Semi-Rimless';
  @override
  String get men => 'Men';
  @override
  String get women => 'Women';
  @override
  String get unisex => 'Unisex';
  @override
  String get kids => 'Kids';
  @override
  String get productsFound => 'products found';

  // ── Product Detail ──
  @override
  String get details => 'Details';
  @override
  String get lensOptions => 'Lens Options';
  @override
  String get framePrice => 'Frame Price';
  @override
  String get basePrice => 'Base Price';
  @override
  String get lensPrice => 'Lens Price';
  @override
  String get totalPrice => 'Total Price';
  @override
  String get addToCart => 'Add to Cart';
  @override
  String get tryOn => 'Try On';
  @override
  String get outOfStockMessage => 'This product is currently out of stock';
  @override
  String get selectLensOption => 'Select a lens option';
  @override
  String get relatedProducts => 'Related Products';
  @override
  String get youMayAlsoLike => 'You May Also Like';
  @override
  String get brand => 'Brand';
  @override
  String get quantity => 'Quantity';
  @override
  String get itemAddedToCart => 'Item added to cart';

  // ── Try On ──
  @override
  String get virtualTryOn => 'Virtual Try On';
  @override
  String get positionFace => 'Position your face';
  @override
  String get noFaceDetected => 'No face detected';
  @override
  String get multipleFacesDetected => 'Multiple faces detected';
  @override
  String get multipleFaces => 'Multiple faces detected';
  @override
  String get poorLighting => 'Poor lighting detected';
  @override
  String get capturePhoto => 'Capture Photo';
  @override
  String get sharePhoto => 'Share Photo';
  @override
  String get selectFrame => 'Select Frame';
  @override
  String get retakePhoto => 'Retake Photo';
  @override
  String get addToCartFromTryOn => 'Add to Cart';

  // ── Cart ──
  @override
  String get yourCart => 'Your Cart';
  @override
  String get emptyCart => 'Your cart is empty';
  @override
  String get emptyCartSubtitle => 'Add some products to get started';
  @override
  String get startShopping => 'Start Shopping';
  @override
  String get subtotal => 'Subtotal';
  @override
  String get shipping => 'Shipping';
  @override
  String get freeShipping => 'Free';
  @override
  String get total => 'Total';
  @override
  String get proceedToCheckout => 'Proceed to Checkout';
  @override
  String get removeFromCart => 'Remove from Cart';
  @override
  String get itemAdded => 'Item added';
  @override
  String get itemRemoved => 'Item removed';

  // ── Prescription ──
  @override
  String get uploadPrescription => 'Upload Prescription';
  @override
  String get manualEntry => 'Manual Entry';
  @override
  String get sphere => 'Sphere';
  @override
  String get cylinder => 'Cylinder';
  @override
  String get axis => 'Axis';
  @override
  String get pd => 'PD';
  @override
  String get rightEye => 'Right Eye';
  @override
  String get leftEye => 'Left Eye';
  @override
  String get prescriptionNotes => 'Prescription Notes';
  @override
  String get prescriptionNotesHint => 'Add any additional notes';
  @override
  String get savePrescription => 'Save Prescription';
  @override
  String get uploadImage => 'Upload Image';
  @override
  String get selectFile => 'Select File';
  @override
  String get uploadProgress => 'Uploading...';
  @override
  String get supportedFormats => 'Supported formats: JPG, PNG, PDF';
  @override
  String get uploadFailed => 'Upload failed. Please try again.';

  // ── Checkout ──
  @override
  String get checkout => 'Checkout';
  @override
  String get shippingAddress => 'Shipping Address';
  @override
  String get paymentMethod => 'Payment Method';
  @override
  String get orderReview => 'Order Review';
  @override
  String get confirmOrder => 'Confirm Order';
  @override
  String get jazzCash => 'JazzCash';
  @override
  String get easyPaisa => 'EasyPaisa';
  @override
  String get sadapay => 'SadaPay';
  @override
  String get nayapay => 'NayaPay';
  @override
  String get cod => 'Cash on Delivery';
  @override
  String get bankTransfer => 'Bank Transfer';
  @override
  String get creditCard => 'Credit Card';
  @override
  String get addressSaved => 'Address saved';
  @override
  String get paymentPending => 'Payment pending';
  @override
  String get orderPlaced => 'Order placed';
  @override
  String get orderConfirmation => 'Order Confirmation';
  @override
  String get estimatedDelivery => 'Estimated Delivery';
  @override
  String get shippingInfo => 'Shipping Info';
  @override
  String get paymentInfo => 'Payment Info';
  @override
  String get orderSummary => 'Order Summary';
  @override
  String get orderItems => 'Order Items';
  @override
  String get placeOrder => 'Place Order';
  @override
  String get addNewAddress => 'Add New Address';
  @override
  String get addressLabel => 'Full Name';
  @override
  String get fullName => 'Full Name';
  @override
  String get addressLine1 => 'Address Line 1';
  @override
  String get addressLine2 => 'Address Line 2';
  @override
  String get city => 'City';
  @override
  String get province => 'Province';
  @override
  String get postalCode => 'Postal Code';
  @override
  String get setDefaultAddress => 'Set as default address';
  @override
  String get selectAddress => 'Select Address';

  // ── Orders ──
  @override
  String get myOrders => 'My Orders';
  @override
  String get active => 'Active';
  @override
  String get completed => 'Completed';
  @override
  String get returns => 'Returns';
  @override
  String get orderDetails => 'Order Details';
  @override
  String get trackOrder => 'Track Order';
  @override
  String get raiseDispute => 'Raise Dispute';
  @override
  String get orderStatus => 'Order Status';
  @override
  String get orderDate => 'Order Date';
  @override
  String get orderTotal => 'Order Total';
  @override
  String get noOrders => 'No Orders';
  @override
  String get noOrdersSubtitle => 'You haven\'t placed any orders yet';
  @override
  String get orderUpdated => 'Order updated';
  @override
  String get orders => 'Orders';
  @override
  String get prescriptionDetails => 'Prescription Details';

  // ── Menu / Settings ──
  @override
  String get account => 'Account';
  @override
  String get myPrescriptions => 'My Prescriptions';
  @override
  String get settings => 'Settings';
  @override
  String get appSettings => 'App Settings';
  @override
  String get language => 'Language';
  @override
  String get theme => 'Theme';
  @override
  String get helpSupport => 'Help & Support';
  @override
  String get about => 'About';
  @override
  String get aboutUs => 'About Us';
  @override
  String get logoutConfirmMessage => 'Are you sure you want to logout?';
  @override
  String get editProfile => 'Edit Profile';
  @override
  String get deleteAccount => 'Delete Account';
  @override
  String get deleteAccountConfirm =>
      'Are you sure you want to delete your account? This action cannot be undone.';
  @override
  String get pushNotifications => 'Push Notifications';
  @override
  String get clearCache => 'Clear Cache';
  @override
  String get clearCacheConfirm => 'Are you sure you want to clear the cache?';
  @override
  String get cacheCleared => 'Cache cleared';
  @override
  String get settingsCacheCleared => 'Cache cleared';
  @override
  String get settingsClearCache => 'Clear Cache';
  @override
  String get settingsClearCacheConfirm => 'Are you sure you want to clear the cache?';
  @override
  String get english => 'English';
  @override
  String get urdu => 'Urdu';
  @override
  String get lightMode => 'Light';
  @override
  String get darkMode => 'Dark';
  @override
  String get systemDefault => 'System Default';
  @override
  String get profileUpdated => 'Profile updated successfully';
  @override
  String get notifications => 'Notifications';
  @override
  String get privacyPolicy => 'Privacy Policy';
  @override
  String get version => 'Version';
  @override
  String get takePhoto => 'Take Photo';
  @override
  String get chooseFromGallery => 'Choose from Gallery';
  @override
  String get email => 'Email';
  @override
  String get fullNameField => 'Full Name';

  // ── Prescriptions ──
  @override
  String get prescriptionAdd => 'Add Prescription';
  @override
  String get prescriptionDeleteConfirm =>
      'Are you sure you want to delete this prescription?';
  @override
  String get prescriptionDeleted => 'Prescription deleted';
  @override
  String get deletePrescription => 'Delete Prescription';
  @override
  String get noPrescriptions => 'No Prescriptions';
  @override
  String get noPrescriptionsSubtitle => 'You haven\'t added any prescriptions yet';

  // ── Help ──
  @override
  String get faq => 'FAQ';
  @override
  String get contactUs => 'Contact Us';
  @override
  String get phone => 'Phone';
  @override
  String get whatsapp => 'WhatsApp';
  @override
  String get workingHours => 'Working Hours';
  @override
  String get rateApp => 'Rate App';
  @override
  String get shareApp => 'Share App';

  // ── Dispute ──
  @override
  String get orderNumber => 'Order Number';
  @override
  String get disputeReason => 'Reason for Dispute';
  @override
  String get disputeDescription => 'Describe your issue';
  @override
  String get disputeRaised => 'Dispute raised successfully';

  // ── Admin Dashboard ──
  @override
  String get dashboard => 'Dashboard';
  @override
  String get adminDashboard => 'Admin Dashboard';
  @override
  String get todaysOrders => "Today's Orders";
  @override
  String get pendingPayments => 'Pending Payments';
  @override
  String get lowStockAlerts => 'Low Stock Alerts';
  @override
  String get openDisputes => 'Open Disputes';
  @override
  String get recentOrders => 'Recent Orders';
  @override
  String get quickActions => 'Quick Actions';
  @override
  String get printing => 'Printing';

  // ── Admin Inventory ──
  @override
  String get inventory => 'Inventory';
  @override
  String get manageInventory => 'Manage Inventory';
  @override
  String get addProduct => 'Add Product';
  @override
  String get editProduct => 'Edit Product';
  @override
  String get deleteProduct => 'Delete Product';
  @override
  String get deleteProductConfirm => 'Are you sure you want to delete this product?';
  @override
  String get publishToShop => 'Publish to Shop';
  @override
  String get stockQuantity => 'Stock Quantity';
  @override
  String get lowStockThreshold => 'Low Stock Threshold';
  @override
  String get productSaved => 'Product saved successfully';
  @override
  String get productDeleted => 'Product deleted';
  @override
  String get searchProductsAdmin => 'Search Products';
  @override
  String get productName => 'Product Name';
  @override
  String get productDescription => 'Description';
  @override
  String get productImages => 'Product Images';
  @override
  String get addImage => 'Add Image';
  @override
  String get addLensOption => 'Add Lens Option';
  @override
  String get price => 'Price';
  @override
  String get skuCode => 'SKU Code';
  @override
  String get published => 'Published';
  @override
  String get draft => 'Draft';

  // ── Admin Orders ──
  @override
  String get ordersManagement => 'Orders Management';
  @override
  String get manageOrders => 'Manage Orders';
  @override
  String get accept => 'Accept';
  @override
  String get reject => 'Reject';
  @override
  String get processing => 'Processing';
  @override
  String get shipped => 'Shipped';
  @override
  String get delivered => 'Delivered';
  @override
  String get cancelled => 'Cancelled';
  @override
  String get returnRequested => 'Return Requested';
  @override
  String get restock => 'Restock';
  @override
  String get printReceipt => 'Print Receipt';
  @override
  String get statusUpdated => 'Status updated';
  @override
  String get notes => 'Notes';
  @override
  String get pending => 'Pending';
  @override
  String get resolveDispute => 'Resolve Dispute';

  // ── Admin Disputes ──
  @override
  String get disputes => 'Disputes';
  @override
  String get disputeDetails => 'Dispute Details';
  @override
  String get open => 'Open';
  @override
  String get underReview => 'Under Review';
  @override
  String get resolved => 'Resolved';
  @override
  String get rejected => 'Rejected';
  @override
  String get resolutionNotes => 'Resolution Notes';
  @override
  String get refundPayment => 'Refund Payment';
  @override
  String get refund => 'Refund';
  @override
  String get reply => 'Reply';
  @override
  String get sendReply => 'Send Reply';
  @override
  String get attachments => 'Attachments';
  @override
  String get noDisputes => 'No Disputes';
  @override
  String get noNotifications => 'No Notifications';
  @override
  String get trackingNumber => 'Tracking Number';

  // ── Admin Payments ──
  @override
  String get payments => 'Payments';
  @override
  String get managePayments => 'Manage Payments';
  @override
  String get confirmPayment => 'Confirm Payment';
  @override
  String get paymentConfirmed => 'Payment confirmed';
  @override
  String get totalCollected => 'Total Collected';
  @override
  String get totalCompleted => 'Total Completed';
  @override
  String get reconciled => 'Reconciled';
  @override
  String get method => 'Method';
  @override
  String get noPayments => 'No Payments';
  @override
  String get paymentStatus => 'Payment Status';

  // ── Admin Printing ──
  @override
  String get connectPrinter => 'Connect Printer';
  @override
  String get reprint => 'Reprint';
  @override
  String get printerConnected => 'Printer connected';
  @override
  String get printerDisconnected => 'Printer disconnected';
  @override
  String get printSuccess => 'Print successful';
  @override
  String get printFailed => 'Print failed';

  // ── Admin Settings ──
  @override
  String get adminSettings => 'Admin Settings';
  @override
  String get shopInfo => 'Shop Info';
  @override
  String get staffManagement => 'Staff Management';
  @override
  String get branches => 'Branches';
  @override
  String get saved => 'Saved';
  @override
  String get address => 'Address';
}
