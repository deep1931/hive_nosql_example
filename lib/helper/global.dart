library tax.globals;

import 'package:tax/controller/login_controller.dart';
import 'package:tax/helper/shared_preferences.dart';


SharedPref sharedPref = SharedPref();

get LOGO => 'assets/images/launcher_icon.jpeg';

const String ANDROID_PACKAGE_NAME = 'com.stem.stonex.client';
const String IOS_PACKAGE_NAME = 'com.stem.stonex.client';
const String IOS_APP_ID = '000000000';

const String NOTIFICATION_DB='notification_db';
int userId=0;
String? mobileNo;
String? emailId;
String? name;
String? offerId;
String? itrFilled;
String? offerType;
var walletBalance = 0;
var referralCode = '';

String globalDeviceToken='c2MXRjEtR82lyVx2WzifRE:APA91bEv5eijTdPC3Bk5fAC6kRmhywYDLSX3zms_KJlETktahqT6CdnBDkBE7sXQCnaj84BpuawGVLqfNNWRf04Fto_FyXcQrO2PW0umYxvXtjHsdrllYew';

String? user;

///other is dev
String env = 'live';

/// API
get APP_NAME => 'Stonex Homes';

const SERVER = 'https://stonex.forexastra.com/';

const API_SERVER = SERVER + 'api/';

const LOGIN = API_SERVER + 'clientlogin';
const PROJECT_LIST = API_SERVER + 'projectList/';
const PROJECT_PROGRESS = API_SERVER + 'taskpercentageList/';
const PROJECT_MILESTONES = API_SERVER + 'milstoneList/';
const PROJECT_MILESTONES_TYPE = API_SERVER + 'milstoneTypeList/';
const TASKS = API_SERVER + 'taskList/';
const PROJECT_MEDIA = API_SERVER + 'mediaList/';
const SAVE_PIN_N_REFERRAL = API_SERVER + 'save_referal/';
const CHECK_BALANCE = API_SERVER + 'check_balance/';
const GET_PACKAGES = API_SERVER + 'get_packages/';
const ITR_SUBMIT = API_SERVER + 'itrSubmit';
const SAVE_GST = API_SERVER + 'saveGST';
const SAVE_SPARSH = API_SERVER + 'save_sparsh_data';
const SAVE_ECHS = API_SERVER + 'save_ecsh';
const SAVE_DEPENDANT = API_SERVER + 'save_dependant';
const UPLOAD_ECHS_FILES = API_SERVER + 'upload_echs_file';
const UPLOAD_CEA_FILES = API_SERVER + 'upload_cea_file';
const FORGET_PIN = API_SERVER + 'forget_pin/';

const GET_ITR_DETAIL = API_SERVER + 'getITR/';
const GET_DSC_DETAIL = API_SERVER + 'getDSC/';
const GET_GST_DETAIL = API_SERVER + 'getGST/';
const GET_ECHS_DETAIL = API_SERVER + 'getECHS/';
const GET_SPARSH_DETAIL = API_SERVER + 'getSparsh/';
const GET_CEA_DETAIL = API_SERVER + 'getCEA/';

const GET_STATES = API_SERVER + 'getStates/';
const GET_DISTRICT = API_SERVER + 'getDistrict/';
const POST_BANK_DETAILS = API_SERVER + 'PostBankDetail/';
const GET_BANK_DETAILS = API_SERVER + 'ShowBankDetail/';
const UPDATE_BANK_DETAILS = API_SERVER + 'EditBankDetail/';
const SUBMIT_DSC = API_SERVER + 'save_dsc/';
const SUBMIT_CEA = API_SERVER + 'save_cea_data/';
const SUBMIT_ECHS_ELIGIBILITY_FORM = API_SERVER + 'save_ecsh_eligibility/';
const GET_ESM_SERVICE = API_SERVER + 'get_esm_service/';
const GET_ESM_SERVICE_CATEGORY = API_SERVER + 'get_esm_category/';
const GET_ESM_RANK = API_SERVER + 'get_esm_rank/';
const GET_ESM_RECORD_OFFICE = API_SERVER + 'get_record_office/';
const GET_TYPE_OF_PENSION = API_SERVER + 'get_pension_type/';
const GET_REGIONAL_CENTRE = API_SERVER + 'get_regional_centre/';
const GET_POLY_CLINIC = API_SERVER + 'get_polyclinics/';
const GET_DISABILITY_DETAILS = API_SERVER + 'get_dependant_disability_details/';
const GET_ARM_SERVICES = API_SERVER + 'get_arms_service/';
const GET_CHAT = API_SERVER + 'get_msg/';
const DELETE_CHAT = API_SERVER + 'delete_msg/';
const DELETE_ALL_CHAT = API_SERVER + 'delete_all_msg/';
const SEND_MESSAGE = API_SERVER + 'send_msg/';

///Paras
const SUCCESS = 'success';
const USER_EXISTS = 'user_exists';
const MESSAGE = 'message';
const DATA = 'data';
const ID = 'id';
const PACKAGE_ID = 'package_id';
const SERVICE_NAME = 'service_name';
const SERVICE_ID = 'service_id';
const PACKAGE_NAME = 'package_name';
const PACKAGE_OLD_PRICE = 'package_old_price';
const SAVE_PERCENTAGE = 'save_percentage';
const PRICE = 'price';
const MOBILE = 'mobile';
const PASSWORD = 'password';
const REFERRED_BY = 'referred_by';
const NAME = 'name';
const EMAIL = 'email';
const TOKEN = 'token';
const MOBILE_NO = 'mobile_no';
const OTP = 'otp';
const OFFER = 'offer';
const STAMP = 'stamp';
const REFERRAL_CODE = 'referral_code';
const WALLET_BALANCE = 'wallet_balance';

const String STATE_NAME = 'state_name';
const String DISTRICT_NAME = 'district_name';
const String STATE_ID = 'state_id';
const String DISTRICT_ID = 'district_id';

const String RS_SYMBOL = '₹';


late LoginController loginController;

String getProgressText(int progress, bool isBeforeComma) {
  const progressMap = {
    '0-10': 'The foundation is set,the journey begins.',
    '11-20': 'The frame rises,a glimpse of your future takes shape.',
    '21-30': 'Walls ascend,defining your personal spaces.',
    '31-40': 'The roof takes form,shelter secured above.',
    '41-50': 'Exterior enclosed,your haven starts to feel real.',
    '51-60': 'Internal systems go in,the bones of comfort are laid.',
    '61-70': 'Walls are prepared,ready for your personal touch.',
    '71-80': 'Finishes applied,the aesthetics start to shine.',
    '81-90': 'Details added,bringing functionality and flair.',
    '91-99': 'Final touches complete,almost time to move in.',
    '100': 'Your dream home is ready,welcome!'
  };

  String progressKey = progress == 100 ? '100' : progressMap.keys.firstWhere(
        (range) {
      final parts = range.split('-');
      final start = int.parse(parts[0]);
      final end = int.parse(parts[1]);
      return progress >= start && progress <= end;
    },
    orElse: () => '100',
  );

  String value = progressMap[progressKey] ?? '';
  List<String> parts = value.split(',');
  return isBeforeComma ? parts[0] : (parts.length > 1 ? parts[1] : '');
}