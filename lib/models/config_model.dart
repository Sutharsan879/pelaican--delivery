class ConfigModel {
  String businessName;
  String logo;
  String address;
  String phone;
  String email;
  BaseUrls baseUrls;
  String country;
  DefaultLocation defaultLocation;
  String currencySymbol;
  String currencySymbolDirection;
  int appMinimumVersionAndroid;
  dynamic appUrlAndroid;
  int appMinimumVersionIos;
  dynamic appUrlIos;
  bool customerVerification;
  bool scheduleOrder;
  bool orderDeliveryVerification;
  bool cashOnDelivery;
  bool digitalPayment;
  String termsAndConditions;
  String privacyPolicy;
  String aboutUs;
  int perKmShippingCharge;
  int minimumShippingCharge;
  dynamic freeDeliveryOver;
  bool demo;
  bool maintenanceMode;
  String? orderConfirmationModel;
  int popularFood;
  int popularRestaurant;
  int newRestaurant;
  int mostReviewedFoods;
  bool showDmEarning;
  bool canceledByDeliveryman;
  bool canceledByRestaurant;
  String timeformat;
  List<Language> language;
  bool toggleVegNonVeg;
  bool toggleDmRegistration;
  bool toggleRestaurantRegistration;
  int scheduleOrderSlotDuration;
  int digitAfterDecimalPoint;
  int loyaltyPointExchangeRate;
  int loyaltyPointItemPurchasePoint;
  int loyaltyPointStatus;
  int minimumPointToTransfer;
  int customerWalletStatus;
  int refEarningStatus;
  int refEarningExchangeRate;
  int dmTipsStatus;
  int theme;

  ConfigModel({
    required this.businessName,
    required this.logo,
    required this.address,
    required this.phone,
    required this.email,
    required this.baseUrls,
    required this.country,
    required this.defaultLocation,
    required this.currencySymbol,
    required this.currencySymbolDirection,
    required this.appMinimumVersionAndroid,
    required this.appUrlAndroid,
    required this.appMinimumVersionIos,
    required this.appUrlIos,
    required this.customerVerification,
    required this.scheduleOrder,
    required this.orderDeliveryVerification,
    required this.cashOnDelivery,
    required this.digitalPayment,
    required this.termsAndConditions,
    required this.privacyPolicy,
    required this.aboutUs,
    required this.perKmShippingCharge,
    required this.minimumShippingCharge,
    required this.freeDeliveryOver,
    required this.demo,
    required this.maintenanceMode,
    required this.orderConfirmationModel,
    required this.popularFood,
    required this.popularRestaurant,
    required this.newRestaurant,
    required this.mostReviewedFoods,
    required this.showDmEarning,
    required this.canceledByDeliveryman,
    required this.canceledByRestaurant,
    required this.timeformat,
    required this.language,
    required this.toggleVegNonVeg,
    required this.toggleDmRegistration,
    required this.toggleRestaurantRegistration,
    required this.scheduleOrderSlotDuration,
    required this.digitAfterDecimalPoint,
    required this.loyaltyPointExchangeRate,
    required this.loyaltyPointItemPurchasePoint,
    required this.loyaltyPointStatus,
    required this.minimumPointToTransfer,
    required this.customerWalletStatus,
    required this.refEarningStatus,
    required this.refEarningExchangeRate,
    required this.dmTipsStatus,
    required this.theme,
  });

  factory ConfigModel.fromJson(Map<String, dynamic> json) => ConfigModel(
    businessName: json["business_name"],
    logo: json["logo"],
    address: json["address"],
    phone: json["phone"],
    email: json["email"],
    baseUrls: BaseUrls.fromJson(json["base_urls"]),
    country: json["country"],
    defaultLocation: DefaultLocation.fromJson(json["default_location"]),
    currencySymbol: json["currency_symbol"],
    currencySymbolDirection: json["currency_symbol_direction"],
    appMinimumVersionAndroid: json["app_minimum_version_android"],
    appUrlAndroid: json["app_url_android"],
    appMinimumVersionIos: json["app_minimum_version_ios"],
    appUrlIos: json["app_url_ios"],
    customerVerification: json["customer_verification"],
    scheduleOrder: json["schedule_order"],
    orderDeliveryVerification: json["order_delivery_verification"],
    cashOnDelivery: json["cash_on_delivery"],
    digitalPayment: json["digital_payment"],
    termsAndConditions: json["terms_and_conditions"]??'',
    privacyPolicy: json["privacy_policy"],
    aboutUs: json["about_us"],
    perKmShippingCharge: json["per_km_shipping_charge"],
    minimumShippingCharge: json["minimum_shipping_charge"],
    freeDeliveryOver: json["free_delivery_over"],
    demo: json["demo"],
    maintenanceMode: json["maintenance_mode"],
    orderConfirmationModel: json["order_confirmation_model"],
    popularFood: json["popular_food"],
    popularRestaurant: json["popular_restaurant"],
    newRestaurant: json["new_restaurant"],
    mostReviewedFoods: json["most_reviewed_foods"],
    showDmEarning: json["show_dm_earning"],
    canceledByDeliveryman: json["canceled_by_deliveryman"],
    canceledByRestaurant: json["canceled_by_restaurant"],
    timeformat: json["timeformat"],
    language: List<Language>.from(json["language"].map((x) => Language.fromJson(x))),
    toggleVegNonVeg: json["toggle_veg_non_veg"],
    toggleDmRegistration: json["toggle_dm_registration"],
    toggleRestaurantRegistration: json["toggle_restaurant_registration"],
    scheduleOrderSlotDuration: json["schedule_order_slot_duration"],
    digitAfterDecimalPoint: json["digit_after_decimal_point"],
    loyaltyPointExchangeRate: json["loyalty_point_exchange_rate"],
    loyaltyPointItemPurchasePoint: json["loyalty_point_item_purchase_point"],
    loyaltyPointStatus: json["loyalty_point_status"],
    minimumPointToTransfer: json["minimum_point_to_transfer"],
    customerWalletStatus: json["customer_wallet_status"],
    refEarningStatus: json["ref_earning_status"],
    refEarningExchangeRate: json["ref_earning_exchange_rate"],
    dmTipsStatus: json["dm_tips_status"],
    theme: json["theme"],
  );

  Map<String, dynamic> toJson() => {
    "business_name": businessName,
    "logo": logo,
    "address": address,
    "phone": phone,
    "email": email,
    "base_urls": baseUrls.toJson(),
    "country": country,
    "default_location": defaultLocation.toJson(),
    "currency_symbol": currencySymbol,
    "currency_symbol_direction": currencySymbolDirection,
    "app_minimum_version_android": appMinimumVersionAndroid,
    "app_url_android": appUrlAndroid,
    "app_minimum_version_ios": appMinimumVersionIos,
    "app_url_ios": appUrlIos,
    "customer_verification": customerVerification,
    "schedule_order": scheduleOrder,
    "order_delivery_verification": orderDeliveryVerification,
    "cash_on_delivery": cashOnDelivery,
    "digital_payment": digitalPayment,
    "terms_and_conditions": termsAndConditions,
    "privacy_policy": privacyPolicy,
    "about_us": aboutUs,
    "per_km_shipping_charge": perKmShippingCharge,
    "minimum_shipping_charge": minimumShippingCharge,
    "free_delivery_over": freeDeliveryOver,
    "demo": demo,
    "maintenance_mode": maintenanceMode,
    "order_confirmation_model": orderConfirmationModel,
    "popular_food": popularFood,
    "popular_restaurant": popularRestaurant,
    "new_restaurant": newRestaurant,
    "most_reviewed_foods": mostReviewedFoods,
    "show_dm_earning": showDmEarning,
    "canceled_by_deliveryman": canceledByDeliveryman,
    "canceled_by_restaurant": canceledByRestaurant,
    "timeformat": timeformat,
    "language": List<dynamic>.from(language.map((x) => x.toJson())),
    "toggle_veg_non_veg": toggleVegNonVeg,
    "toggle_dm_registration": toggleDmRegistration,
    "toggle_restaurant_registration": toggleRestaurantRegistration,
    "schedule_order_slot_duration": scheduleOrderSlotDuration,
    "digit_after_decimal_point": digitAfterDecimalPoint,
    "loyalty_point_exchange_rate": loyaltyPointExchangeRate,
    "loyalty_point_item_purchase_point": loyaltyPointItemPurchasePoint,
    "loyalty_point_status": loyaltyPointStatus,
    "minimum_point_to_transfer": minimumPointToTransfer,
    "customer_wallet_status": customerWalletStatus,
    "ref_earning_status": refEarningStatus,
    "ref_earning_exchange_rate": refEarningExchangeRate,
    "dm_tips_status": dmTipsStatus,
    "theme": theme,
  };
}

class BaseUrls {
  String productImageUrl;
  String customerImageUrl;
  String bannerImageUrl;
  String categoryImageUrl;
  String reviewImageUrl;
  String notificationImageUrl;
  String restaurantImageUrl;
  String vendorImageUrl;
  String restaurantCoverPhotoUrl;
  String deliveryManImageUrl;
  String chatImageUrl;
  String campaignImageUrl;
  String businessLogoUrl;

  BaseUrls({
    required this.productImageUrl,
    required this.customerImageUrl,
    required this.bannerImageUrl,
    required this.categoryImageUrl,
    required this.reviewImageUrl,
    required this.notificationImageUrl,
    required this.restaurantImageUrl,
    required this.vendorImageUrl,
    required this.restaurantCoverPhotoUrl,
    required this.deliveryManImageUrl,
    required this.chatImageUrl,
    required this.campaignImageUrl,
    required this.businessLogoUrl,
  });

  factory BaseUrls.fromJson(Map<String, dynamic> json) => BaseUrls(
    productImageUrl: json["product_image_url"],
    customerImageUrl: json["customer_image_url"],
    bannerImageUrl: json["banner_image_url"],
    categoryImageUrl: json["category_image_url"],
    reviewImageUrl: json["review_image_url"],
    notificationImageUrl: json["notification_image_url"],
    restaurantImageUrl: json["restaurant_image_url"],
    vendorImageUrl: json["vendor_image_url"],
    restaurantCoverPhotoUrl: json["restaurant_cover_photo_url"],
    deliveryManImageUrl: json["delivery_man_image_url"],
    chatImageUrl: json["chat_image_url"],
    campaignImageUrl: json["campaign_image_url"],
    businessLogoUrl: json["business_logo_url"],
  );

  Map<String, dynamic> toJson() => {
    "product_image_url": productImageUrl,
    "customer_image_url": customerImageUrl,
    "banner_image_url": bannerImageUrl,
    "category_image_url": categoryImageUrl,
    "review_image_url": reviewImageUrl,
    "notification_image_url": notificationImageUrl,
    "restaurant_image_url": restaurantImageUrl,
    "vendor_image_url": vendorImageUrl,
    "restaurant_cover_photo_url": restaurantCoverPhotoUrl,
    "delivery_man_image_url": deliveryManImageUrl,
    "chat_image_url": chatImageUrl,
    "campaign_image_url": campaignImageUrl,
    "business_logo_url": businessLogoUrl,
  };
}

class DefaultLocation {
  String lat;
  String lng;

  DefaultLocation({
    required this.lat,
    required this.lng,
  });

  factory DefaultLocation.fromJson(Map<String, dynamic> json) => DefaultLocation(
    lat: json["lat"],
    lng: json["lng"],
  );

  Map<String, dynamic> toJson() => {
    "lat": lat,
    "lng": lng,
  };
}

class Language {
  String key;
  String value;

  Language({
    required this.key,
    required this.value,
  });

  factory Language.fromJson(Map<String, dynamic> json) => Language(
    key: json["key"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "value": value,
  };
}