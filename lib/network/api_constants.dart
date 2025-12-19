class API {
  // static String baseUrl = "http://ec2-52-66-186-107.ap-south-1.compute.amazonaws.com:2053/";
  static String baseUrl = "https://chemfalcon.com:2053/";
  static String googlePlacesBaseUrl = "https://maps.googleapis.com/maps/api/";

  static String falconPdfUrl =
      "https://chemfalcone.s3.us-east-1.amazonaws.com/qrcode.pdf";

  // static String webSocketBaseUrl = "wss://chemfalcon.com:2087/";
  static String webSocketBaseUrl = "wss://chemfalcon.com:2087/";

  static String autoCompletePlaces = "place/autocomplete/json";
  static String placeDetails = "place/details/json";
  static String addressDetails = "geocode/json";

  static String signUp = "auth/signup";
  static String login = "auth/login";
  static String mandateDocuments = "auth/mandateDocuments";
  static String verifyOTP = "auth/verifyOTP";
  static String sendOTP = "auth/sendOTP";
  static String changePassword = "auth/changePassword";
  static String forgetPassword = "auth/forgetPassword";
  static String updatePassword = "auth/updatePassword";
  static String getTopSeller = "inventory/getTopSeller";
  static String getChemicalTender = "inventory/getChemicalTender";
  static String getAllCategories = "category/getAllCategories";
  static String getAIRecommendation = "inventory/getAIRecommendation";
  static String getAllSubCategories = "category/getAllSubCategories";
  static String getNotifications = "notification/getNotifications";
  static String readNotifications = "notification/readNotification";
  static String deleteNotification = "notification/deleteNotification";
  static String getUserContents = "platform/getUserContents";
  static String getSearchResult = "inventory/getSearchResult";
  static String getSearchHistory = "inventory/getSearchHistory";
  static String viewSeller = "inventory/viewSeller";
  static String getProducts = "inventory/getProducts";
  static String removeHistory = "inventory/removeHistory";
  static String clearHistory = "inventory/clearHistory";
  static String addToCart = "cart/addToCart";
  static String viewProduct = "inventory/viewProduct";
  static String getProductRatings = "inventory/getProductRatings";
  static String placeOrder = "order/placeOrder";
  static String processPayment = "transaction/proceedPayment";
  static String getAddresses = "user/getAddresses";
  static String addAddress = "user/addAddress";
  static String editAddress = "user/editAddress";
  static String viewAddress = "user/viewAddress";
  static String deleteAddress = "user/deleteAddress";
  static String getSellerCategories = "category/getSellerCategories";
  static String getSellerSubCategories = "category/getSellerSubCategories";
  static String getMyOrders = "order/getMyOrders";
  static String viewOrder = "order/viewOrder";
  static String addSellerProduct = "inventory/addSellerProduct";
  static String editSellerProduct = "inventory/editSellerProduct";
  static String raiseTicket = "platform/raiseTicket";
  static String getUserTicket = "platform/getUserTicket";
  static String createRequirement = "order/createRequirement";
  static String provideDocument = "inventory/provideDocument";
  static String getRequirements = "order/getRequirements";
  static String viewRequirement = "order/viewRequirement";
  static String bidRequirement = "order/bidRequirement";
  static String getSellerProducts = "inventory/getSellerProducts";
  static String rejectBid = "order/rejectBid";
  static String acceptBid = "order/acceptBid";
  static String getAllIndustries = "category/getAllIndustries";
  static String rateProduct = "inventory/rateProduct";
  static String getSubscriptionsPlans = "transaction/getSubscriptionsPlans";
  static String purchaseSubscription = "transaction/purchaseSubscription";
  static String getAllDocuments = "inventory/getUserDocuments";
  static String requestDocument = "inventory/requestDocument";
  static String getUserTransactions = "transaction/getUserTransactions";
  static String getUserWalletInfo = "transaction/getUserWalletInfo";
  static String changeLanguage = "auth/changeLanguage";
  static String uploadMedia = "chat/uploadMedia";

  static String changeProductStatus = "inventory/changeProductStatus";
  static String promoteProduct = "inventory/promoteProduct";
  static String deleteProduct = "inventory/deleteProduct";
  static String getAdminBankDetails = "user/getAdminBankDetails";
  static String changeNotification = "auth/changeNotification";

  static String editProfile = "auth/editProfile";
  static String logout = "auth/logout";
  static String blockUser = "chat/blockUser";
  static String deleteChat = "chat/deleteChat";
  static String unblockUser = "chat/unblockUser";
  static String getBlockedUsers = "chat/getBlockedUsers";
  static String acceptOrder = "order/acceptOrder";
  static String rejectOrder = "order/rejectOrder";
  static String generatePaymentInvoice = "order/generatePaymentInvoice";
  static String notificationCount = "notification/notificationCount";
  static String getUserProfile = "auth/getUserProfile";
  static String generateDeliveryInvoice = "order/generateDeliveryInvoice";
  static String deleteUserAccount = "auth/deleteUserAccount";

  //webSocket

  static String initiateChat = "initiateChat";
  static String sendMessage = "sendMessage";
  static String messageReceived = "messageReceived";
  static String initiateChatData = "GetUserChat";
  static String sendChatListRequest = "getChats";
  static String receivedChatListRequest = "userChats";
  static String receivedChatListSellerRequest = "sellerChats";
  static String sentChatHistoryRequest = "messageHistory";
  static String receiveChatHistoryRequest = "messages";
  static String readMessage = "readMessage";

  //live tracking
  static String coordinatesSaved = "coordinatesSaved";
}
