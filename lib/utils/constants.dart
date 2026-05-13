//const mainUrl = 'http://13.127.149.69'; // uat
//const mainUrl = 'http://65.0.125.193'; // live
// const mainUrl = 'http://65.0.170.2'; // took from postman
//const mainUrl = 'http://3.110.218.28'; // new live
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
//const mainUrl = 'http://3.109.155.172'; // fuelize_uat

  const mainUrl='https://fuelize-uat.mountmerugroup.com';//new UAT URL//10Dec
    //const mainUrl = 'https://delivery.mountmerugroup.com'; // fuelize_PROD
// const mainUrl = 'http://40.64.56.212';
const getOtpUrl = '$mainUrl/api/driver/login';
const putOtpUrl = '$mainUrl/api/otp';
const getVehicleChecksUrl = '$mainUrl/api/app/vehicle-checklists';
const postVehicleChecksUrl = '$mainUrl/api/app/vehicle-checklists';
const postVehicleLocationUrl = '$mainUrl/api/app/vehicle-location';
const getDispenserChecksUrl = '$mainUrl/api/app/vehicle-dispenser-checks';
const postDispenserChecksUrl = '$mainUrl/api/app/vehicle-dispenser-checks';
const getVehicleReadingsUrl = '$mainUrl/api/app/vehicle-readings';
const postVehicleReadingsUrl = '$mainUrl/api/app/vehicle-readings';
const getRoutinesUrl = '$mainUrl/api/app/routines';
const postStartRoutineUrl = '$mainUrl/api/app/routines/start';
const postEndRoutineUrl = '$mainUrl/api/app/routines/end';
const postRefillReportUrl = '$mainUrl/api/app/routines/refill';
const postDeliveryReportUrl = '$mainUrl/api/app/routines/delivery';
const postImageUploadUrl = '$mainUrl/api/app/media';
const postVehicleDetailsUrl = '$mainUrl/api/app/vehicle-readings';
const getVehicleDetailsUrl = '$mainUrl/api/app/vehicle-readings';
const getBillUrl = '$mainUrl/api/app/routines/bill';

const userDetailsBoxKey = 'user_details_box_key';
const vehicleChecksBoxKey = 'vehicle_checks_box_key';
const dispenserChecksBoxKey = 'dispenser_checks_box_key';
const routinesBoxKey = 'routines_box_key';
