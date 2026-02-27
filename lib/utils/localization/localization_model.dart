import 'package:get/get.dart';

class LocalizationModel extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        // English language Strings
        'en_US': {
          // GetStarted
          'app_name': "Klozaa",
          'create_account_btn': "Create a new account",
          'sign_in': "Sign in",
          'privacy_policy': "Terms of use & privacy policy",

          // Bottom Navigation
          'home': 'Home',
          'manifest': 'Manifest',
          'earnings': 'Earnings',
          'profile': 'Profile',
          // UI Elements
          'app_title': 'Cruz',
          'on': 'On',
          'off': 'Off',
          'help': 'Help',
          'default_location': '1123 Black Avenue, jackson Street',

          // Error Messages
          'whatsapp_not_installed': 'WhatsApp is not installed on your device',
          'location_services_disabled': 'Location services are disabled',
          'location_permission_denied': 'Location permission denied',
          'location_permission_permanently_denied':
              'Location permissions are permanently denied',
          'failed_to_get_location': 'Failed to get location',

          // ride_history - haddi
          "appTitle": "Order History",
          "noTripsYet": "No Trips Yet",
          "bookFirstRide": "Book your first ride with us!",
          "tripDetails": "Trip Details",
          "tripId": "Trip ID: @id",
          "completed": "Completed",
          // ride history detail - haddi
          'rideDetailsTitle': 'Ride Details',
          'tripId': 'Trip ID: @id',
          'completed': 'Completed',
          'pickupLocation': 'Pickup Location',
          'dropoffLocation': 'Dropoff Location',
          'dateTime': 'Date & Time',
          'driverName': 'Driver Name',
          'distance': 'Distance',
          'miles': 'miles',
          'duration': 'Duration',
          'minutes': 'minutes',
          'paymentMethod': 'Payment Method',
          'cash': 'Cash',
          'card': 'Card',
          'vehicleType': 'Vehicle Type',
          'sedan': 'Sedan',
          'suv': 'SUV',
          'rating': 'Rating',
          'orderSummary': 'Order Summary',
          'subtotal': 'Subtotal',
          'deliveryFee': 'Delivery Fee',
          'total': 'Total',
          'goBack': 'Go Back',

          // Profile Screen
          'personal_information': 'Personal Information',
          'language': 'Language',
          'choose_language': 'Choose Language',
          'dark_theme': 'Dark Theme',
          'light_theme': 'Light Theme',
          'theme': 'Theme',
          'logout': 'Logout',
          'sure_to_logout': 'Are you sure you want to logout?',
          'rate_app': 'Rate App',
          'rate_our_app': 'Rate our app on the store',
          'faqs': 'FAQs',
          'get_help_and_support': 'Get help and support',
          'Contact_Us': 'Contact Us',
          'contact_us_des': 'Reach out to us for any help or support.',
          'confirm': 'Confirm',
          'cancel': 'Cancel',
          'edit_profile': 'Edit Profile',
          'my_account': 'My Account',
          'my_rides': 'Order History',
          'view_order_history': 'View your order history',
          'my_statistics': 'My Statistics',
          'view_your_performance': 'View your performance',
          'payment_methods': 'Payment Methods',
          'manage_payment_options': 'Manage your payment options',
          'app_preferences': 'App preferences and settings',
          'preferences': 'Preferences',

          // Settings Screen
          'general': 'General',
          'account': 'Account',
          'app_info': 'App Information',
          'version': 'Version',
          'switch_to_dark': 'Switch to dark theme',
          'switch_to_light': 'Switch to light theme',
          'logout_description': 'Sign out from your account',
          'change_theme': 'Change theme',

          // Manifest Screen
          'todays_summary': 'Today\'s Summary',
          'total_orders': 'Total Orders',
          'completed': 'Completed',
          'pending': 'Pending',
          'recent_orders': 'Recent Orders',
          'in_progress': 'In Progress',
          'order_number': 'Order #',
          'customer_name': 'Customer Name',
          'today_s_manifest': 'Today\'s Manifest',
          'no_items_found': 'No jobs found',
          'job': 'Job',
          'stops': 'stops',
          // ignore: equal_keys_in_map
          'total': 'Total',
          'cancelled': 'Cancelled',
          'add_job': 'Add Job',
          'feature_coming_soon': 'Feature coming soon',
          'priority': 'PRIORITY',
          'drag_to_reorder': 'Drag to reorder jobs',
          'tap_for_details': 'Tap for job details',

          // Manifest Job Reordering
          'reordering_jobs': 'Reordering Jobs',
          'updating_route': 'Updating route to reflect new job priority...',
          'updating_route_message': 'Recalculating route with new priority',
          'priority_updated': 'Priority Updated',
          'priority_job_message': "'s job is now top priority with green route",

          // Map Related
          'calculating_routes': 'Calculating routes...',
          'route_updated': 'Route updated',
          'route_error': 'Could not calculate route',
          'showing_priority_route': 'Showing priority route in green',
          'location_error': 'Location Error',
          'location_error_message':
              'Could not get your current location to update routes',
          'loading_map': 'Loading map...',
          'route_calculating': 'Calculating Route',
          'calculating_fastest_route': 'Finding the fastest route...',
          'route_ready': 'Route Ready',
          'route_calculation_complete': 'Route calculation complete',
          'error_calculating_route':
              'Could not calculate route. Please try again.',
          'map_zoom_in': 'Zoom In',
          'map_zoom_out': 'Zoom Out',
          'centered_on_pickup': 'Centered on Pickup',
          'showing_pickup_location': 'Showing pickup location',
          'center_on_pickup': 'Center on pickup location',

          // Earnings Screen
          'total_earnings': 'Total Earnings',
          'today': 'Today',
          'this_week': 'This Week',
          'this_month': 'This Month',
          'transaction_history': 'Transaction History',
          'order': 'Order',

          // Earning detail screen - haddi
          'transaction_details': 'Transaction Details',
          'order_id': 'Order ID',
          'amount': 'Amount',
          'date': 'Date',
          'status': 'Status',
          'failed_to_load_earnings': 'Failed to load earnings',
          'export_earnings': 'Export Earnings',
          'earnings_trend': 'Earnings Trend',
          'filter': 'Filter',
          'filter_transactions': 'Filter Transactions',
          'filter_applied': 'Filter Applied',
          'showing_today': 'Showing today\'s transactions',
          'showing_week': 'Showing this week\'s transactions',
          'showing_month': 'Showing this month\'s transactions',
          'custom_range': 'Custom Range',
          'custom_range_coming_soon': 'Custom range coming soon',
          'time_range': 'Time Range',
          'all': 'All',

          'select_date_range': 'Select Date Range',
          'filter_reset': 'Filters Reset',
          'filters_cleared': 'All filters have been cleared',
          'filters_applied': 'Filters applied successfully',
          'no_transactions_found': 'No transactions found',

          // Earning detail screen additions
          'copied': 'Copied',
          'order_id_copied': 'Order ID copied to clipboard',
          'payment_method': 'Payment Method',
          'credit_card': 'Credit Card',
          'notes': 'Notes',
          'delivered_on_time': 'Delivered on time',
          'delivery_location': 'Delivery Location',
          'view_order': 'View Order',
          'feature_coming_soon': 'Feature coming soon',
          'view_order_details': 'View Order Details',

          // Common UI Elements
          'loading': 'Loading',
          'no_data': 'No data available',
          'retry': 'Retry',
          'save': 'Save',
          'edit': 'Edit',
          'delete': 'Delete',
          'success': 'Success',
          'error': 'Error',

          // enter phone
          'enter_phone': 'Enter your phone number',
          "verify_phone": "We need to verify it's you to continue",
          "receive_text":
              "You'll receive a text message to verify your account.",
          "continue": "Continue",
          "yes": "Yes",
          "onAddressDelete": "Are you sure to delete this address?",

          // otp screen
          "enter_code": "Enter code",
          "verify_code": "We've sent a 6-digit verification code to ",
          "not_receive_code": "didn't receive a code? ",
          "resend": "Resend",

          // enter name and email screen
          "welcome_text": "Welcome to Lunchbox driver",
          "enter_info": "Please enter your details to create an account",
          "loginContinue": "Please enter your password to continue",
          "don'tHaveAccount": "Don't have an account",
          "signUp": "Sign up",
          "login": "Sign in",

          // enable location
          "current_location": "Current location",
          "allow_location": "Allow location services",
          "pickUp_location": "Enter pickup location",
          "enable_location":
              "To get your stuff moving as quickly as possible, we would like your current location. We only use it while you're using our app to provide you the best experience.",

          // profile
          'follower': 'Followers',
          'following': 'Following',
          'picked_up': 'Picked up',
          'ready_pickup': 'Ready to picked',
          'dropped_off': 'Dropped off',
          'accepted': 'Accepted',

          "authScreenText": "Get anything delivered instantly",

          // Google Map
          'location_not_detected': 'Location not detected',
          'enable_location_txt': 'Enable location',
          'could_not_get_route': 'Could not get route directions',
          'loading_route': 'Loading route...',
          'calculating_route': 'Calculating route...',
          'location_permissions_denied': 'Location permissions are denied.',
          'location_permissions_permanently_denied':
              'Location permissions are permanently denied. We cannot request permissions.',

          // Delivery
          "onTheWay": "Your package is on the way",
          "arrivedIn": "Arriving at pickup point in 2 minutes",
          "estTime": "Est. time",
          "deliveryStatus": "Delivery status",
          "onTheWayPickup": "On the way to pickup",
          "arrived": "Arrived",
          "readyToPick": "Ready to pick",
          "onTheWayDropOff": "On the way to drop off",
          "delivered": "Delivered",
          "arived_rest": "Arrived at restaurant",

          // Manifest Order Flow
          'arrived_at_restaurant': 'Arrived at Pickup',
          'arrived': 'Arrived',
          'done': 'Done',

          // General
          "safety": "Safety",
          "message": "Message",
          "addNewAddress": "Add new address",
          "personalInformation": "Personal information",
          "firstName": "First name",
          "lastName": "Last name",
          "email": "Email address",
          "phoneNumber": "Phone number",

          // offline
          "goOffline": "Offline",
          "goOnline": "Online",

          // Order Details Screen
          'order_details': 'Order Details',
          'customer': 'Customer',
          'estimated_time': 'Estimated Time',
          'distance': 'Distance',
          'items': 'Items',
          'units': 'units',
          'pickup_location': 'Pickup Location',
          'delivery_address': 'Delivery Address',
          'customer_address': 'Customer Address',
          'delivery_location': 'Delivery Location',
          'order_accepted': 'You have accepted this order',
          'ready_for_pickup': 'Ready for Pickup',
          'preparing': 'Preparing',
          'not_available': 'Not available',
          'miles': 'miles',
          'accept_order': 'Accept Order',

          // Order Details Screen additions (ensure these are present)
          'pickup_by': 'Pick up by',
          'includes_doordash_pay':
              'Includes DoorDash pay and Customer tips\n(Total may be higher)',
          'grocery_order': 'STORE ORDER',
          'pickup_at': 'Pickup at',
          'delivery_at': 'Delivery at',

          // Order confirmation dialogs
          'confirm_accept_order': 'Accept Order',
          'confirm_accept_order_message':
              'Are you sure you want to accept this order?',
          'confirm_decline_order': 'Decline Order',
          'confirm_decline_order_message':
              'Are you sure you want to decline this order?',
          'order_declined': 'Order declined',
          'decline': 'Decline',

          // exit confirmation dialog
          'confirm_exit': 'Confirm Exit',
          'confirm_exit_order_details':
              'Are you sure you want to leave? Any changes will be lost.',
          'exit': 'Exit',

          // Manifest Confirmation Sheet
          'confirm_items': 'Confirm Order',
          'verify_items_warning': 'Please verify all items are present. ',
          'item': 'Item',
          'quantity': 'Quantity',
          'go_back': 'Go Back',
          'confirm': 'Confirm',

          "serviceFee": "Service Fee",

          //forget password with password - hadi
          "forgot_password": "Forgot Password",
          "reset_instructions":
              "Enter the Password associated with your account to reset it.",
          "enter_email_or_phone": "Enter The password",
          "send_reset_link": "Change Password",
          "back_to_login": "Back to Login",

          "search_password": "Verify Phone Number",
          "enter_phone_to_search":
              "Enter the phone number to OTP in Phone number.",
          "search_by_phone_number": "Phone number",
          "search": "Send Link",

          // Additional Manifest Detail keys
          'location': 'Location',
          'fetching_location': 'Fetching Location',
          'please_wait_getting_your_location':
              'Please wait while we get your location...',
          'location_fallback': 'Location Fallback',
          'using_approximate_location': 'Using approximate location',
          'your_current_position': 'Your current position',
          'could_not_get_current_location': 'Could not get current location',

          ///Ethno Cart Hanan
          "signup": "Signup",
          "emailAddress": "Email address",
          "password": "Password",
          "enterAValidEmail": "Enter a valid email",
          "emailIsRequired": "Email is required",
          "forgotPassword": "Forgot Password?",
          "or": "or",
          "doesNotHaveAccount": "Does not have account?",
          "phoneNumber": "Phone number",
          "confirmPassword": "Confirm password",
          "alreadyHaveAccount": "Already have an account?",
          "allFieldsAreRequired": "All fields are required",
          "passwordIsRequired": "Password is required",
          "firstNameIsRequired": "First name is required",
          "lastNameIsRequired": "Last name is required",
          "phoneIsRequired": "Phone is required",
          "confirmPasswordIsRequired": "Confirm password is required",
          "passwordShouldBeMoreThan8Characters":
              "Password should be more than 8 characters",
          "passwordConfirmPasswordShouldBeSame": "Password should be same",
          'optVerification': 'OTP Verification',
          'optSend': 'We have send you a one time password on this ',
          'doNotReceiveCode': "Don't receive a code ? ",
          'sendOTP': 'Send OTP',
          "submit": "Submit",
          "pleaseAddOtp": "Please add otp",
          "pleaseAddCorrectOtp": "Please add correct otp",
          'additionalInformation': 'Additional Information',
          'pleaseUploadImage': 'Please upload Image',
          'correctDOB': 'Please Enter the correct DOB.',
          'pleaseAddYourAddress': 'Enter your address',
          'address': 'Address*',
          'state': 'State',
          'city': 'City*',
          'country': 'Country*',
          'zipCode': 'Zip Code*',
          "apt_po_box": "Apt #/P.O. Box (optional)",
          'pleaseAddYourDriverLicense': "Please add your Driver's License",
          'pleaseAddState': 'Please Add state',
          'pleaseAddCity': 'Please Add city',
          'pleaseAddCountry': 'Please Add country',
          'pleaseAddZipCode': 'Please Add zip code',
          'pleaseUploadDrivingLicense': ' Please add Driving License',
          'uploadFile': 'Upload File',
          'thisJobIsInProgress': 'This job is in progress',
          'frontSide': 'Front side',
          'backside': 'Back side',
          'next': 'Next',
          'pleaseAddFrontSideOfYourLicense':
              "Please add front side of your license",
          'pleaseAddBackSideOfYourLicense':
              "Please add back side of your license",
          "please_choose_one": "Please Choose One",
          "skip": "Skip",
          "vehicleInformation": "Vehicle information",
          "continue": "Continue",
          "vehicle_images": "Vehicle Images",
          "vehicle_registered_number": "Vehicle Registered Number",
          "vehicle_detail": "Vehicle Details",
          "add_images": "Add Images",
          "correct_registered_number":
              "Please enter the correct registered number of your vehicle.",
          "vehicle_number": "Vehicle Number",
          "clear_vehicle_images":
              "You will need to provide clear images of your vehicle from various angles and also a clear image of your vehicle's license plate.",
          "capturing_the_images":
              "*When capturing the images, it's important to ensure that they are clear, well-lit, and free from any obstructions.",
          "gallery": "Gallery",
          "camera": "Camera",
          "profile_in_review": "Profile is in review",
          "contact_to_admin": "Contact to Admin",
          "profile_in_review_to_verify_information":
              "Your profile is currently in a review process. Our team will verify the information you provided to ensure its authenticity and accuracy.",
          "order_detail": "Order details",
          "withdraw": "Withdraw",
          "settings": "Settings",
          "earning_history": "Earning History",
          "check_earning_history": "Check your earning history",
          "signup_driver_cta":
              "Turn your time into cash — sign up as a Driver today.",
          "welcome_driver_app": "Ready to roll? Welcome to the Driver App",
          "you_in_let_started": "You're in! Let's get started",
          "create_your_account": "Create your account",
          "welcome_back_login": "Welcome back — log in",
          "lets_verify_your_num": "Let’s verify your number — enter it below",
          "verify": "Verify",
          "first_legal_name": "Legal First Name",
          "middle_legal_name": "Legal Middle Name",
          "last_legal_name": "Legal Last Name",
          "add_dob": "Add DOB",
          "let_get_your_address_details": "Let’s get your address details",
          "let_us_know_how_to_deliver": "Let us know how you'll deliver",
          "select_vehicle_type": "Select Vehicle Type",
          "you_almost_there":
              "You're almost there — complete the final steps to start delivering",
          "your_profile_under_review": "Your profile is under review",
          "bank_account_info": "Bank Account Info",
          "first_delivery": "Let’s Go — First Delivery Awaits!",
          "hang_tight_reviewing":
              "Hang tight! We're just taking a little more time to review your profile.",
          "contact_admin": "Contact Admin",
          "set_up_your_payout":
              "Set up your payout method by adding your bank account.",
          "add_details": "Add Details",
          "all_set_up_first_delivery_awaits":
              "All set! Thanks for your patience — your first delivery awaits.",
          "lets_go": "Let's Go",
          "available_withdrawal": "Available Withdrawal",
          "tips": "Tips",
          "orders": "Orders",
          "image_is_required": "Image is required",
          "dob_required": "Date Of birth is required",
          "address_is_required": "Address is required",
          "city_is_required": "City is required",
          "country_is_required": "Country is required",
          "zipcode_is_required": "Zipcode is required",
          "select_vehicle_first": "Please Select vehicle First",
          "add_vehicle_images": "Please Add your Vehicle Images",
          "add_vehicle_number": "Please Add your Vehicle Number",
          "deleteAccount": "Delete account",
          "pickup_from": "Pickup from",
          "deliver_to": "Deliver to",
          "code_sent": "Code sent",
          "no_orders_available": "No orders available",
          "waiting_for_orders": "Waiting for Order",
          "go_online_to_receive_orders": "Go online to receive orders",
          "rest_order": "RESTAURANT ORDER",
          "verify_your_email": "Verify Your Email",
          "please_verify_email":
              "Please verify your email address to continue. We have sent a verification link to your email.",
          "update_your_email": "Update Your Email",
          "please_update_email":
              "Please enter your new email address to update your profile.",
          "please_enter_valid_email": "Please enter a valid email address",
          "failed_to_send_verification": "Failed to send verification email",
          "send_verification_email": "Send Verification Email",

          // Help Screen
          "how_can_we_help": "How can we help?",
          "how_can_we_help_des":
              "We're here to assist you with any questions or issues you may have.",
          "Help": "Help",
          "help_des": "Get instant support via WhatsApp",
          "faqs_help": "FAQs",
          "faqs_help_des": "Frequently asked questions",
          "terms_condition_help": "Terms & Conditions",
          "terms_condition_help_des": "Read our terms and conditions.",
          "privacy_policy_help": "Privacy Policy",
          "privacy_policy_help_des": "Read our privacy policy",
          "whatsapp_not_installed": "WhatsApp is not installed on your device",
          "lunchbox_help_message": "EthnoCart help",

          "includes_delivery_charges":
              "Includes Delivery Charges pay and Customer tips\n(Total May be higher)",
          "add_bank": "Add Bank",
          "bank_account_holder_name": "Account Holder Name",
          "bank_name": "Bank Name",
          "bank_account_number": "Account Number",
          "bank_routing_number": "Routing Number",
          "bank_account_holder_name_required":
              "Account Holder Name is Required",
          "bank_name_required": "Bank Name  is Required",
          "bank_account_number_required": "Account Number is Required",
          "bank_routing_number_required": "Routing Number is Required",
          "set_default": "Set default",
          "add": "Add",

          // Dashboard Screen
          'home': 'Home',
          'manifest': 'Manifest',
          'earnings': 'Earnings',
          'profile': 'Profile',
          'double_click_to_exit': 'Press back again to exit',

          // Notification Screen
          'notifications': 'Notifications',
          'today': 'Today',
          'yesterday': 'Yesterday',
          'package_ready': 'Package Ready',
          'package_sent_from': 'Package sent from',
          'driver_assigned': 'Driver Assigned',
          'driver_assigned_fr': 'Driver @name assigned to your package',
          'driver_reached': 'Driver Reached',
          'driver_reached_fr': 'Driver @name reached pickup location',
          'driver_en_route': 'Driver En Route',
          'driver_en_route_fr': 'Driver @name is on the way',
          'package_delivered': 'Package Delivered',
          'driver_dropped_off_fr': 'Driver @name dropped off your package',

          // French translations - Notification Screen
        },

// French language Strings
        'fr_FR': {
          'notifications_fr': 'Notifications',
          'today_fr': 'Aujourd\'hui',
          'yesterday_fr': 'Hier',
          'package_ready_fr': 'Colis prêt',
          'package_sent_from_fr': 'Colis envoyé de',
          'driver_assigned_fr': 'Livreur assigné',
          'driver_assigned_full_fr': 'Livreur @name assigné à votre colis',
          'driver_reached_fr': 'Livreur arrivé',
          'driver_reached_full_fr':
              'Livreur @name est arrivé au point de ramassage',
          'driver_en_route_fr': 'Livreur en route',
          'driver_en_route_full_fr': 'Livreur @name est en chemin',
          'package_delivered_fr': 'Colis livré',
          'driver_dropped_off_full_fr': 'Livreur @name a déposé votre colis',
          // Dashboard Screen
          'home': 'Accueil',
          'manifest': 'Manifeste',
          'earnings': 'Gains',
          'profile': 'Profil',
          'double_click_to_exit': 'Appuyez à nouveau pour quitter',

          // Profile Screen
          'personal_information': 'Informations personnelles',
          'language': 'Langue',
          'choose_language': 'Choisir la langue',
          'dark_theme': 'Thème sombre',
          'light_theme': 'Thème clair',
          'theme': 'Thème',
          'logout': 'Se déconnecter',
          'sure_to_logout': 'Êtes-vous sûr de vouloir vous déconnecter?',
          'rate_app': 'Évaluer l\'application',
          'faqs': 'FAQs',
          'confirm': 'Confirmer',
          'cancel': 'Annuler',
          'edit_profile': 'Modifier le profil',
          'my_account': 'Mon compte',
          'my_rides': 'Mes trajets',
          'view_order_history': 'Voir l\'historique des commandes',
          'my_statistics': 'Mes statistiques',
          'view_your_performance': 'Voir votre performance',
          'payment_methods': 'Méthodes de paiement',
          'manage_payment_options': 'Gérer vos options de paiement',
          'app_preferences': 'Préférences et paramètres de l\'application',
          'preferences': 'Préférences',

          // GetStarted
          'app_name': "Klozaa",
          'create_account_btn': "Créer un nouveau compte",
          'sign_in': "Se connecter",
          'privacy_policy':
              "Conditions d'utilisation et politique de confidentialité",

          // UI Elements
          'app_title': 'Ethnocart',
          'on': 'Activé',
          'off': 'Désactivé',
          'help': 'Aide',
          'default_location': '1123 Black Avenue, rue Jackson',

          // Error Messages
          'whatsapp_not_installed':
              'WhatsApp n\'est pas installé sur votre appareil',
          'location_services_disabled':
              'Les services de localisation sont désactivés',
          'location_permission_denied': 'Permission de localisation refusée',
          'location_permission_permanently_denied':
              'Les permissions de localisation sont définitivement refusées',
          'failed_to_get_location': 'Échec de la récupération de la position',

          // ride_history - haddi
          "appTitle": "Historique des trajets",
          "noTripsYet": "Aucun trajet pour le moment",
          "bookFirstRide": "Réservez votre premier trajet avec nous !",
          "tripDetails": "Détails du trajet",
          "tripId": "ID du trajet : @id",
          "completed": "Terminé",
          // ride detail history - haddi
          'rideDetailsTitle': 'Détails du trajet',
          'tripId': 'ID du trajet: @id',
          'completed': 'Terminé',
          'pickupLocation': 'Lieu de prise en charge',
          'dropoffLocation': 'Lieu de dépôt',
          'dateTime': 'Date et heure',
          'driverName': 'Nom du conducteur',
          'distance': 'Distance',
          'miles': 'miles',
          'duration': 'Durée',
          'minutes': 'minutes',
          'paymentMethod': 'Mode de paiement',
          'cash': 'Espèces',
          'card': 'Carte',
          'vehicleType': 'Type de véhicule',
          'sedan': 'Berline',
          'suv': 'SUV',
          'rating': 'Évaluation',
          'orderSummary': 'Récapitulatif de la commande',
          'subtotal': 'Sous-total',
          'deliveryFee': 'Frais de livraison',
          'total': 'Total',
          'goBack': 'Retour',

// Settings Screen
          'general': 'Général',
          'account': 'Compte',
          'app_info': 'Informations sur l\'application',
          'version': 'Version',
          'switch_to_dark': 'Passer au thème sombre',
          'switch_to_light': 'Passer au thème clair',
          'logout_description': 'Déconnexion de votre compte',
          'change_theme': 'Changer de thème',

// Manifest Screen
          'todays_summary': 'Résumé du jour',
          'total_orders': 'Total des commandes',
          'completed': 'Terminé',
          'pending': 'En attente',
          'recent_orders': 'Commandes récentes',
          'in_progress': 'En cours',
          'order_number': 'Commande n°',
          'customer_name': 'Nom du client',
          'today_s_manifest': 'Manifeste du jour',
          'no_items_found': 'Aucune tâche trouvée',
          'job': 'Tâche',
          'stops': 'arrêts',
          'total': 'Total',
          'cancelled': 'Annulé',
          'add_job': 'Ajouter une tâche',
          'feature_coming_soon': 'Fonctionnalité à venir',
          'priority': 'PRIORITÉ',
          'drag_to_reorder': 'Faites glisser pour réorganiser les tâches',
          'tap_for_details': 'Appuyez pour voir les détails',

          "serviceFee": "Service Fee",
          "includes_delivery_charges":
              "Includes Delivery Charges pay and Customer tips\n(Total May be higher)",

// Manifest Job Reordering
          'reordering_jobs': 'Réorganisation des tâches',
          'updating_route': 'Mise à jour de l\'itinéraire',
          'updating_route_message':
              'Recalcul de l\'itinéraire avec la nouvelle priorité',
          'priority_updated': 'Priorité mise à jour',
          'priority_job_message':
              ' est maintenant la tâche prioritaire avec un itinéraire vert',

// Map Related
          'calculating_routes': 'Calcul des itinéraires...',
          'route_updated': 'Itinéraire mis à jour',
          'route_error': 'Impossible de calculer l\'itinéraire',
          'showing_priority_route':
              'Affichage de l\'itinéraire prioritaire en vert',
          'location_error': 'Erreur de localisation',
          'location_error_message':
              'Impossible d\'obtenir votre position actuelle pour mettre à jour les itinéraires',
          'loading_map': 'Chargement de la carte...',
          'route_calculating': 'Calcul de l\'itinéraire',
          'calculating_fastest_route':
              'Recherche de l\'itinéraire le plus rapide...',
          'route_ready': 'Itinéraire prêt',
          'route_calculation_complete': 'Votre itinéraire est maintenant prêt',
          'error_calculating_route':
              'Impossible de calculer l\'itinéraire. Veuillez réessayer.',
          'map_zoom_in': 'Zoomer',
          'map_zoom_out': 'Dézoomer',
          'centered_on_pickup': 'Centré sur le ramassage',
          'showing_pickup_location': 'Affichage de l\'emplacement de ramassage',
          'center_on_pickup': 'Centrer sur l\'emplacement de ramassage',

// Earnings Screen
          'total_earnings': 'Gains totaux',
          'today': 'Aujourd\'hui',
          'this_week': 'Cette semaine',
          'this_month': 'Ce mois',
          'transaction_history': 'Historique des transactions',
          'order': 'Commande',

// Earning - haddi
          'transaction_details': 'Détails de la transaction',
          'order_id': 'Numéro de commande',
          'amount': 'Montant',
          'date': 'Date',
          'status': 'Statut',
          'failed_to_load_earnings': 'Échec du chargement des gains',
          'export_earnings': 'Exporter les gains',
          'earnings_trend': 'Tendance des gains',
          'filter': 'Filtrer',
          'filter_transactions': 'Filtrer les transactions',
          'filter_applied': 'Filtre appliqué',
          'showing_today': 'Affichage des transactions d\'aujourd\'hui',
          'showing_week': 'Affichage des transactions de cette semaine',
          'showing_month': 'Affichage des transactions de ce mois',
          'custom_range': 'Plage personnalisée',
          'custom_range_coming_soon': 'Plage personnalisée à venir',
          'time_range': 'Plage de temps',
          'all': 'Tous',
          'select_date_range': 'Sélectionner une plage de dates',
          'filter_reset': 'Réinitialisation des filtres',
          'filters_cleared': 'Tous les filtres ont été effacés',
          'filters_applied': 'Filtres appliqués avec succès',
          'no_transactions_found': 'Aucune transaction trouvée',

          // Earning detail screen additions
          'copied': 'Copié',
          'order_id_copied': 'ID de commande copié dans le presse-papiers',
          'payment_method': 'Mode de paiement',
          'credit_card': 'Carte de crédit',
          'notes': 'Notes',
          'delivered_on_time': 'Livré à temps',
          'delivery_location': 'Lieu de livraison',
          'view_order': 'Voir la commande',
          'feature_coming_soon': 'Fonctionnalité à venir',
          'view_order_details': 'Voir les détails de la commande',

          // Common UI Elements
          'loading': 'Chargement',
          'no_data': 'Aucune donnée disponible',
          'retry': 'Réessayer',
          'save': 'Enregistrer',
          'edit': 'Modifier',
          'delete': 'Supprimer',
          'success': 'Succès',
          'error': 'Erreur',

          // enter phone
          'enter_phone': 'Entrez votre numéro de téléphone',
          "verify_phone": "Nous devons vérifier votre identité pour continuer",
          "receive_text": "Vous recevrez un SMS pour vérifier votre compte",
          "continue": "Continuer",
          "yes": "Oui",
          "onAddressDelete": "Voulez-vous vraiment supprimer cette adresse ?",

          // otp screen
          "enter_code": "Entrez le code",
          "verify_code": "Nous avons envoyé un code à 6 chiffres à",
          "not_receive_code": "Pas reçu de code ?",
          "resend": "Renvoyer",

          // enter name and email screen
          "welcome_text": "Bienvenue sur Klozaa",
          "enter_info": "Veuillez saisir vos informations",
          "loginContinue": "Entrez votre mot de passe pour continuer",
          "don'tHaveAccount": "Pas de compte ?",
          "signUp": "S'inscrire",
          "login": "Se connecter",

// enable location
          "current_location": "Position actuelle",
          "allow_location": "Autoriser la localisation",
          "pickUp_location": "Adresse de ramassage",
          "enable_location":
              "Pour livrer plus vite, nous avons besoin de votre localisation actuelle.",

// profile
          'follower': 'Abonnés',
          'following': 'Abonnements',
          'picked_up': 'Ramassé',
          'ready_pickup': 'Prêt au ramassage',
          'dropped_off': 'Déposé',
          'accepted': 'Accepté',

          "authScreenText": "Livraison instantanée à tout moment",

// Google Map
          'location_not_detected': "Localisation non détectée",
          'enable_location_txt': "Activer la localisation",
          'location_permissions_denied': "Autorisation refusée",
          'location_permissions_permanently_denied':
              "Autorisation refusée de manière permanente",
          'could_not_get_route': 'Impossible d\'obtenir l\'itinéraire',
          'loading_route': 'Chargement de l\'itinéraire...',
          'calculating_route': 'Calcul de l\'itinéraire...',

// Delivery
          "onTheWay": "Votre colis est en route",
          "arrivedIn": "Arrivée dans 2 minutes",
          "estTime": "Heure estimée",
          "deliveryStatus": "Statut de la livraison",
          "onTheWayPickup": "En route vers le point de retrait",
          "arrived": "Arrivé",
          "readyToPick": "Prêt à être récupéré",
          "onTheWayDropOff": "En route vers la livraison",
          "delivered": "Livré",
          "arived_rest": "Arrivé au restaurant",

          // Manifest Order Flow
          'arrived_at_restaurant': 'Arrivé au restaurant',
          'arrived': 'Arrivé',
          'done': 'Terminé',

          // Various
          "safety": "Sécurité",
          "message": "Message",
          "addNewAddress": "Ajouter une adresse",
          "personalInformation": "Informations personnelles",
          "firstName": "Prénom",
          "lastName": "Nom",
          "email": "Email",
          "phoneNumber": "Numéro de téléphone",

// Notifications
          "notifications": "Notifications",
          "yesterday": "Hier",
          "Order": "Commande",
          "Pickup": "Ramassage",
          "drop_off": "Déposer",
          "new_order": "Nouvelle commande",
          "Total": "Total",
          "go_back": "Retour",
          "order_history": "Historique des commandes",
          "enter_valid_email_to_recover":
              "Entrez votre email pour récupérer le compte",
          "enter_valid_email": "Email invalide",
          "Next": "Suivant",
          "create_new_pass": "Créer un nouveau mot de passe",
          "enter_pass": "Entrez le mot de passe",
          "assign": "Attribuer",
          "Directions": "Itinéraire",
          "Address": "Adresse",
          "cus_note": "Note client",
          "comp_order": "Commande complétée",
          "take_photo": "Prendre une photo",
          "deliver_order": "Livrer la commande",
          "Payments": "Paiements",
          "History": "Historique",
          "payment_method": "Mode de paiement",
          "Help": "Aide",
          "Orders": "Commandes",
          "Lunchbox": "Klozaa",
          "Okay": "OK",
          "phone_number": "Numéro de téléphone",
          "phone_required": "Téléphone requis",
          "profile_updated": "Profil mis à jour",
          "enter_same_pass": "Les mots de passe ne correspondent pas",
          "pass_required": "Mot de passe requis",
          "all_fields_required": "Tous les champs sont obligatoires",
          "code_sent": "Code envoyé",
          "double_click_to_exit": "Double-cliquez pour quitter",
          "no_internet": "Pas d'internet",
          "order_comp_toast": "Commande terminée",
          "scan_pos": "Commande via carte/crédit. Veuillez encaisser",
          "collect_cash": "Commande en espèces. Veuillez encaisser",
          "pos_delivery": "Paiement par carte/crédit",
          "cash_on_delivery": "Paiement à la livraison",
          "today_orders": "Commandes du jour",
          "today_earning": "Gains du jour",
          "driver_earning": "Gains du livreur",
          "order_summery": "Résumé de la commande",
          "type_message": "Saisir un message",
          "change_lang": "Changer de langue",
          "chooseLanguage": "Choisir la langue",
          "take_photo_desc":
              "Prenez une photo où la commande a été laissée. Elle sera partagée avec le client.",
          "Cash": "Espèces",
          "Card": "Carte",
          "accept_order": "Accepter la commande",
          "decline": "Refuser",
          "other_reason_hint": "Autre",
          "question1": "Que faire si je ne trouve pas le client ?",
          "answer1":
              "Appelez ou envoyez un message via l'app. Sinon, suivez les instructions pour terminer la livraison.",
          "question2": "Et s'il demande de changer l'adresse ?",
          "answer2":
              "Le client doit modifier l'adresse dans l'application. Une notification vous sera envoyée.",
          "question3": "Et si la commande est annulée pendant le trajet ?",
          "answer3":
              "Dans de rares cas, une commande peut être annulée. Elle disparaîtra alors de l'application.",
          "question4": "Et si je ne peux pas livrer ?",
          "answer4":
              "Annulez dans l'app, puis contactez le superviseur. En cas d'urgence, appelez les secours.",
          "select_any_reason": "Sélectionner une raison",
          "other_reason": "Autre raison",
          "Cancel": "Annuler",
          "other_reason_des": "Saisir une autre raison d'annulation",
          "cancel_reason_msg": "Veuillez choisir ou saisir une raison",
          "choose_one_please": "Veuillez en choisir une",
          "gallery": "Galerie",
          "camera": "Caméra",
          "Subtotal": "Sous-total",
          "Delivery_Fee": "Frais de livraison",
          "Tax": "TVA",
          "Tip": "Pourboire",
          "Service_Fee": "Frais de service",
          "Cancel_Reason": "Raison d'annulation",
          "Driver_online_successfully": "Livreur en ligne",
          "Driver_offline_successfully": "Livreur hors ligne",

// Order Details Screen
          'order_details': 'Détails de la commande',
          'customer': 'Client',
          'estimated_time': 'Temps estimé',
          'distance': 'Distance',
          'items': 'Articles',
          'units': 'unités',
          'pickup_location': 'Lieu de ramassage',
          'delivery_address': 'Adresse de livraison',
          'customer_address': 'Adresse du client',
          'delivery_location': 'Lieu de livraison',
          'order_accepted': 'Vous avez accepté cette commande',
          'ready_for_pickup': 'Prêt pour le ramassage',
          'preparing': 'En préparation',
          'not_available': 'Non disponible',
          'miles': 'miles',

          // Order Details Screen additions (missing keys)
          'pickup_by': 'Pick up by',
          'includes_doordash_pay':
              'Inclut la rémunération DoorDash et les pourboires clients\n(Le total peut être supérieur)',
          'grocery_order': 'COMMANDE ÉPICERIE',
          'pickup_at': 'Pickup at',

// Order confirmation dialogs
          'confirm_accept_order': 'Accepter la commande',
          'confirm_accept_order_message':
              'Êtes-vous sûr de vouloir accepter cette commande?',
          'confirm_decline_order': 'Refuser la commande',
          'confirm_decline_order_message':
              'Êtes-vous sûr de vouloir refuser cette commande?',
          'order_declined': 'Commande refusée',

// exit confirmation dialog
          'confirm_exit': 'Confirmer la sortie',
          'confirm_exit_order_details':
              'Êtes-vous sûr de vouloir quitter? Tous les changements seront perdus.',
          'exit': 'Quitter',

// Manifest Confirmation Sheet
          'confirm_items': 'Confirmer les articles',
          'verify_items_warning':
              'Veuillez vérifier que tous les articles sont présents. Cette commande contient des doublons, et ce marchand a un historique d\'articles manquants.',
          'item': 'Article',
          'quantity': 'Quantité',
          'go_back': 'Retour',
          'confirm': 'Confirmer',

// Additional Manifest Detail keys
          'location': 'Emplacement',
          'fetching_location': 'Récupération de la localisation',
          'please_wait_getting_your_location':
              'Veuillez patienter pendant que nous obtenons votre localisation...',
          'location_fallback': 'Localisation de secours',
          'using_approximate_location':
              'Utilisation d\'une localisation approximative',
          'your_current_position': 'Votre position actuelle',
          'could_not_get_current_location':
              'Impossible d\'obtenir la position actuelle',
          'notifications': 'Notifications',
          'today': 'Aujourd\'hui',
          'yesterday': 'Hier',
          'package_ready': 'Colis prêt',
          'package_sent_from': 'Colis envoyé de',
          'driver_assigned': 'Livreur assigné',
          'driver_assigned_fr': 'Livreur @name assigné à votre colis',
          'driver_reached': 'Livreur arrivé',
          'driver_reached_fr': 'Livreur @name est arrivé au point de ramassage',
          'driver_en_route': 'Livreur en route',
          'driver_en_route_fr': 'Livreur @name est en chemin',
          'package_delivered': 'Colis livré',
          'driver_dropped_off_fr': 'Livreur @name a déposé votre colis',
        },
      };
}
