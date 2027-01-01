// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class TR {
  TR();

  static TR? _current;

  static TR get current {
    assert(
      _current != null,
      'No instance of TR was loaded. Try to initialize the TR delegate before accessing TR.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<TR> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = TR();
      TR._current = instance;

      return instance;
    });
  }

  static TR of(BuildContext context) {
    final instance = TR.maybeOf(context);
    assert(
      instance != null,
      'No instance of TR present in the widget tree. Did you add TR.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static TR? maybeOf(BuildContext context) {
    return Localizations.of<TR>(context, TR);
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Seller Center`
  String get seller_center {
    return Intl.message(
      'Seller Center',
      name: 'seller_center',
      desc: '',
      args: [],
    );
  }

  /// `Product`
  String get Product {
    return Intl.message('Product', name: 'Product', desc: '', args: []);
  }

  /// `Add Product`
  String get add_product {
    return Intl.message('Add Product', name: 'add_product', desc: '', args: []);
  }

  /// `Diversify Your Inventory, Elevate Your Store!`
  String get add_product_title {
    return Intl.message(
      'Diversify Your Inventory, Elevate Your Store!',
      name: 'add_product_title',
      desc: '',
      args: [],
    );
  }

  /// `Monthly Order Overview`
  String get monthly_order_overview {
    return Intl.message(
      'Monthly Order Overview',
      name: 'monthly_order_overview',
      desc: '',
      args: [],
    );
  }

  /// `All Order Overview`
  String get all_order_overview {
    return Intl.message(
      'All Order Overview',
      name: 'all_order_overview',
      desc: '',
      args: [],
    );
  }

  /// `All Transaction Log`
  String get all_transaction_log {
    return Intl.message(
      'All Transaction Log',
      name: 'all_transaction_log',
      desc: '',
      args: [],
    );
  }

  /// `Date`
  String get date {
    return Intl.message('Date', name: 'date', desc: '', args: []);
  }

  /// `Deposit`
  String get deposit {
    return Intl.message('Deposit', name: 'deposit', desc: '', args: []);
  }

  /// `Transaction id`
  String get transId {
    return Intl.message('Transaction id', name: 'transId', desc: '', args: []);
  }

  /// `Amount`
  String get amount {
    return Intl.message('Amount', name: 'amount', desc: '', args: []);
  }

  /// `Ongoing Campaign`
  String get ongoing_campaign {
    return Intl.message(
      'Ongoing Campaign',
      name: 'ongoing_campaign',
      desc: '',
      args: [],
    );
  }

  /// `Store Performance`
  String get store_performance {
    return Intl.message(
      'Store Performance',
      name: 'store_performance',
      desc: '',
      args: [],
    );
  }

  /// `Manage Order`
  String get manage_order {
    return Intl.message(
      'Manage Order',
      name: 'manage_order',
      desc: '',
      args: [],
    );
  }

  /// `Physical Order`
  String get physical_order {
    return Intl.message(
      'Physical Order',
      name: 'physical_order',
      desc: '',
      args: [],
    );
  }

  /// `Digital Order`
  String get digital_order {
    return Intl.message(
      'Digital Order',
      name: 'digital_order',
      desc: '',
      args: [],
    );
  }

  /// `All Order`
  String get all_order {
    return Intl.message('All Order', name: 'all_order', desc: '', args: []);
  }

  /// `Placed`
  String get placed {
    return Intl.message('Placed', name: 'placed', desc: '', args: []);
  }

  /// `Confirmed`
  String get confirmed {
    return Intl.message('Confirmed', name: 'confirmed', desc: '', args: []);
  }

  /// `Processing`
  String get processing {
    return Intl.message('Processing', name: 'processing', desc: '', args: []);
  }

  /// `Delivered`
  String get delivered {
    return Intl.message('Delivered', name: 'delivered', desc: '', args: []);
  }

  /// `Manage Product`
  String get manage_product {
    return Intl.message(
      'Manage Product',
      name: 'manage_product',
      desc: '',
      args: [],
    );
  }

  /// `In-house Product`
  String get in_house_product {
    return Intl.message(
      'In-house Product',
      name: 'in_house_product',
      desc: '',
      args: [],
    );
  }

  /// `All Product`
  String get all_product {
    return Intl.message('All Product', name: 'all_product', desc: '', args: []);
  }

  /// `Trashed Product`
  String get trashed_product {
    return Intl.message(
      'Trashed Product',
      name: 'trashed_product',
      desc: '',
      args: [],
    );
  }

  /// `Refuse Product`
  String get refuse_product {
    return Intl.message(
      'Refuse Product',
      name: 'refuse_product',
      desc: '',
      args: [],
    );
  }

  /// `Approved Product`
  String get approved_product {
    return Intl.message(
      'Approved Product',
      name: 'approved_product',
      desc: '',
      args: [],
    );
  }

  /// `New Product`
  String get new_product {
    return Intl.message('New Product', name: 'new_product', desc: '', args: []);
  }

  /// `Massage`
  String get massage {
    return Intl.message('Massage', name: 'massage', desc: '', args: []);
  }

  /// `Create Ticket`
  String get create_ticket {
    return Intl.message(
      'Create Ticket',
      name: 'create_ticket',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Seller Profile`
  String get seller_profile {
    return Intl.message(
      'Seller Profile',
      name: 'seller_profile',
      desc: '',
      args: [],
    );
  }

  /// `Store Information`
  String get store_info {
    return Intl.message(
      'Store Information',
      name: 'store_info',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw`
  String get withdraw {
    return Intl.message('Withdraw', name: 'withdraw', desc: '', args: []);
  }

  /// `Subscription Plan`
  String get subscription_plan {
    return Intl.message(
      'Subscription Plan',
      name: 'subscription_plan',
      desc: '',
      args: [],
    );
  }

  /// `Account Settlement`
  String get account_settlement {
    return Intl.message(
      'Account Settlement',
      name: 'account_settlement',
      desc: '',
      args: [],
    );
  }

  /// `Ticket`
  String get ticket {
    return Intl.message('Ticket', name: 'ticket', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Currency`
  String get currency {
    return Intl.message('Currency', name: 'currency', desc: '', args: []);
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Username`
  String get user_name {
    return Intl.message('Username', name: 'user_name', desc: '', args: []);
  }

  /// `Phone`
  String get phone {
    return Intl.message('Phone', name: 'phone', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `State`
  String get state {
    return Intl.message('State', name: 'state', desc: '', args: []);
  }

  /// `Zip Code`
  String get zip_code {
    return Intl.message('Zip Code', name: 'zip_code', desc: '', args: []);
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Shop Logo`
  String get shop_logo {
    return Intl.message('Shop Logo', name: 'shop_logo', desc: '', args: []);
  }

  /// `Site Logo`
  String get site_logo {
    return Intl.message('Site Logo', name: 'site_logo', desc: '', args: []);
  }

  /// `Site Logo Icon`
  String get site_logo_icon {
    return Intl.message(
      'Site Logo Icon',
      name: 'site_logo_icon',
      desc: '',
      args: [],
    );
  }

  /// `Feature Image`
  String get feature_image {
    return Intl.message(
      'Feature Image',
      name: 'feature_image',
      desc: '',
      args: [],
    );
  }

  /// `Store Name`
  String get store_name {
    return Intl.message('Store Name', name: 'store_name', desc: '', args: []);
  }

  /// `Whatsapp Order`
  String get whatsapp_order {
    return Intl.message(
      'Whatsapp Order',
      name: 'whatsapp_order',
      desc: '',
      args: [],
    );
  }

  /// `Whatsapp Number`
  String get whatsapp_number {
    return Intl.message(
      'Whatsapp Number',
      name: 'whatsapp_number',
      desc: '',
      args: [],
    );
  }

  /// `Short Details`
  String get short_details {
    return Intl.message(
      'Short Details',
      name: 'short_details',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Withdraw Now`
  String get withdraw_now {
    return Intl.message(
      'Withdraw Now',
      name: 'withdraw_now',
      desc: '',
      args: [],
    );
  }

  /// `All Withdraw List`
  String get all_withdraw {
    return Intl.message(
      'All Withdraw List',
      name: 'all_withdraw',
      desc: '',
      args: [],
    );
  }

  /// `To withdraw your balance, click the 'Withdraw Now' button below`
  String get withdraw_title {
    return Intl.message(
      'To withdraw your balance, click the \'Withdraw Now\' button below',
      name: 'withdraw_title',
      desc: '',
      args: [],
    );
  }

  /// `Receivable`
  String get receivable {
    return Intl.message('Receivable', name: 'receivable', desc: '', args: []);
  }

  /// `Withdraw Method`
  String get withdraw_method {
    return Intl.message(
      'Withdraw Method',
      name: 'withdraw_method',
      desc: '',
      args: [],
    );
  }

  /// `All Withdraw Method`
  String get all_withdraw_method {
    return Intl.message(
      'All Withdraw Method',
      name: 'all_withdraw_method',
      desc: '',
      args: [],
    );
  }

  /// `To get withdrawal information, first select a withdrawal method from the list below.`
  String get withdraw_method_title {
    return Intl.message(
      'To get withdrawal information, first select a withdrawal method from the list below.',
      name: 'withdraw_method_title',
      desc: '',
      args: [],
    );
  }

  /// `Subscription`
  String get subscription {
    return Intl.message(
      'Subscription',
      name: 'subscription',
      desc: '',
      args: [],
    );
  }

  /// `Plan Update`
  String get plan_update {
    return Intl.message('Plan Update', name: 'plan_update', desc: '', args: []);
  }

  /// `Plan`
  String get plan {
    return Intl.message('Plan', name: 'plan', desc: '', args: []);
  }

  /// `Subscription History`
  String get subscription_history {
    return Intl.message(
      'Subscription History',
      name: 'subscription_history',
      desc: '',
      args: [],
    );
  }

  /// `Total Product`
  String get total_product {
    return Intl.message(
      'Total Product',
      name: 'total_product',
      desc: '',
      args: [],
    );
  }

  /// `Expire Date`
  String get expire_date {
    return Intl.message('Expire Date', name: 'expire_date', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `Renew`
  String get renew {
    return Intl.message('Renew', name: 'renew', desc: '', args: []);
  }

  /// `Total Balance`
  String get total_balance {
    return Intl.message(
      'Total Balance',
      name: 'total_balance',
      desc: '',
      args: [],
    );
  }

  /// `Search by date`
  String get search_by_date {
    return Intl.message(
      'Search by date',
      name: 'search_by_date',
      desc: '',
      args: [],
    );
  }

  /// `Search by TRX ID`
  String get search_by_trx_id {
    return Intl.message(
      'Search by TRX ID',
      name: 'search_by_trx_id',
      desc: '',
      args: [],
    );
  }

  /// `Post Balance`
  String get post_balance {
    return Intl.message(
      'Post Balance',
      name: 'post_balance',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
  }

  /// `Selected Language`
  String get selected_language {
    return Intl.message(
      'Selected Language',
      name: 'selected_language',
      desc: '',
      args: [],
    );
  }

  /// `Selected Currency`
  String get selected_currency {
    return Intl.message(
      'Selected Currency',
      name: 'selected_currency',
      desc: '',
      args: [],
    );
  }

  /// `All Currency`
  String get all_currency {
    return Intl.message(
      'All Currency',
      name: 'all_currency',
      desc: '',
      args: [],
    );
  }

  /// `ALl Language`
  String get all_language {
    return Intl.message(
      'ALl Language',
      name: 'all_language',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get change_password {
    return Intl.message(
      'Change Password',
      name: 'change_password',
      desc: '',
      args: [],
    );
  }

  /// `Total Withdraw`
  String get total_withdraw {
    return Intl.message(
      'Total Withdraw',
      name: 'total_withdraw',
      desc: '',
      args: [],
    );
  }

  /// `Physical Product`
  String get physical_product {
    return Intl.message(
      'Physical Product',
      name: 'physical_product',
      desc: '',
      args: [],
    );
  }

  /// `Digital Product`
  String get digital_product {
    return Intl.message(
      'Digital Product',
      name: 'digital_product',
      desc: '',
      args: [],
    );
  }

  /// `Total Order`
  String get total_order {
    return Intl.message('Total Order', name: 'total_order', desc: '', args: []);
  }

  /// `Delivered Order`
  String get delivered_order {
    return Intl.message(
      'Delivered Order',
      name: 'delivered_order',
      desc: '',
      args: [],
    );
  }

  /// `Shipped Orders`
  String get shipped_order {
    return Intl.message(
      'Shipped Orders',
      name: 'shipped_order',
      desc: '',
      args: [],
    );
  }

  /// `Canceled Orders`
  String get canceled_order {
    return Intl.message(
      'Canceled Orders',
      name: 'canceled_order',
      desc: '',
      args: [],
    );
  }

  /// `Total Ticket`
  String get total_ticket {
    return Intl.message(
      'Total Ticket',
      name: 'total_ticket',
      desc: '',
      args: [],
    );
  }

  /// `Support Ticket`
  String get support_ticket {
    return Intl.message(
      'Support Ticket',
      name: 'support_ticket',
      desc: '',
      args: [],
    );
  }

  /// `SUPPORT TICKET CREATE`
  String get support_ticket_create {
    return Intl.message(
      'SUPPORT TICKET CREATE',
      name: 'support_ticket_create',
      desc: '',
      args: [],
    );
  }

  /// `Subject`
  String get subject {
    return Intl.message('Subject', name: 'subject', desc: '', args: []);
  }

  /// `Enter Massage`
  String get enter_massage {
    return Intl.message(
      'Enter Massage',
      name: 'enter_massage',
      desc: '',
      args: [],
    );
  }

  /// `Priority`
  String get priority {
    return Intl.message('Priority', name: 'priority', desc: '', args: []);
  }

  /// `Select Priority`
  String get select_priority {
    return Intl.message(
      'Select Priority',
      name: 'select_priority',
      desc: '',
      args: [],
    );
  }

  /// `Select File`
  String get select_file {
    return Intl.message('Select File', name: 'select_file', desc: '', args: []);
  }

  /// `Select`
  String get select {
    return Intl.message('Select', name: 'select', desc: '', args: []);
  }

  /// `Cancel Rate`
  String get cancel_rate {
    return Intl.message('Cancel Rate', name: 'cancel_rate', desc: '', args: []);
  }

  /// `Delivery Rate`
  String get delivery_rate {
    return Intl.message(
      'Delivery Rate',
      name: 'delivery_rate',
      desc: '',
      args: [],
    );
  }

  /// `Physical Order Rate`
  String get physical_order_rate {
    return Intl.message(
      'Physical Order Rate',
      name: 'physical_order_rate',
      desc: '',
      args: [],
    );
  }

  /// `Digital Order Rate`
  String get digital_order_rate {
    return Intl.message(
      'Digital Order Rate',
      name: 'digital_order_rate',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Please Sign in to continue`
  String get please_sign_in {
    return Intl.message(
      'Please Sign in to continue',
      name: 'please_sign_in',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgot_password {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Create an Account`
  String get create_an_account {
    return Intl.message(
      'Create an Account',
      name: 'create_an_account',
      desc: '',
      args: [],
    );
  }

  /// `Do not have account`
  String get do_not_have_account {
    return Intl.message(
      'Do not have account',
      name: 'do_not_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get reset_password {
    return Intl.message(
      'Reset Password',
      name: 'reset_password',
      desc: '',
      args: [],
    );
  }

  /// `Regain Access, Reset Your Password Now`
  String get regain_access {
    return Intl.message(
      'Regain Access, Reset Your Password Now',
      name: 'regain_access',
      desc: '',
      args: [],
    );
  }

  /// `Enter Gmail Account`
  String get enter_gmail_account {
    return Intl.message(
      'Enter Gmail Account',
      name: 'enter_gmail_account',
      desc: '',
      args: [],
    );
  }

  /// `Verify Mail`
  String get verify_mail {
    return Intl.message('Verify Mail', name: 'verify_mail', desc: '', args: []);
  }

  /// `Enter OTP`
  String get enter_otp {
    return Intl.message('Enter OTP', name: 'enter_otp', desc: '', args: []);
  }

  /// `Verify`
  String get verify {
    return Intl.message('Verify', name: 'verify', desc: '', args: []);
  }

  /// `Create Account`
  String get create_account {
    return Intl.message(
      'Create Account',
      name: 'create_account',
      desc: '',
      args: [],
    );
  }

  /// `Please fill the input here`
  String get please_fill_the_input {
    return Intl.message(
      'Please fill the input here',
      name: 'please_fill_the_input',
      desc: '',
      args: [],
    );
  }

  /// `Enter Username`
  String get enter_user_name {
    return Intl.message(
      'Enter Username',
      name: 'enter_user_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter Email`
  String get enter_email {
    return Intl.message('Enter Email', name: 'enter_email', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Enter Password`
  String get enter_password {
    return Intl.message(
      'Enter Password',
      name: 'enter_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get sign_up {
    return Intl.message('Sign Up', name: 'sign_up', desc: '', args: []);
  }

  /// `Already have an account?`
  String get already_have_account {
    return Intl.message(
      'Already have an account?',
      name: 'already_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Search via name`
  String get search_via_name {
    return Intl.message(
      'Search via name',
      name: 'search_via_name',
      desc: '',
      args: [],
    );
  }

  /// `Note`
  String get note {
    return Intl.message('Note', name: 'note', desc: '', args: []);
  }

  /// `Product Title`
  String get product_title {
    return Intl.message(
      'Product Title',
      name: 'product_title',
      desc: '',
      args: [],
    );
  }

  /// `Method`
  String get method {
    return Intl.message('Method', name: 'method', desc: '', args: []);
  }

  /// `Enter Product Title`
  String get enter_product_title {
    return Intl.message(
      'Enter Product Title',
      name: 'enter_product_title',
      desc: '',
      args: [],
    );
  }

  /// `Product Basic Information`
  String get product_basic_info {
    return Intl.message(
      'Product Basic Information',
      name: 'product_basic_info',
      desc: '',
      args: [],
    );
  }

  /// `Add Basic Information`
  String get add_basic_info {
    return Intl.message(
      'Add Basic Information',
      name: 'add_basic_info',
      desc: '',
      args: [],
    );
  }

  /// `Regular Price`
  String get regular_price {
    return Intl.message(
      'Regular Price',
      name: 'regular_price',
      desc: '',
      args: [],
    );
  }

  /// `Product Price`
  String get product_price {
    return Intl.message(
      'Product Price',
      name: 'product_price',
      desc: '',
      args: [],
    );
  }

  /// `Discount Percentage(%)`
  String get discount_percentage {
    return Intl.message(
      'Discount Percentage(%)',
      name: 'discount_percentage',
      desc: '',
      args: [],
    );
  }

  /// `Purchase Quantity (Min)`
  String get purchase_quantity_min {
    return Intl.message(
      'Purchase Quantity (Min)',
      name: 'purchase_quantity_min',
      desc: '',
      args: [],
    );
  }

  /// `Min Qty should be more then 0`
  String get min_qty_should_be {
    return Intl.message(
      'Min Qty should be more then 0',
      name: 'min_qty_should_be',
      desc: '',
      args: [],
    );
  }

  /// `Purchase Quantity (Max)`
  String get purchase_quantity_max {
    return Intl.message(
      'Purchase Quantity (Max)',
      name: 'purchase_quantity_max',
      desc: '',
      args: [],
    );
  }

  /// `Max Qty unlimited number`
  String get max_qty_unlimited {
    return Intl.message(
      'Max Qty unlimited number',
      name: 'max_qty_unlimited',
      desc: '',
      args: [],
    );
  }

  /// `Short Description`
  String get short_description {
    return Intl.message(
      'Short Description',
      name: 'short_description',
      desc: '',
      args: [],
    );
  }

  /// `Product Description`
  String get product_description {
    return Intl.message(
      'Product Description',
      name: 'product_description',
      desc: '',
      args: [],
    );
  }

  /// `Product Gallery`
  String get product_gallery {
    return Intl.message(
      'Product Gallery',
      name: 'product_gallery',
      desc: '',
      args: [],
    );
  }

  /// `Thumbnail Image`
  String get thumbnail_image {
    return Intl.message(
      'Thumbnail Image',
      name: 'thumbnail_image',
      desc: '',
      args: [],
    );
  }

  /// `Gallery Image`
  String get gallery_image {
    return Intl.message(
      'Gallery Image',
      name: 'gallery_image',
      desc: '',
      args: [],
    );
  }

  /// `Upload Your File`
  String get upload_your_file {
    return Intl.message(
      'Upload Your File',
      name: 'upload_your_file',
      desc: '',
      args: [],
    );
  }

  /// `Image Size Should be`
  String get image_size_should_be {
    return Intl.message(
      'Image Size Should be',
      name: 'image_size_should_be',
      desc: '',
      args: [],
    );
  }

  /// `Product Attribute`
  String get product_attribute {
    return Intl.message(
      'Product Attribute',
      name: 'product_attribute',
      desc: '',
      args: [],
    );
  }

  /// `Attribute`
  String get attribute {
    return Intl.message('Attribute', name: 'attribute', desc: '', args: []);
  }

  /// `Select Item`
  String get select_item {
    return Intl.message('Select Item', name: 'select_item', desc: '', args: []);
  }

  /// `Product Categories`
  String get product_categories {
    return Intl.message(
      'Product Categories',
      name: 'product_categories',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Sub Categories`
  String get sub_categories {
    return Intl.message(
      'Sub Categories',
      name: 'sub_categories',
      desc: '',
      args: [],
    );
  }

  /// `Add a Categories First`
  String get add_a_categories_first {
    return Intl.message(
      'Add a Categories First',
      name: 'add_a_categories_first',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message('Clear', name: 'clear', desc: '', args: []);
  }

  /// `Product Brand`
  String get product_brand {
    return Intl.message(
      'Product Brand',
      name: 'product_brand',
      desc: '',
      args: [],
    );
  }

  /// `Brand`
  String get brand {
    return Intl.message('Brand', name: 'brand', desc: '', args: []);
  }

  /// `Product Shipping`
  String get product_shipping {
    return Intl.message(
      'Product Shipping',
      name: 'product_shipping',
      desc: '',
      args: [],
    );
  }

  /// `Shipping Area/Zone/Country`
  String get shipping_area {
    return Intl.message(
      'Shipping Area/Zone/Country',
      name: 'shipping_area',
      desc: '',
      args: [],
    );
  }

  /// `Product Warranty Policy`
  String get product_warranty_policy {
    return Intl.message(
      'Product Warranty Policy',
      name: 'product_warranty_policy',
      desc: '',
      args: [],
    );
  }

  /// `Enter Warranty Policy`
  String get enter_warranty_policy {
    return Intl.message(
      'Enter Warranty Policy',
      name: 'enter_warranty_policy',
      desc: '',
      args: [],
    );
  }

  /// `Add Warranty Policy of Product`
  String get add_warranty_policy {
    return Intl.message(
      'Add Warranty Policy of Product',
      name: 'add_warranty_policy',
      desc: '',
      args: [],
    );
  }

  /// `Meta Data`
  String get meta_data {
    return Intl.message('Meta Data', name: 'meta_data', desc: '', args: []);
  }

  /// `Meta Title`
  String get meta_title {
    return Intl.message('Meta Title', name: 'meta_title', desc: '', args: []);
  }

  /// `Title`
  String get title {
    return Intl.message('Title', name: 'title', desc: '', args: []);
  }

  /// `Type Keywords`
  String get type_keywords {
    return Intl.message(
      'Type Keywords',
      name: 'type_keywords',
      desc: '',
      args: [],
    );
  }

  /// `Meta Description`
  String get meta_description {
    return Intl.message(
      'Meta Description',
      name: 'meta_description',
      desc: '',
      args: [],
    );
  }

  /// `Add Physical Product`
  String get add_physical_product {
    return Intl.message(
      'Add Physical Product',
      name: 'add_physical_product',
      desc: '',
      args: [],
    );
  }

  /// `Add Digital Product`
  String get add_digital_product {
    return Intl.message(
      'Add Digital Product',
      name: 'add_digital_product',
      desc: '',
      args: [],
    );
  }

  /// `Enter Product Description`
  String get enter_product_description {
    return Intl.message(
      'Enter Product Description',
      name: 'enter_product_description',
      desc: '',
      args: [],
    );
  }

  /// `Product Stock`
  String get product_stock {
    return Intl.message(
      'Product Stock',
      name: 'product_stock',
      desc: '',
      args: [],
    );
  }

  /// `Add New Attribute`
  String get add_new_attribute {
    return Intl.message(
      'Add New Attribute',
      name: 'add_new_attribute',
      desc: '',
      args: [],
    );
  }

  /// `Attribute Name`
  String get attribute_name {
    return Intl.message(
      'Attribute Name',
      name: 'attribute_name',
      desc: '',
      args: [],
    );
  }

  /// `Attribute Price`
  String get attribute_price {
    return Intl.message(
      'Attribute Price',
      name: 'attribute_price',
      desc: '',
      args: [],
    );
  }

  /// `Update Product`
  String get update_product {
    return Intl.message(
      'Update Product',
      name: 'update_product',
      desc: '',
      args: [],
    );
  }

  /// `Product Details`
  String get product_details {
    return Intl.message(
      'Product Details',
      name: 'product_details',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Placed order`
  String get placed_order {
    return Intl.message(
      'Placed order',
      name: 'placed_order',
      desc: '',
      args: [],
    );
  }

  /// `Digital Product Attribute List`
  String get digital_product_attribute_list {
    return Intl.message(
      'Digital Product Attribute List',
      name: 'digital_product_attribute_list',
      desc: '',
      args: [],
    );
  }

  /// `Add Attribute`
  String get add_attribute {
    return Intl.message(
      'Add Attribute',
      name: 'add_attribute',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Price`
  String get price {
    return Intl.message('Price', name: 'price', desc: '', args: []);
  }

  /// `Enter Attribute name`
  String get enter_attribute_name {
    return Intl.message(
      'Enter Attribute name',
      name: 'enter_attribute_name',
      desc: '',
      args: [],
    );
  }

  /// `Action`
  String get action {
    return Intl.message('Action', name: 'action', desc: '', args: []);
  }

  /// `Enter Attribute Price`
  String get enter_attribute_price {
    return Intl.message(
      'Enter Attribute Price',
      name: 'enter_attribute_price',
      desc: '',
      args: [],
    );
  }

  /// `Enter Short Description`
  String get enter_short_description {
    return Intl.message(
      'Enter Short Description',
      name: 'enter_short_description',
      desc: '',
      args: [],
    );
  }

  /// `Search via order id, customer name, email`
  String get search_via_order_id_customer_name {
    return Intl.message(
      'Search via order id, customer name, email',
      name: 'search_via_order_id_customer_name',
      desc: '',
      args: [],
    );
  }

  /// `Customer Information`
  String get customer_info {
    return Intl.message(
      'Customer Information',
      name: 'customer_info',
      desc: '',
      args: [],
    );
  }

  /// `Order Placement`
  String get order_placement {
    return Intl.message(
      'Order Placement',
      name: 'order_placement',
      desc: '',
      args: [],
    );
  }

  /// `Order Details`
  String get order_details {
    return Intl.message(
      'Order Details',
      name: 'order_details',
      desc: '',
      args: [],
    );
  }

  /// `Street name`
  String get street_name {
    return Intl.message('Street name', name: 'street_name', desc: '', args: []);
  }

  /// `Payment Method`
  String get payment_method {
    return Intl.message(
      'Payment Method',
      name: 'payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Payment Status`
  String get payment_status {
    return Intl.message(
      'Payment Status',
      name: 'payment_status',
      desc: '',
      args: [],
    );
  }

  /// `Sub Total:`
  String get sub_total {
    return Intl.message('Sub Total:', name: 'sub_total', desc: '', args: []);
  }

  /// `Shipping Charge`
  String get shipping_charge {
    return Intl.message(
      'Shipping Charge',
      name: 'shipping_charge',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `Download Invoice`
  String get download_invoice {
    return Intl.message(
      'Download Invoice',
      name: 'download_invoice',
      desc: '',
      args: [],
    );
  }

  /// `Payment Note`
  String get payment_note {
    return Intl.message(
      'Payment Note',
      name: 'payment_note',
      desc: '',
      args: [],
    );
  }

  /// `Delivery Note`
  String get delivery_note {
    return Intl.message(
      'Delivery Note',
      name: 'delivery_note',
      desc: '',
      args: [],
    );
  }

  /// `Delivery Status`
  String get delivery_status {
    return Intl.message(
      'Delivery Status',
      name: 'delivery_status',
      desc: '',
      args: [],
    );
  }

  /// `Write Short Note`
  String get write_short_note {
    return Intl.message(
      'Write Short Note',
      name: 'write_short_note',
      desc: '',
      args: [],
    );
  }

  /// `Upload Product`
  String get upload_product {
    return Intl.message(
      'Upload Product',
      name: 'upload_product',
      desc: '',
      args: [],
    );
  }

  /// `Quantity`
  String get quantity {
    return Intl.message('Quantity', name: 'quantity', desc: '', args: []);
  }

  /// `No Categories Found`
  String get no_categories_found {
    return Intl.message(
      'No Categories Found',
      name: 'no_categories_found',
      desc: '',
      args: [],
    );
  }

  /// `No Sub Categories Found`
  String get no_sub_categories_found {
    return Intl.message(
      'No Sub Categories Found',
      name: 'no_sub_categories_found',
      desc: '',
      args: [],
    );
  }

  /// `No Brand Found`
  String get no_brand_found {
    return Intl.message(
      'No Brand Found',
      name: 'no_brand_found',
      desc: '',
      args: [],
    );
  }

  /// `No Shipping Delivery Provider Found`
  String get no_shipping_delivery_provider_found {
    return Intl.message(
      'No Shipping Delivery Provider Found',
      name: 'no_shipping_delivery_provider_found',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Update Digital Product`
  String get update_digital_product {
    return Intl.message(
      'Update Digital Product',
      name: 'update_digital_product',
      desc: '',
      args: [],
    );
  }

  /// `Meta Keywords`
  String get meta_keyword {
    return Intl.message(
      'Meta Keywords',
      name: 'meta_keyword',
      desc: '',
      args: [],
    );
  }

  /// `Enter meta title`
  String get enter_meta_title {
    return Intl.message(
      'Enter meta title',
      name: 'enter_meta_title',
      desc: '',
      args: [],
    );
  }

  /// `You do not have any product subscription. Subscribe to add product.`
  String get do_not_have_any_subscription {
    return Intl.message(
      'You do not have any product subscription. Subscribe to add product.',
      name: 'do_not_have_any_subscription',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe Now`
  String get subscribe_now {
    return Intl.message(
      'Subscribe Now',
      name: 'subscribe_now',
      desc: '',
      args: [],
    );
  }

  /// `Order`
  String get order {
    return Intl.message('Order', name: 'order', desc: '', args: []);
  }

  /// `Order ID Copied`
  String get order_id_copied {
    return Intl.message(
      'Order ID Copied',
      name: 'order_id_copied',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number Copied`
  String get phone_number_copied {
    return Intl.message(
      'Phone Number Copied',
      name: 'phone_number_copied',
      desc: '',
      args: [],
    );
  }

  /// `Ship and Bill to`
  String get ship_and_bill_to {
    return Intl.message(
      'Ship and Bill to',
      name: 'ship_and_bill_to',
      desc: '',
      args: [],
    );
  }

  /// `Customer Name`
  String get customer_name {
    return Intl.message(
      'Customer Name',
      name: 'customer_name',
      desc: '',
      args: [],
    );
  }

  /// `Please Select Status First`
  String get please_select_status_first {
    return Intl.message(
      'Please Select Status First',
      name: 'please_select_status_first',
      desc: '',
      args: [],
    );
  }

  /// `Stock`
  String get stock {
    return Intl.message('Stock', name: 'stock', desc: '', args: []);
  }

  /// `Out Of Stock`
  String get out_of_stock {
    return Intl.message(
      'Out Of Stock',
      name: 'out_of_stock',
      desc: '',
      args: [],
    );
  }

  /// `This product is currently out of stock`
  String get this_product_out_of_stock {
    return Intl.message(
      'This product is currently out of stock',
      name: 'this_product_out_of_stock',
      desc: '',
      args: [],
    );
  }

  /// `Edit Stock`
  String get edit_stock {
    return Intl.message('Edit Stock', name: 'edit_stock', desc: '', args: []);
  }

  /// `Restore`
  String get restore {
    return Intl.message('Restore', name: 'restore', desc: '', args: []);
  }

  /// `Restore this product?`
  String get restore_this_product {
    return Intl.message(
      'Restore this product?',
      name: 'restore_this_product',
      desc: '',
      args: [],
    );
  }

  /// `You are permanently deleting this product.\n Are you sure?`
  String get you_are_permanently_deleting_product {
    return Intl.message(
      'You are permanently deleting this product.\n Are you sure?',
      name: 'you_are_permanently_deleting_product',
      desc: '',
      args: [],
    );
  }

  /// `Really want to delete this product?`
  String get really_want_to_delete_this_product {
    return Intl.message(
      'Really want to delete this product?',
      name: 'really_want_to_delete_this_product',
      desc: '',
      args: [],
    );
  }

  /// `Really want to delete this Attribute?`
  String get really_want_to_delete_this_attribute {
    return Intl.message(
      'Really want to delete this Attribute?',
      name: 'really_want_to_delete_this_attribute',
      desc: '',
      args: [],
    );
  }

  /// `Enter Subject`
  String get enter_subject {
    return Intl.message(
      'Enter Subject',
      name: 'enter_subject',
      desc: '',
      args: [],
    );
  }

  /// `Write Massage`
  String get write_massage {
    return Intl.message(
      'Write Massage',
      name: 'write_massage',
      desc: '',
      args: [],
    );
  }

  /// `This ticket is closed`
  String get this_ticket_is_closed {
    return Intl.message(
      'This ticket is closed',
      name: 'this_ticket_is_closed',
      desc: '',
      args: [],
    );
  }

  /// `Enter Your Name`
  String get enter_your_name {
    return Intl.message(
      'Enter Your Name',
      name: 'enter_your_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get enter_phone_number {
    return Intl.message(
      'Enter your phone number',
      name: 'enter_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Enter Address`
  String get enter_address {
    return Intl.message(
      'Enter Address',
      name: 'enter_address',
      desc: '',
      args: [],
    );
  }

  /// `Enter City`
  String get enter_city {
    return Intl.message('Enter City', name: 'enter_city', desc: '', args: []);
  }

  /// `Enter State`
  String get enter_state {
    return Intl.message('Enter State', name: 'enter_state', desc: '', args: []);
  }

  /// `Enter Zip Code`
  String get enter_zip_code {
    return Intl.message(
      'Enter Zip Code',
      name: 'enter_zip_code',
      desc: '',
      args: [],
    );
  }

  /// `Shop Phone`
  String get shop_phone {
    return Intl.message('Shop Phone', name: 'shop_phone', desc: '', args: []);
  }

  /// `Shop Email`
  String get shop_email {
    return Intl.message('Shop Email', name: 'shop_email', desc: '', args: []);
  }

  /// `Shop Short Description`
  String get shop_short_des {
    return Intl.message(
      'Shop Short Description',
      name: 'shop_short_des',
      desc: '',
      args: [],
    );
  }

  /// `Shop Address`
  String get shop_address {
    return Intl.message(
      'Shop Address',
      name: 'shop_address',
      desc: '',
      args: [],
    );
  }

  /// `The number that you want to receive whatsapp order message (enter number with your country code)`
  String get whatsapp_tooltip {
    return Intl.message(
      'The number that you want to receive whatsapp order message (enter number with your country code)',
      name: 'whatsapp_tooltip',
      desc: '',
      args: [],
    );
  }

  /// `Method Details`
  String get method_details {
    return Intl.message(
      'Method Details',
      name: 'method_details',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw Limit`
  String get withdraw_limit {
    return Intl.message(
      'Withdraw Limit',
      name: 'withdraw_limit',
      desc: '',
      args: [],
    );
  }

  /// `Charge`
  String get charge {
    return Intl.message('Charge', name: 'charge', desc: '', args: []);
  }

  /// `Processing Time`
  String get processing_time {
    return Intl.message(
      'Processing Time',
      name: 'processing_time',
      desc: '',
      args: [],
    );
  }

  /// `Enter Amount`
  String get enter_amount {
    return Intl.message(
      'Enter Amount',
      name: 'enter_amount',
      desc: '',
      args: [],
    );
  }

  /// `Amount is too low`
  String get amount_is_too_low {
    return Intl.message(
      'Amount is too low',
      name: 'amount_is_too_low',
      desc: '',
      args: [],
    );
  }

  /// `Amount exceeds max limit`
  String get amount_exceeds_max_limit {
    return Intl.message(
      'Amount exceeds max limit',
      name: 'amount_exceeds_max_limit',
      desc: '',
      args: [],
    );
  }

  /// `Duration`
  String get duration {
    return Intl.message('Duration', name: 'duration', desc: '', args: []);
  }

  /// `Subscribe`
  String get subscribe {
    return Intl.message('Subscribe', name: 'subscribe', desc: '', args: []);
  }

  /// `Sign In`
  String get sign_in {
    return Intl.message('Sign In', name: 'sign_in', desc: '', args: []);
  }

  /// `New Password`
  String get new_password {
    return Intl.message(
      'New Password',
      name: 'new_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter New Password`
  String get enter_new_password {
    return Intl.message(
      'Enter New Password',
      name: 'enter_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter Confirm Password`
  String get enter_confirm_password {
    return Intl.message(
      'Enter Confirm Password',
      name: 'enter_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Upgrade`
  String get upgrade {
    return Intl.message('Upgrade', name: 'upgrade', desc: '', args: []);
  }

  /// `Are you sure you want to`
  String get are_you_want_to {
    return Intl.message(
      'Are you sure you want to',
      name: 'are_you_want_to',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw Information`
  String get withdraw_Info {
    return Intl.message(
      'Withdraw Information',
      name: 'withdraw_Info',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get view_all {
    return Intl.message('View All', name: 'view_all', desc: '', args: []);
  }

  /// `Item`
  String get item {
    return Intl.message('Item', name: 'item', desc: '', args: []);
  }

  /// `or`
  String get or {
    return Intl.message('or', name: 'or', desc: '', args: []);
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Exit`
  String get exit {
    return Intl.message('Exit', name: 'exit', desc: '', args: []);
  }

  /// `Previous`
  String get previous {
    return Intl.message('Previous', name: 'previous', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Are you sure ?`
  String get areYouSure {
    return Intl.message(
      'Are you sure ?',
      name: 'areYouSure',
      desc: '',
      args: [],
    );
  }

  /// `Required`
  String get required {
    return Intl.message('Required', name: 'required', desc: '', args: []);
  }

  /// `Add Custom Data`
  String get addCustomData {
    return Intl.message(
      'Add Custom Data',
      name: 'addCustomData',
      desc: '',
      args: [],
    );
  }

  /// `Added`
  String get added {
    return Intl.message('Added', name: 'added', desc: '', args: []);
  }

  /// `Field name{data}`
  String fieldName(Object data) {
    return Intl.message(
      'Field name$data',
      name: 'fieldName',
      desc: '',
      args: [data],
    );
  }

  /// `Field label{data}`
  String fieldLabel(Object data) {
    return Intl.message(
      'Field label$data',
      name: 'fieldLabel',
      desc: '',
      args: [data],
    );
  }

  /// `Field type{data}`
  String fieldType(Object data) {
    return Intl.message(
      'Field type$data',
      name: 'fieldType',
      desc: '',
      args: [data],
    );
  }

  /// `Required field{data}`
  String requiredField(Object data) {
    return Intl.message(
      'Required field$data',
      name: 'requiredField',
      desc: '',
      args: [data],
    );
  }

  /// `Field options{data}`
  String field_options(Object data) {
    return Intl.message(
      'Field options$data',
      name: 'field_options',
      desc: '',
      args: [data],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get currentPassword {
    return Intl.message(
      'Current Password',
      name: 'currentPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordNotMatch {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Campaign`
  String get campaign {
    return Intl.message('Campaign', name: 'campaign', desc: '', args: []);
  }

  /// `Deposit Method`
  String get depositMethod {
    return Intl.message(
      'Deposit Method',
      name: 'depositMethod',
      desc: '',
      args: [],
    );
  }

  /// `KYC Logs`
  String get kycLogs {
    return Intl.message('KYC Logs', name: 'kycLogs', desc: '', args: []);
  }

  /// `KYC Details`
  String get kycDetails {
    return Intl.message('KYC Details', name: 'kycDetails', desc: '', args: []);
  }

  /// `Go to Home`
  String get goToHome {
    return Intl.message('Go to Home', name: 'goToHome', desc: '', args: []);
  }

  /// `KYC VERIFICATION`
  String get kycVerification {
    return Intl.message(
      'KYC VERIFICATION',
      name: 'kycVerification',
      desc: '',
      args: [],
    );
  }

  /// `Please apply for KYC verification`
  String get kycVerificationMsg {
    return Intl.message(
      'Please apply for KYC verification',
      name: 'kycVerificationMsg',
      desc: '',
      args: [],
    );
  }

  /// `View KYC Logs`
  String get viewKycLogs {
    return Intl.message(
      'View KYC Logs',
      name: 'viewKycLogs',
      desc: '',
      args: [],
    );
  }

  /// `Chat`
  String get chat {
    return Intl.message('Chat', name: 'chat', desc: '', args: []);
  }

  /// `Not Required`
  String get notRequired {
    return Intl.message(
      'Not Required',
      name: 'notRequired',
      desc: '',
      args: [],
    );
  }

  /// `Attribute Value`
  String get attributeValue {
    return Intl.message(
      'Attribute Value',
      name: 'attributeValue',
      desc: '',
      args: [],
    );
  }

  /// `Attribute Values`
  String get attributeValues {
    return Intl.message(
      'Attribute Values',
      name: 'attributeValues',
      desc: '',
      args: [],
    );
  }

  /// `Add Value`
  String get addValue {
    return Intl.message('Add Value', name: 'addValue', desc: '', args: []);
  }

  /// `Add new`
  String get addNew {
    return Intl.message('Add new', name: 'addNew', desc: '', args: []);
  }

  /// `Attribute Name`
  String get attributeName {
    return Intl.message(
      'Attribute Name',
      name: 'attributeName',
      desc: '',
      args: [],
    );
  }

  /// `Enter attribute name`
  String get enterAttributeName {
    return Intl.message(
      'Enter attribute name',
      name: 'enterAttributeName',
      desc: '',
      args: [],
    );
  }

  /// `Enter attribute price`
  String get enterAttributePrice {
    return Intl.message(
      'Enter attribute price',
      name: 'enterAttributePrice',
      desc: '',
      args: [],
    );
  }

  /// `Inactive`
  String get inactive {
    return Intl.message('Inactive', name: 'inactive', desc: '', args: []);
  }

  /// `Active`
  String get active {
    return Intl.message('Active', name: 'active', desc: '', args: []);
  }

  /// `Update Attribute`
  String get updateAttribute {
    return Intl.message(
      'Update Attribute',
      name: 'updateAttribute',
      desc: '',
      args: [],
    );
  }

  /// `Add Attribute`
  String get addAttribute {
    return Intl.message(
      'Add Attribute',
      name: 'addAttribute',
      desc: '',
      args: [],
    );
  }

  /// `Tax information`
  String get taxInformation {
    return Intl.message(
      'Tax information',
      name: 'taxInformation',
      desc: '',
      args: [],
    );
  }

  /// `Copy`
  String get copy {
    return Intl.message('Copy', name: 'copy', desc: '', args: []);
  }

  /// `Share`
  String get share {
    return Intl.message('Share', name: 'share', desc: '', args: []);
  }

  /// `Withdraw Request`
  String get withdrawRequest {
    return Intl.message(
      'Withdraw Request',
      name: 'withdrawRequest',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong while requesting withdraw`
  String get requestWithdrawErr {
    return Intl.message(
      'Something went wrong while requesting withdraw',
      name: 'requestWithdrawErr',
      desc: '',
      args: [],
    );
  }

  /// `WITHDRAW PREVIEW`
  String get withdrawPreview {
    return Intl.message(
      'WITHDRAW PREVIEW',
      name: 'withdrawPreview',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw Method`
  String get withdrawMethod {
    return Intl.message(
      'Withdraw Method',
      name: 'withdrawMethod',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw Amount`
  String get withdrawAmount {
    return Intl.message(
      'Withdraw Amount',
      name: 'withdrawAmount',
      desc: '',
      args: [],
    );
  }

  /// `Conversion rate`
  String get conversionRate {
    return Intl.message(
      'Conversion rate',
      name: 'conversionRate',
      desc: '',
      args: [],
    );
  }

  /// `Final Amount`
  String get finalAmount {
    return Intl.message(
      'Final Amount',
      name: 'finalAmount',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Product`
  String get product {
    return Intl.message('Product', name: 'product', desc: '', args: []);
  }

  /// `Verify KYC`
  String get verifyKyc {
    return Intl.message('Verify KYC', name: 'verifyKyc', desc: '', args: []);
  }

  /// `Subscribe Now`
  String get subscribeNow {
    return Intl.message(
      'Subscribe Now',
      name: 'subscribeNow',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe to add product`
  String get subscribeToAddProduct {
    return Intl.message(
      'Subscribe to add product',
      name: 'subscribeToAddProduct',
      desc: '',
      args: [],
    );
  }

  /// `Create Ticket`
  String get createTicket {
    return Intl.message(
      'Create Ticket',
      name: 'createTicket',
      desc: '',
      args: [],
    );
  }

  /// `Your shop is not active`
  String get yourShopIsNotActive {
    return Intl.message(
      'Your shop is not active',
      name: 'yourShopIsNotActive',
      desc: '',
      args: [],
    );
  }

  /// `Please contact your admin`
  String get contactAdmin {
    return Intl.message(
      'Please contact your admin',
      name: 'contactAdmin',
      desc: '',
      args: [],
    );
  }

  /// `Your shop is banned`
  String get yourShopIsBanned {
    return Intl.message(
      'Your shop is banned',
      name: 'yourShopIsBanned',
      desc: '',
      args: [],
    );
  }

  /// `Delete my account`
  String get delete_account {
    return Intl.message(
      'Delete my account',
      name: 'delete_account',
      desc: '',
      args: [],
    );
  }

  /// `Delete your account?`
  String get delete_account_title {
    return Intl.message(
      'Delete your account?',
      name: 'delete_account_title',
      desc: '',
      args: [],
    );
  }

  /// `Your seller account and your contact details will be deleted, your store and products will be taken off El Bazar and you will not be able to sign in again. Past orders and payments stay in the records. This cannot be undone.`
  String get delete_account_body {
    return Intl.message(
      'Your seller account and your contact details will be deleted, your store and products will be taken off El Bazar and you will not be able to sign in again. Past orders and payments stay in the records. This cannot be undone.',
      name: 'delete_account_body',
      desc: '',
      args: [],
    );
  }

  /// `Delete permanently`
  String get delete_account_confirm {
    return Intl.message(
      'Delete permanently',
      name: 'delete_account_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Privacy policy`
  String get privacy_policy {
    return Intl.message(
      'Privacy policy',
      name: 'privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Please fill the tax information properly`
  String get fill_tax_properly {
    return Intl.message(
      'Please fill the tax information properly',
      name: 'fill_tax_properly',
      desc: '',
      args: [],
    );
  }

  /// `Category is required`
  String get category_required {
    return Intl.message(
      'Category is required',
      name: 'category_required',
      desc: '',
      args: [],
    );
  }

  /// `Attributes are required`
  String get attributes_required {
    return Intl.message(
      'Attributes are required',
      name: 'attributes_required',
      desc: '',
      args: [],
    );
  }

  /// `Point`
  String get point_label {
    return Intl.message('Point', name: 'point_label', desc: '', args: []);
  }

  /// `Weight`
  String get weight_label {
    return Intl.message('Weight', name: 'weight_label', desc: '', args: []);
  }

  /// `Weight in kg`
  String get weight_in_kg {
    return Intl.message(
      'Weight in kg',
      name: 'weight_in_kg',
      desc: '',
      args: [],
    );
  }

  /// `Shipping fee`
  String get shipping_fee {
    return Intl.message(
      'Shipping fee',
      name: 'shipping_fee',
      desc: '',
      args: [],
    );
  }

  /// `Flat shipping fee`
  String get flat_shipping_fee {
    return Intl.message(
      'Flat shipping fee',
      name: 'flat_shipping_fee',
      desc: '',
      args: [],
    );
  }

  /// `Multiply shipping fee`
  String get multiply_shipping_fee {
    return Intl.message(
      'Multiply shipping fee',
      name: 'multiply_shipping_fee',
      desc: '',
      args: [],
    );
  }

  /// `Shipping fee multiplier`
  String get shipping_fee_multiplier {
    return Intl.message(
      'Shipping fee multiplier',
      name: 'shipping_fee_multiplier',
      desc: '',
      args: [],
    );
  }

  /// `Multiply shipping fee by quantity`
  String get multiply_by_quantity {
    return Intl.message(
      'Multiply shipping fee by quantity',
      name: 'multiply_by_quantity',
      desc: '',
      args: [],
    );
  }

  /// `Do not multiply`
  String get do_not_multiply {
    return Intl.message(
      'Do not multiply',
      name: 'do_not_multiply',
      desc: '',
      args: [],
    );
  }

  /// `Slug`
  String get slug_label {
    return Intl.message('Slug', name: 'slug_label', desc: '', args: []);
  }

  /// `Tax configuration`
  String get tax_configuration {
    return Intl.message(
      'Tax configuration',
      name: 'tax_configuration',
      desc: '',
      args: [],
    );
  }

  /// `Custom data`
  String get custom_data {
    return Intl.message('Custom data', name: 'custom_data', desc: '', args: []);
  }

  /// `Field name`
  String get field_name {
    return Intl.message('Field name', name: 'field_name', desc: '', args: []);
  }

  /// `Field label`
  String get field_label {
    return Intl.message('Field label', name: 'field_label', desc: '', args: []);
  }

  /// `Field type`
  String get field_type {
    return Intl.message('Field type', name: 'field_type', desc: '', args: []);
  }

  /// `Required field`
  String get is_required_field {
    return Intl.message(
      'Required field',
      name: 'is_required_field',
      desc: '',
      args: [],
    );
  }

  /// `Selectable options`
  String get selectable_options {
    return Intl.message(
      'Selectable options',
      name: 'selectable_options',
      desc: '',
      args: [],
    );
  }

  /// `Comma separated options`
  String get comma_separated_options {
    return Intl.message(
      'Comma separated options',
      name: 'comma_separated_options',
      desc: '',
      args: [],
    );
  }

  /// `Select`
  String get select_prefix {
    return Intl.message('Select', name: 'select_prefix', desc: '', args: []);
  }

  /// `Type`
  String get type_label {
    return Intl.message('Type', name: 'type_label', desc: '', args: []);
  }

  /// `Flat`
  String get flat_label {
    return Intl.message('Flat', name: 'flat_label', desc: '', args: []);
  }

  /// `Percentage`
  String get percentage_label {
    return Intl.message(
      'Percentage',
      name: 'percentage_label',
      desc: '',
      args: [],
    );
  }

  /// `Login successful`
  String get login_success {
    return Intl.message(
      'Login successful',
      name: 'login_success',
      desc: '',
      args: [],
    );
  }

  /// `Registration successful`
  String get register_success {
    return Intl.message(
      'Registration successful',
      name: 'register_success',
      desc: '',
      args: [],
    );
  }

  /// `OFF`
  String get off_label {
    return Intl.message('OFF', name: 'off_label', desc: '', args: []);
  }

  /// `Write a message first`
  String get message_required {
    return Intl.message(
      'Write a message first',
      name: 'message_required',
      desc: '',
      args: [],
    );
  }

  /// `NEW`
  String get new_label {
    return Intl.message('NEW', name: 'new_label', desc: '', args: []);
  }

  /// `Write something...`
  String get write_something {
    return Intl.message(
      'Write something...',
      name: 'write_something',
      desc: '',
      args: [],
    );
  }

  /// `Customer`
  String get customer_label {
    return Intl.message('Customer', name: 'customer_label', desc: '', args: []);
  }

  /// `Admin`
  String get admin_label {
    return Intl.message('Admin', name: 'admin_label', desc: '', args: []);
  }

  /// `Order overview`
  String get order_overview {
    return Intl.message(
      'Order overview',
      name: 'order_overview',
      desc: '',
      args: [],
    );
  }

  /// `Physical`
  String get physical_label {
    return Intl.message('Physical', name: 'physical_label', desc: '', args: []);
  }

  /// `Digital`
  String get digital_label {
    return Intl.message('Digital', name: 'digital_label', desc: '', args: []);
  }

  /// `Please select a payment method`
  String get select_payment_first {
    return Intl.message(
      'Please select a payment method',
      name: 'select_payment_first',
      desc: '',
      args: [],
    );
  }

  /// `Select payment method`
  String get select_payment_method_hint {
    return Intl.message(
      'Select payment method',
      name: 'select_payment_method_hint',
      desc: '',
      args: [],
    );
  }

  /// `Rate`
  String get rate_label {
    return Intl.message('Rate', name: 'rate_label', desc: '', args: []);
  }

  /// `Deposit amount`
  String get deposit_amount {
    return Intl.message(
      'Deposit amount',
      name: 'deposit_amount',
      desc: '',
      args: [],
    );
  }

  /// `Payment methods`
  String get payment_methods {
    return Intl.message(
      'Payment methods',
      name: 'payment_methods',
      desc: '',
      args: [],
    );
  }

  /// `Deposit history`
  String get deposit_history {
    return Intl.message(
      'Deposit history',
      name: 'deposit_history',
      desc: '',
      args: [],
    );
  }

  /// `Balance`
  String get balance_label {
    return Intl.message('Balance', name: 'balance_label', desc: '', args: []);
  }

  /// `Payable`
  String get payable_label {
    return Intl.message('Payable', name: 'payable_label', desc: '', args: []);
  }

  /// `Min`
  String get min_label {
    return Intl.message('Min', name: 'min_label', desc: '', args: []);
  }

  /// `Max`
  String get max_label {
    return Intl.message('Max', name: 'max_label', desc: '', args: []);
  }

  /// `Feedback`
  String get feedback_label {
    return Intl.message('Feedback', name: 'feedback_label', desc: '', args: []);
  }

  /// `Invoice saved in`
  String get invoice_saved_in {
    return Intl.message(
      'Invoice saved in',
      name: 'invoice_saved_in',
      desc: '',
      args: [],
    );
  }

  /// `Delivery information`
  String get delivery_information {
    return Intl.message(
      'Delivery information',
      name: 'delivery_information',
      desc: '',
      args: [],
    );
  }

  /// `Delivery man`
  String get delivery_man {
    return Intl.message(
      'Delivery man',
      name: 'delivery_man',
      desc: '',
      args: [],
    );
  }

  /// `Pickup location`
  String get pickup_location {
    return Intl.message(
      'Pickup location',
      name: 'pickup_location',
      desc: '',
      args: [],
    );
  }

  /// `Timeline`
  String get timeline {
    return Intl.message('Timeline', name: 'timeline', desc: '', args: []);
  }

  /// `Custom information`
  String get custom_information {
    return Intl.message(
      'Custom information',
      name: 'custom_information',
      desc: '',
      args: [],
    );
  }

  /// `Discount price`
  String get discount_price {
    return Intl.message(
      'Discount price',
      name: 'discount_price',
      desc: '',
      args: [],
    );
  }

  /// `Tax info`
  String get tax_info {
    return Intl.message('Tax info', name: 'tax_info', desc: '', args: []);
  }

  /// `Product options`
  String get product_options {
    return Intl.message(
      'Product options',
      name: 'product_options',
      desc: '',
      args: [],
    );
  }

  /// `Enter value name`
  String get enter_value_name {
    return Intl.message(
      'Enter value name',
      name: 'enter_value_name',
      desc: '',
      args: [],
    );
  }

  /// `Value`
  String get value_label {
    return Intl.message('Value', name: 'value_label', desc: '', args: []);
  }

  /// `Enter value`
  String get enter_value {
    return Intl.message('Enter value', name: 'enter_value', desc: '', args: []);
  }

  /// `File`
  String get file_label {
    return Intl.message('File', name: 'file_label', desc: '', args: []);
  }

  /// `Short description`
  String get sort_description {
    return Intl.message(
      'Short description',
      name: 'sort_description',
      desc: '',
      args: [],
    );
  }

  /// `Enter price`
  String get enter_price {
    return Intl.message('Enter price', name: 'enter_price', desc: '', args: []);
  }

  /// `Enter stock`
  String get enter_stock {
    return Intl.message('Enter stock', name: 'enter_stock', desc: '', args: []);
  }

  /// `Edit status`
  String get edit_status {
    return Intl.message('Edit status', name: 'edit_status', desc: '', args: []);
  }

  /// `No changes made`
  String get no_changes_made {
    return Intl.message(
      'No changes made',
      name: 'no_changes_made',
      desc: '',
      args: [],
    );
  }

  /// `Update status`
  String get update_status {
    return Intl.message(
      'Update status',
      name: 'update_status',
      desc: '',
      args: [],
    );
  }

  /// `Enter code`
  String get enter_code {
    return Intl.message('Enter code', name: 'enter_code', desc: '', args: []);
  }

  /// `Send`
  String get send_label {
    return Intl.message('Send', name: 'send_label', desc: '', args: []);
  }

  /// `Verify via login phone number`
  String get verify_via_phone {
    return Intl.message(
      'Verify via login phone number',
      name: 'verify_via_phone',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get something_went_wrong_msg {
    return Intl.message(
      'Something went wrong',
      name: 'something_went_wrong_msg',
      desc: '',
      args: [],
    );
  }

  /// `Your software is not installed yet`
  String get software_not_installed {
    return Intl.message(
      'Your software is not installed yet',
      name: 'software_not_installed',
      desc: '',
      args: [],
    );
  }

  /// `Server maintenance`
  String get server_maintenance {
    return Intl.message(
      'Server maintenance',
      name: 'server_maintenance',
      desc: '',
      args: [],
    );
  }

  /// `The server is under maintenance. Please try again later.`
  String get server_maintenance_msg {
    return Intl.message(
      'The server is under maintenance. Please try again later.',
      name: 'server_maintenance_msg',
      desc: '',
      args: [],
    );
  }

  /// `KYC verification needed`
  String get kyc_needed {
    return Intl.message(
      'KYC verification needed',
      name: 'kyc_needed',
      desc: '',
      args: [],
    );
  }

  /// `Your shop has no active subscription`
  String get no_active_subscription {
    return Intl.message(
      'Your shop has no active subscription',
      name: 'no_active_subscription',
      desc: '',
      args: [],
    );
  }

  /// `Seller panel is currently inactive`
  String get panel_inactive {
    return Intl.message(
      'Seller panel is currently inactive',
      name: 'panel_inactive',
      desc: '',
      args: [],
    );
  }

  /// `No image selected`
  String get no_image_selected {
    return Intl.message(
      'No image selected',
      name: 'no_image_selected',
      desc: '',
      args: [],
    );
  }

  /// `No file selected`
  String get no_file_selected {
    return Intl.message(
      'No file selected',
      name: 'no_file_selected',
      desc: '',
      args: [],
    );
  }

  /// `INVOICE`
  String get invoice_title {
    return Intl.message('INVOICE', name: 'invoice_title', desc: '', args: []);
  }

  /// `Rate`
  String get rate_col {
    return Intl.message('Rate', name: 'rate_col', desc: '', args: []);
  }

  /// `Shipping`
  String get shipping_label {
    return Intl.message('Shipping', name: 'shipping_label', desc: '', args: []);
  }

  /// `Name & contact`
  String get name_contact {
    return Intl.message(
      'Name & contact',
      name: 'name_contact',
      desc: '',
      args: [],
    );
  }

  /// `No item found`
  String get no_item_found {
    return Intl.message(
      'No item found',
      name: 'no_item_found',
      desc: '',
      args: [],
    );
  }

  /// `Me`
  String get me_label {
    return Intl.message('Me', name: 'me_label', desc: '', args: []);
  }

  /// `Server problem, please try again later`
  String get server_error {
    return Intl.message(
      'Server problem, please try again later',
      name: 'server_error',
      desc: '',
      args: [],
    );
  }

  /// `Points`
  String get point_hint {
    return Intl.message('Points', name: 'point_hint', desc: '', args: []);
  }

  /// `Update required`
  String get update_required_title {
    return Intl.message(
      'Update required',
      name: 'update_required_title',
      desc: '',
      args: [],
    );
  }

  /// `A new version of the app is available. Please update to keep using it.`
  String get update_required_message {
    return Intl.message(
      'A new version of the app is available. Please update to keep using it.',
      name: 'update_required_message',
      desc: '',
      args: [],
    );
  }

  /// `Update now`
  String get update_now {
    return Intl.message('Update now', name: 'update_now', desc: '', args: []);
  }

  /// `No more messages`
  String get no_more_messages {
    return Intl.message(
      'No more messages',
      name: 'no_more_messages',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get server_word_pending {
    return Intl.message(
      'Pending',
      name: 'server_word_pending',
      desc: '',
      args: [],
    );
  }

  /// `Expired`
  String get server_word_expired {
    return Intl.message(
      'Expired',
      name: 'server_word_expired',
      desc: '',
      args: [],
    );
  }

  /// `Requested`
  String get server_word_requested {
    return Intl.message(
      'Requested',
      name: 'server_word_requested',
      desc: '',
      args: [],
    );
  }

  /// `Published`
  String get server_word_published {
    return Intl.message(
      'Published',
      name: 'server_word_published',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled`
  String get server_word_cancelled {
    return Intl.message(
      'Cancelled',
      name: 'server_word_cancelled',
      desc: '',
      args: [],
    );
  }

  /// `Shipped`
  String get server_word_shipped {
    return Intl.message(
      'Shipped',
      name: 'server_word_shipped',
      desc: '',
      args: [],
    );
  }

  /// `Returned`
  String get server_word_returned {
    return Intl.message(
      'Returned',
      name: 'server_word_returned',
      desc: '',
      args: [],
    );
  }

  /// `Paid`
  String get server_word_paid {
    return Intl.message('Paid', name: 'server_word_paid', desc: '', args: []);
  }

  /// `Unpaid`
  String get server_word_unpaid {
    return Intl.message(
      'Unpaid',
      name: 'server_word_unpaid',
      desc: '',
      args: [],
    );
  }

  /// `Cash on delivery`
  String get server_word_cod {
    return Intl.message(
      'Cash on delivery',
      name: 'server_word_cod',
      desc: '',
      args: [],
    );
  }

  /// `No withdraw methods yet. Contact El Bazar through a support ticket.`
  String get no_withdraw_method {
    return Intl.message(
      'No withdraw methods yet. Contact El Bazar through a support ticket.',
      name: 'no_withdraw_method',
      desc: '',
      args: [],
    );
  }

  /// `At least 8 characters with a capital letter, a small letter, a number and a symbol like @`
  String get password_rule {
    return Intl.message(
      'At least 8 characters with a capital letter, a small letter, a number and a symbol like @',
      name: 'password_rule',
      desc: '',
      args: [],
    );
  }

  /// `No verification requests`
  String get no_kyc_logs {
    return Intl.message(
      'No verification requests',
      name: 'no_kyc_logs',
      desc: '',
      args: [],
    );
  }

  /// `When you send your verification details, their status shows here.`
  String get no_kyc_logs_body {
    return Intl.message(
      'When you send your verification details, their status shows here.',
      name: 'no_kyc_logs_body',
      desc: '',
      args: [],
    );
  }

  /// `Standard`
  String get standard_variant {
    return Intl.message(
      'Standard',
      name: 'standard_variant',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get server_word_approved {
    return Intl.message(
      'Approved',
      name: 'server_word_approved',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get server_word_rejected {
    return Intl.message(
      'Rejected',
      name: 'server_word_rejected',
      desc: '',
      args: [],
    );
  }

  /// `On hold`
  String get server_word_hold {
    return Intl.message(
      'On hold',
      name: 'server_word_hold',
      desc: '',
      args: [],
    );
  }

  /// `Accepted`
  String get server_word_accepted {
    return Intl.message(
      'Accepted',
      name: 'server_word_accepted',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get server_word_success {
    return Intl.message(
      'Success',
      name: 'server_word_success',
      desc: '',
      args: [],
    );
  }

  /// `Low`
  String get server_word_low {
    return Intl.message('Low', name: 'server_word_low', desc: '', args: []);
  }

  /// `Medium`
  String get server_word_medium {
    return Intl.message(
      'Medium',
      name: 'server_word_medium',
      desc: '',
      args: [],
    );
  }

  /// `High`
  String get server_word_high {
    return Intl.message('High', name: 'server_word_high', desc: '', args: []);
  }

  /// `Open`
  String get server_word_open {
    return Intl.message('Open', name: 'server_word_open', desc: '', args: []);
  }

  /// `Answered`
  String get server_word_answered {
    return Intl.message(
      'Answered',
      name: 'server_word_answered',
      desc: '',
      args: [],
    );
  }

  /// `Closed`
  String get server_word_closed {
    return Intl.message(
      'Closed',
      name: 'server_word_closed',
      desc: '',
      args: [],
    );
  }

  /// `days`
  String get day_unit {
    return Intl.message('days', name: 'day_unit', desc: '', args: []);
  }

  /// `hours`
  String get hour_unit {
    return Intl.message('hours', name: 'hour_unit', desc: '', args: []);
  }

  /// `Text`
  String get field_text {
    return Intl.message('Text', name: 'field_text', desc: '', args: []);
  }

  /// `Long text`
  String get field_textarea {
    return Intl.message(
      'Long text',
      name: 'field_textarea',
      desc: '',
      args: [],
    );
  }

  /// `Choices`
  String get field_select {
    return Intl.message('Choices', name: 'field_select', desc: '', args: []);
  }

  /// `Number`
  String get field_number {
    return Intl.message('Number', name: 'field_number', desc: '', args: []);
  }

  /// `Free plan`
  String get free_plan {
    return Intl.message('Free plan', name: 'free_plan', desc: '', args: []);
  }

  /// `Free`
  String get free_label {
    return Intl.message('Free', name: 'free_label', desc: '', args: []);
  }

  /// `Your plan`
  String get current_plan {
    return Intl.message('Your plan', name: 'current_plan', desc: '', args: []);
  }

  /// `Available plans`
  String get available_plans {
    return Intl.message(
      'Available plans',
      name: 'available_plans',
      desc: '',
      args: [],
    );
  }

  /// `products left to add`
  String get products_left {
    return Intl.message(
      'products left to add',
      name: 'products_left',
      desc: '',
      args: [],
    );
  }

  /// `days left`
  String get days_left {
    return Intl.message('days left', name: 'days_left', desc: '', args: []);
  }

  /// `Add up to {count} products`
  String plan_products_count(Object count) {
    return Intl.message(
      'Add up to $count products',
      name: 'plan_products_count',
      desc: '',
      args: [count],
    );
  }

  /// `Valid for {days} days`
  String plan_valid_for(Object days) {
    return Intl.message(
      'Valid for $days days',
      name: 'plan_valid_for',
      desc: '',
      args: [days],
    );
  }

  /// `No other plans yet. New plans will show up here.`
  String get no_other_plans {
    return Intl.message(
      'No other plans yet. New plans will show up here.',
      name: 'no_other_plans',
      desc: '',
      args: [],
    );
  }

  /// `Your request for {plan} is waiting for approval.`
  String plan_pending_note(Object plan) {
    return Intl.message(
      'Your request for $plan is waiting for approval.',
      name: 'plan_pending_note',
      desc: '',
      args: [plan],
    );
  }

  /// `Already used`
  String get plan_used_before {
    return Intl.message(
      'Already used',
      name: 'plan_used_before',
      desc: '',
      args: [],
    );
  }

  /// `{amount} will be taken from your balance.`
  String plan_cost_note(Object amount) {
    return Intl.message(
      '$amount will be taken from your balance.',
      name: 'plan_cost_note',
      desc: '',
      args: [amount],
    );
  }

  /// `Your balance is {balance}, not enough for this plan.`
  String plan_low_balance(Object balance) {
    return Intl.message(
      'Your balance is $balance, not enough for this plan.',
      name: 'plan_low_balance',
      desc: '',
      args: [balance],
    );
  }

  /// `Subscribe to {plan}?`
  String confirm_subscribe(Object plan) {
    return Intl.message(
      'Subscribe to $plan?',
      name: 'confirm_subscribe',
      desc: '',
      args: [plan],
    );
  }

  /// `Renew {plan}?`
  String confirm_renew(Object plan) {
    return Intl.message(
      'Renew $plan?',
      name: 'confirm_renew',
      desc: '',
      args: [plan],
    );
  }

  /// `Change to {plan}?`
  String confirm_upgrade(Object plan) {
    return Intl.message(
      'Change to $plan?',
      name: 'confirm_upgrade',
      desc: '',
      args: [plan],
    );
  }

  /// `The new plan starts once the admin approves it.`
  String get upgrade_needs_approval {
    return Intl.message(
      'The new plan starts once the admin approves it.',
      name: 'upgrade_needs_approval',
      desc: '',
      args: [],
    );
  }

  /// `You have used every product in your plan. Change plan to add more.`
  String get no_products_left {
    return Intl.message(
      'You have used every product in your plan. Change plan to add more.',
      name: 'no_products_left',
      desc: '',
      args: [],
    );
  }

  /// `Your shop is waiting for approval. The free plan starts by itself once it is approved.`
  String get shop_waiting_approval {
    return Intl.message(
      'Your shop is waiting for approval. The free plan starts by itself once it is approved.',
      name: 'shop_waiting_approval',
      desc: '',
      args: [],
    );
  }

  /// `Your plan has ended. Choose one to keep selling.`
  String get plan_expired_note {
    return Intl.message(
      'Your plan has ended. Choose one to keep selling.',
      name: 'plan_expired_note',
      desc: '',
      args: [],
    );
  }

  /// `No customer messages yet`
  String get chat_empty_title {
    return Intl.message(
      'No customer messages yet',
      name: 'chat_empty_title',
      desc: '',
      args: [],
    );
  }

  /// `When a customer writes to you, it shows up here.`
  String get chat_empty_body {
    return Intl.message(
      'When a customer writes to you, it shows up here.',
      name: 'chat_empty_body',
      desc: '',
      args: [],
    );
  }

  /// `No support requests`
  String get tickets_empty_title {
    return Intl.message(
      'No support requests',
      name: 'tickets_empty_title',
      desc: '',
      args: [],
    );
  }

  /// `Need help? Open a request and we will reply.`
  String get tickets_empty_body {
    return Intl.message(
      'Need help? Open a request and we will reply.',
      name: 'tickets_empty_body',
      desc: '',
      args: [],
    );
  }

  /// `Enter the product name`
  String get name_required {
    return Intl.message(
      'Enter the product name',
      name: 'name_required',
      desc: '',
      args: [],
    );
  }

  /// `Enter the price`
  String get price_required {
    return Intl.message(
      'Enter the price',
      name: 'price_required',
      desc: '',
      args: [],
    );
  }

  /// `Enter the maximum quantity`
  String get max_qty_required {
    return Intl.message(
      'Enter the maximum quantity',
      name: 'max_qty_required',
      desc: '',
      args: [],
    );
  }

  /// `Enter the minimum quantity`
  String get min_qty_required {
    return Intl.message(
      'Enter the minimum quantity',
      name: 'min_qty_required',
      desc: '',
      args: [],
    );
  }

  /// `Enter the shipping fee`
  String get shipping_fee_required {
    return Intl.message(
      'Enter the shipping fee',
      name: 'shipping_fee_required',
      desc: '',
      args: [],
    );
  }

  /// `Enter a short description`
  String get short_description_required {
    return Intl.message(
      'Enter a short description',
      name: 'short_description_required',
      desc: '',
      args: [],
    );
  }

  /// `Enter the description`
  String get description_required {
    return Intl.message(
      'Enter the description',
      name: 'description_required',
      desc: '',
      args: [],
    );
  }

  /// `Add the main image`
  String get featured_image_required {
    return Intl.message(
      'Add the main image',
      name: 'featured_image_required',
      desc: '',
      args: [],
    );
  }

  /// `Add at least one image`
  String get gallery_required {
    return Intl.message(
      'Add at least one image',
      name: 'gallery_required',
      desc: '',
      args: [],
    );
  }

  /// `Choose at least one attribute`
  String get attribute_needed {
    return Intl.message(
      'Choose at least one attribute',
      name: 'attribute_needed',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid number`
  String get enter_valid_number {
    return Intl.message(
      'Enter a valid number',
      name: 'enter_valid_number',
      desc: '',
      args: [],
    );
  }

  /// `The discount must be under 100%`
  String get discount_max {
    return Intl.message(
      'The discount must be under 100%',
      name: 'discount_max',
      desc: '',
      args: [],
    );
  }

  /// `The maximum must be at least the minimum`
  String get max_below_min {
    return Intl.message(
      'The maximum must be at least the minimum',
      name: 'max_below_min',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get loading_label {
    return Intl.message(
      'Loading...',
      name: 'loading_label',
      desc: '',
      args: [],
    );
  }

  /// `Invalid data`
  String get invalid_data {
    return Intl.message(
      'Invalid data',
      name: 'invalid_data',
      desc: '',
      args: [],
    );
  }

  /// `Page not found`
  String get not_found_title {
    return Intl.message(
      'Page not found',
      name: 'not_found_title',
      desc: '',
      args: [],
    );
  }

  /// `Downloading`
  String get downloading {
    return Intl.message('Downloading', name: 'downloading', desc: '', args: []);
  }

  /// `Download finished`
  String get download_finished {
    return Intl.message(
      'Download finished',
      name: 'download_finished',
      desc: '',
      args: [],
    );
  }

  /// `Download failed`
  String get download_error {
    return Intl.message(
      'Download failed',
      name: 'download_error',
      desc: '',
      args: [],
    );
  }

  /// `Open order`
  String get open_order {
    return Intl.message('Open order', name: 'open_order', desc: '', args: []);
  }

  /// `Reply`
  String get reply_label {
    return Intl.message('Reply', name: 'reply_label', desc: '', args: []);
  }

  /// `Show product`
  String get show_product {
    return Intl.message(
      'Show product',
      name: 'show_product',
      desc: '',
      args: [],
    );
  }

  /// `Deposit done`
  String get deposit_success {
    return Intl.message(
      'Deposit done',
      name: 'deposit_success',
      desc: '',
      args: [],
    );
  }

  /// `Deposit in progress`
  String get deposit_processing {
    return Intl.message(
      'Deposit in progress',
      name: 'deposit_processing',
      desc: '',
      args: [],
    );
  }

  /// `Deposit failed`
  String get deposit_failed {
    return Intl.message(
      'Deposit failed',
      name: 'deposit_failed',
      desc: '',
      args: [],
    );
  }

  /// `Your payment went through`
  String get payment_success_body {
    return Intl.message(
      'Your payment went through',
      name: 'payment_success_body',
      desc: '',
      args: [],
    );
  }

  /// `Please wait while we process your payment`
  String get payment_processing_body {
    return Intl.message(
      'Please wait while we process your payment',
      name: 'payment_processing_body',
      desc: '',
      args: [],
    );
  }

  /// `Payment failed, please try again`
  String get payment_failed_body {
    return Intl.message(
      'Payment failed, please try again',
      name: 'payment_failed_body',
      desc: '',
      args: [],
    );
  }

  /// `We sent you the code`
  String get done_code_sent {
    return Intl.message(
      'We sent you the code',
      name: 'done_code_sent',
      desc: '',
      args: [],
    );
  }

  /// `Password changed`
  String get done_password_changed {
    return Intl.message(
      'Password changed',
      name: 'done_password_changed',
      desc: '',
      args: [],
    );
  }

  /// `Image deleted`
  String get done_image_deleted {
    return Intl.message(
      'Image deleted',
      name: 'done_image_deleted',
      desc: '',
      args: [],
    );
  }

  /// `Product deleted`
  String get done_product_deleted {
    return Intl.message(
      'Product deleted',
      name: 'done_product_deleted',
      desc: '',
      args: [],
    );
  }

  /// `Product restored`
  String get done_product_restored {
    return Intl.message(
      'Product restored',
      name: 'done_product_restored',
      desc: '',
      args: [],
    );
  }

  /// `Signed out`
  String get done_logout {
    return Intl.message('Signed out', name: 'done_logout', desc: '', args: []);
  }

  /// `Account deleted`
  String get done_account_deleted {
    return Intl.message(
      'Account deleted',
      name: 'done_account_deleted',
      desc: '',
      args: [],
    );
  }

  /// `Plan renewed`
  String get done_plan_renewed {
    return Intl.message(
      'Plan renewed',
      name: 'done_plan_renewed',
      desc: '',
      args: [],
    );
  }

  /// `Subscribed`
  String get done_subscribed {
    return Intl.message(
      'Subscribed',
      name: 'done_subscribed',
      desc: '',
      args: [],
    );
  }

  /// `Plan change requested`
  String get done_plan_requested {
    return Intl.message(
      'Plan change requested',
      name: 'done_plan_requested',
      desc: '',
      args: [],
    );
  }

  /// `Up to {value}% off`
  String campaign_upto(Object value) {
    return Intl.message(
      'Up to $value% off',
      name: 'campaign_upto',
      desc: '',
      args: [value],
    );
  }

  /// `{value} off`
  String campaign_flat(Object value) {
    return Intl.message(
      '$value off',
      name: 'campaign_flat',
      desc: '',
      args: [value],
    );
  }

  /// `This payment method is not available`
  String get payment_method_unsupported {
    return Intl.message(
      'This payment method is not available',
      name: 'payment_method_unsupported',
      desc: '',
      args: [],
    );
  }

  /// `Attributes`
  String get attributes_label {
    return Intl.message(
      'Attributes',
      name: 'attributes_label',
      desc: '',
      args: [],
    );
  }

  /// `Report customer`
  String get report_customer {
    return Intl.message(
      'Report customer',
      name: 'report_customer',
      desc: '',
      args: [],
    );
  }

  /// `Block customer`
  String get block_customer {
    return Intl.message(
      'Block customer',
      name: 'block_customer',
      desc: '',
      args: [],
    );
  }

  /// `Unblock`
  String get unblock_customer {
    return Intl.message(
      'Unblock',
      name: 'unblock_customer',
      desc: '',
      args: [],
    );
  }

  /// `Block`
  String get block {
    return Intl.message('Block', name: 'block', desc: '', args: []);
  }

  /// `You and this customer won't be able to message each other. You can undo this from the same menu.`
  String get block_customer_body {
    return Intl.message(
      'You and this customer won\'t be able to message each other. You can undo this from the same menu.',
      name: 'block_customer_body',
      desc: '',
      args: [],
    );
  }

  /// `You blocked this customer. Unblock them from the menu above to send messages.`
  String get customer_blocked_note {
    return Intl.message(
      'You blocked this customer. Unblock them from the menu above to send messages.',
      name: 'customer_blocked_note',
      desc: '',
      args: [],
    );
  }

  /// `Offensive or inappropriate content`
  String get reason_offensive {
    return Intl.message(
      'Offensive or inappropriate content',
      name: 'reason_offensive',
      desc: '',
      args: [],
    );
  }

  /// `Harassment or threats`
  String get reason_harassment {
    return Intl.message(
      'Harassment or threats',
      name: 'reason_harassment',
      desc: '',
      args: [],
    );
  }

  /// `Spam`
  String get reason_spam {
    return Intl.message('Spam', name: 'reason_spam', desc: '', args: []);
  }

  /// `Fraud or misleading`
  String get reason_fraud {
    return Intl.message(
      'Fraud or misleading',
      name: 'reason_fraud',
      desc: '',
      args: [],
    );
  }

  /// `Something else`
  String get reason_other {
    return Intl.message(
      'Something else',
      name: 'reason_other',
      desc: '',
      args: [],
    );
  }

  /// `More details (optional)`
  String get report_details_hint {
    return Intl.message(
      'More details (optional)',
      name: 'report_details_hint',
      desc: '',
      args: [],
    );
  }

  /// `Send report`
  String get send_report {
    return Intl.message('Send report', name: 'send_report', desc: '', args: []);
  }

  /// `Links and store code`
  String get links_menu {
    return Intl.message(
      'Links and store code',
      name: 'links_menu',
      desc: '',
      args: [],
    );
  }

  /// `Links and numbers`
  String get links_title {
    return Intl.message(
      'Links and numbers',
      name: 'links_title',
      desc: '',
      args: [],
    );
  }

  /// `Add a link`
  String get links_add_link {
    return Intl.message(
      'Add a link',
      name: 'links_add_link',
      desc: '',
      args: [],
    );
  }

  /// `See the page as a shopper`
  String get links_see_page {
    return Intl.message(
      'See the page as a shopper',
      name: 'links_see_page',
      desc: '',
      args: [],
    );
  }

  /// `Contact numbers`
  String get links_numbers {
    return Intl.message(
      'Contact numbers',
      name: 'links_numbers',
      desc: '',
      args: [],
    );
  }

  /// `They show straight away on your store page.`
  String get links_numbers_note {
    return Intl.message(
      'They show straight away on your store page.',
      name: 'links_numbers_note',
      desc: '',
      args: [],
    );
  }

  /// `No numbers yet. Add one so shoppers can reach you.`
  String get links_no_numbers {
    return Intl.message(
      'No numbers yet. Add one so shoppers can reach you.',
      name: 'links_no_numbers',
      desc: '',
      args: [],
    );
  }

  /// `Add a number`
  String get links_add_number {
    return Intl.message(
      'Add a number',
      name: 'links_add_number',
      desc: '',
      args: [],
    );
  }

  /// `Pages and links`
  String get links_pages {
    return Intl.message(
      'Pages and links',
      name: 'links_pages',
      desc: '',
      args: [],
    );
  }

  /// `They show when a shopper opens your code.`
  String get links_pages_note {
    return Intl.message(
      'They show when a shopper opens your code.',
      name: 'links_pages_note',
      desc: '',
      args: [],
    );
  }

  /// `They show when a shopper opens your code. Drag to order them.`
  String get links_pages_note_drag {
    return Intl.message(
      'They show when a shopper opens your code. Drag to order them.',
      name: 'links_pages_note_drag',
      desc: '',
      args: [],
    );
  }

  /// `No links yet. Add your pages so people can follow you.`
  String get links_no_links {
    return Intl.message(
      'No links yet. Add your pages so people can follow you.',
      name: 'links_no_links',
      desc: '',
      args: [],
    );
  }

  /// `Store code`
  String get links_code_title {
    return Intl.message(
      'Store code',
      name: 'links_code_title',
      desc: '',
      args: [],
    );
  }

  /// `Your store code is ready`
  String get links_code_ready {
    return Intl.message(
      'Your store code is ready',
      name: 'links_code_ready',
      desc: '',
      args: [],
    );
  }

  /// `Show it, print it or send the link`
  String get links_code_ready_note {
    return Intl.message(
      'Show it, print it or send the link',
      name: 'links_code_ready_note',
      desc: '',
      args: [],
    );
  }

  /// `Write your store name first`
  String get links_code_no_name {
    return Intl.message(
      'Write your store name first',
      name: 'links_code_no_name',
      desc: '',
      args: [],
    );
  }

  /// `Your code will be ready after that`
  String get links_code_no_name_note {
    return Intl.message(
      'Your code will be ready after that',
      name: 'links_code_no_name_note',
      desc: '',
      args: [],
    );
  }

  /// `The code works after your store is approved.`
  String get links_code_wait {
    return Intl.message(
      'The code works after your store is approved.',
      name: 'links_code_wait',
      desc: '',
      args: [],
    );
  }

  /// `Move`
  String get links_move {
    return Intl.message('Move', name: 'links_move', desc: '', args: []);
  }

  /// `Show`
  String get links_shows {
    return Intl.message('Show', name: 'links_shows', desc: '', args: []);
  }

  /// `WhatsApp`
  String get links_whatsapp {
    return Intl.message('WhatsApp', name: 'links_whatsapp', desc: '', args: []);
  }

  /// `Calls`
  String get links_calls {
    return Intl.message('Calls', name: 'links_calls', desc: '', args: []);
  }

  /// `Both`
  String get links_both {
    return Intl.message('Both', name: 'links_both', desc: '', args: []);
  }

  /// `WhatsApp and calls`
  String get links_whatsapp_calls {
    return Intl.message(
      'WhatsApp and calls',
      name: 'links_whatsapp_calls',
      desc: '',
      args: [],
    );
  }

  /// `New number`
  String get links_new_number {
    return Intl.message(
      'New number',
      name: 'links_new_number',
      desc: '',
      args: [],
    );
  }

  /// `Edit the number`
  String get links_edit_number {
    return Intl.message(
      'Edit the number',
      name: 'links_edit_number',
      desc: '',
      args: [],
    );
  }

  /// `Number`
  String get links_number {
    return Intl.message('Number', name: 'links_number', desc: '', args: []);
  }

  /// `Write the number`
  String get links_number_empty {
    return Intl.message(
      'Write the number',
      name: 'links_number_empty',
      desc: '',
      args: [],
    );
  }

  /// `What is this number for?`
  String get links_number_for {
    return Intl.message(
      'What is this number for?',
      name: 'links_number_for',
      desc: '',
      args: [],
    );
  }

  /// `Example: Sales`
  String get links_number_for_hint {
    return Intl.message(
      'Example: Sales',
      name: 'links_number_for_hint',
      desc: '',
      args: [],
    );
  }

  /// `Shows on your store page`
  String get links_shows_on_page {
    return Intl.message(
      'Shows on your store page',
      name: 'links_shows_on_page',
      desc: '',
      args: [],
    );
  }

  /// `Save the number`
  String get links_save_number {
    return Intl.message(
      'Save the number',
      name: 'links_save_number',
      desc: '',
      args: [],
    );
  }

  /// `New link`
  String get links_new_link {
    return Intl.message('New link', name: 'links_new_link', desc: '', args: []);
  }

  /// `Edit the link`
  String get links_edit_link {
    return Intl.message(
      'Edit the link',
      name: 'links_edit_link',
      desc: '',
      args: [],
    );
  }

  /// `Save the link`
  String get links_save_link {
    return Intl.message(
      'Save the link',
      name: 'links_save_link',
      desc: '',
      args: [],
    );
  }

  /// `Delete the link`
  String get links_delete_link {
    return Intl.message(
      'Delete the link',
      name: 'links_delete_link',
      desc: '',
      args: [],
    );
  }

  /// `What is this link for?`
  String get links_what_for {
    return Intl.message(
      'What is this link for?',
      name: 'links_what_for',
      desc: '',
      args: [],
    );
  }

  /// `Your page link on {name}`
  String links_link_of(Object name) {
    return Intl.message(
      'Your page link on $name',
      name: 'links_link_of',
      desc: '',
      args: [name],
    );
  }

  /// `Site link`
  String get links_link_site {
    return Intl.message(
      'Site link',
      name: 'links_link_site',
      desc: '',
      args: [],
    );
  }

  /// `Open your page, choose share, and paste the link here.`
  String get links_link_note {
    return Intl.message(
      'Open your page, choose share, and paste the link here.',
      name: 'links_link_note',
      desc: '',
      args: [],
    );
  }

  /// `Paste the link`
  String get links_link_empty {
    return Intl.message(
      'Paste the link',
      name: 'links_link_empty',
      desc: '',
      args: [],
    );
  }

  /// `Write the email`
  String get links_email_empty {
    return Intl.message(
      'Write the email',
      name: 'links_email_empty',
      desc: '',
      args: [],
    );
  }

  /// `Name that shows`
  String get links_name {
    return Intl.message(
      'Name that shows',
      name: 'links_name',
      desc: '',
      args: [],
    );
  }

  /// `It will look like this`
  String get links_preview {
    return Intl.message(
      'It will look like this',
      name: 'links_preview',
      desc: '',
      args: [],
    );
  }

  /// `Delete {name}?`
  String links_delete_ask(Object name) {
    return Intl.message(
      'Delete $name?',
      name: 'links_delete_ask',
      desc: '',
      args: [name],
    );
  }

  /// `It will go from your store page too.`
  String get links_delete_note {
    return Intl.message(
      'It will go from your store page too.',
      name: 'links_delete_note',
      desc: '',
      args: [],
    );
  }

  /// `Scan the code and follow us everywhere`
  String get links_scan {
    return Intl.message(
      'Scan the code and follow us everywhere',
      name: 'links_scan',
      desc: '',
      args: [],
    );
  }

  /// `Copy`
  String get links_copy {
    return Intl.message('Copy', name: 'links_copy', desc: '', args: []);
  }

  /// `Link copied`
  String get links_copied {
    return Intl.message(
      'Link copied',
      name: 'links_copied',
      desc: '',
      args: [],
    );
  }

  /// `Save picture`
  String get links_save_picture {
    return Intl.message(
      'Save picture',
      name: 'links_save_picture',
      desc: '',
      args: [],
    );
  }

  /// `The picture is in your photos`
  String get links_picture_saved {
    return Intl.message(
      'The picture is in your photos',
      name: 'links_picture_saved',
      desc: '',
      args: [],
    );
  }

  /// `The picture was not saved. Allow the app to add photos, then try again.`
  String get links_picture_not_saved {
    return Intl.message(
      'The picture was not saved. Allow the app to add photos, then try again.',
      name: 'links_picture_not_saved',
      desc: '',
      args: [],
    );
  }

  /// `Print for shop`
  String get links_print {
    return Intl.message(
      'Print for shop',
      name: 'links_print',
      desc: '',
      args: [],
    );
  }

  /// `Share the page`
  String get links_share_page {
    return Intl.message(
      'Share the page',
      name: 'links_share_page',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<TR> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'az'),
      Locale.fromSubtags(languageCode: 'bn'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'hi'),
      Locale.fromSubtags(languageCode: 'id'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'ur'),
      Locale.fromSubtags(languageCode: 'vi'),
      Locale.fromSubtags(languageCode: 'zh'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<TR> load(Locale locale) => TR.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
