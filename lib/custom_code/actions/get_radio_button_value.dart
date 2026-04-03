// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/app_events/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

int getRadioButtonValue(String? selectedOption) {
  // Map the radio button options to integer values
  switch (selectedOption) {
    case 'Option 1':
      return 1;
    case 'Option 2':
      return 2;
    case 'Option 3':
      return 3;
    case 'Option 4':
      return 4;
    case 'Option 5':
      return 5;
    default:
      return 0; // Return 0 if nothing is selected
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
