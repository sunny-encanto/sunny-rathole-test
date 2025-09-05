class ApiConstant {
  static String baseUrl = 'https://oribaaapi.encantotech.in/';
  static String login = 'api/user_login';
  static String verifyEmail = 'api/user/forgot-password/send-otp';
  static String restPassword = 'api/user/forgot-password/reset';
  static String verifyOtp = 'api/user/forgot-password/verify-otp';
  static String allCategory = 'api/admin/getall_category';
  static String allCategoryWaiter = 'api/user/getall_category';
  static String allInventoryCategory =
      'api/admin/restuarent/get_all_inventory_category';
  static String addCategory = 'api/admin/add_category';
  static String updateCategory = 'api/admin/update_category';
  static String deleteCategory = 'api/admin/delete_category';
  static String getAllMenuItems = 'api/admin/restuarent/getall_menu_items';
  static String getAllMenuItemsWaiter =
      'api/waiter/restuarent/getall_menu_items';
  static String addMenuItems = 'api/admin/restuarent/add_menu_items';
  static String updateMenuItems = 'api/admin/restuarent/update_menu_items';
  static String deleteMenuItems = 'api/admin/restuarent/delete_menu_items';
  static String getRole = 'api/admin/getall_role';
  static String getRoleManager = 'api/manager/restuarent/getall_roles';
  static String addStaff = 'api/admin/add_staff';
  static String deleteStaff = 'api/admin/delete_staff';
  static String staffDetail = 'api/admin/get_staff';
  static String staffList = 'api/admin/getall_staff';
  static String staffListManager = 'api/manager/restuarent/getall_staff';
  static String staffKitchenStaffList =
      'api/kitchen_manager/restuarent/getall_kitchen_staff';
  static String menuItemDetails = 'api/admin/restuarent/get_menu_items';

  static String leaveRequestList = 'api/admin/getall_leave_req';
  static String leaveRequestListWaiter = 'api/user/getall_leave_req';
  static String approveRejectLeave = 'api/admin/approved_reject_leave';
  static String restorentOrder = 'api/admin/restuarent/all_order';
  static String getAllOfferList = 'api/admin/getall_offer';
  static String addOffer = 'api/admin/add_offer';
  static String updateOffer = 'api/admin/update_offer';
  static String deleteOffer = 'api/admin/delete_offer';
  static String getWaiterCartItem = 'api/user/getall_item';
  static String updateWaiterCartItem = 'api/user/add_and_update_item';
  static String removeCartItem = 'api/waiter/restuarent/delete_cart_item';
  static String supplierList = 'api/admin/supplier/bussiness';
  static String addSupplier = 'api/admin/add_supplier';
  static String updateSupplier = 'api/admin/update_supplier';
  static String deleteSupplier = 'api/admin/delete_supplier';
  static String supplierDashboard = 'api/admin/restuarent/supplier_dashboard';
  static String supplierMonthlySpend =
      'api/admin/restuarent/supplier_monthly_spend';
  static String adminProfile = 'api/admin/admin_profile';
  static String userProfile = 'api/user/user_profile';
  static String waiterEditProfile = 'api/waiter/restuarent/update_profile';
  static String updateBusinessHours =
      'api/admin/restuarent/update_business_hours';
  static String addBusinessHours = 'api/admin/restuarent/add_business_hours';
  static String supplierOrder = 'api/admin/restuarent/supplier_order/all_order';
  static String addBusinessHoliday =
      'api/admin/restuarent/add_business_holiday';
  static String updateBusinessHoliday =
      'api/admin/restuarent/update_business_holiday';
  static String deleteBusinessHoliday =
      'api/admin/restuarent/delete_business_holiday';
  static String adminDashboard = 'api/admin/restuarent/dashboard';
  static String managerDashboard = 'api/manager/restuarent/dashboard';
  static String kitchenStaffDashboard =
      'api/kitchen_manager/restuarent/dashboard';
  static String paymentOverview = 'api/admin/restuarent/payment_overview';
  static String inventoryItems = 'api/admin/restuarent/get_all_inventory_items';
  static String inventoryItemsStaff =
      'api/kitchen_manager/restuarent/get_all_inventory_items';
  static String addInventoryItems = 'api/admin/restuarent/add_inventory_item';
  static String orderHistoryDetail =
      'api/admin/restuarent/order_history_detail';
  static String makePayment = 'api/admin/restuarent/make_payment';
  static String createOrder = 'api/admin/restuarent/supplier_order';
  static String waiterOrderList = 'api/user/getall_order';
  static String addAttendance = 'api/user/add_attendance';
  static String getAttendance = 'api/user/my_attendance';
  static String leaveRequest = 'api/user/leave_request';
  static String changePaymentStatus = 'api/waiter/restuarent/payment_status';
  static String changeOrderStatus =
      'api/kitchen_manager/restuarent/update_order_status';
  static String submitRating = 'api/user/submit_rating';
  static String getTables = 'api/waiter/restuarent/getall_table';
  static String createOrderWaiter = 'api/user/create_order';
}
