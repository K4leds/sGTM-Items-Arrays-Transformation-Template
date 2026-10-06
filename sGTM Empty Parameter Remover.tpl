___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "sGTM Empty Parameter Remover",
  "description": "Remove empty string parameters (\"\" or whitespace-only) from event-level and/or item-level data. Filter all parameters or specify certain ones. Returns cleaned event data object or items array.",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "dataLevel",
    "displayName": "Data Level to Clean",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "eventLevel",
        "displayValue": "Event Level Parameters"
      },
      {
        "value": "itemLevel",
        "displayValue": "Item Level Parameters (Items Array)"
      },
      {
        "value": "both",
        "displayValue": "Both Event and Item Level"
      }
    ],
    "simpleValueType": true,
    "help": "Choose which level of data to clean empty parameters from.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "eventLevelGroup",
    "displayName": "Event Level Settings",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "eventDataSource",
        "displayName": "Event Data Source",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "allEventData",
            "displayValue": "All Event Data (getAllEventData)"
          },
          {
            "value": "customVariable",
            "displayValue": "Custom Variable (Object)"
          }
        ],
        "simpleValueType": true,
        "help": "Choose the source of event data to clean."
      },
      {
        "type": "TEXT",
        "name": "eventDataVariable",
        "displayName": "Event Data Variable",
        "simpleValueType": true,
        "valueHint": "Example: {{My Event Data Object}}",
        "help": "Enter a variable that returns an object containing event parameters.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "eventDataSource",
            "paramValue": "customVariable",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SELECT",
        "name": "eventParamScope",
        "displayName": "Parameters to Check",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "all",
            "displayValue": "All Parameters"
          },
          {
            "value": "specific",
            "displayValue": "Specific Parameters Only"
          },
          {
            "value": "exclude",
            "displayValue": "All Except Specific Parameters"
          }
        ],
        "simpleValueType": true,
        "help": "Choose whether to check all parameters or only specific ones."
      },
      {
        "type": "TEXT",
        "name": "eventSpecificParams",
        "displayName": "Parameter Names (comma-separated)",
        "simpleValueType": true,
        "valueHint": "e.g., page_title, page_location, custom_param",
        "help": "Enter the parameter names to include or exclude (based on selection above).",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "eventParamScope",
            "paramValue": "all",
            "type": "NOT_EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "eventIncludeNull",
        "checkboxText": "Also remove null and undefined values",
        "simpleValueType": true,
        "help": "When enabled, parameters with null or undefined values will also be removed."
      }
    ],
    "enablingConditions": [
      {
        "paramName": "dataLevel",
        "paramValue": "itemLevel",
        "type": "NOT_EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "itemLevelGroup",
    "displayName": "Item Level Settings",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "itemsArraySource",
        "displayName": "Items Array Source",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "useGa4Source",
            "displayValue": "Use GA4 Items Array (getEventData('items'))"
          },
          {
            "value": "useCustomSource",
            "displayValue": "Use Custom Variable"
          }
        ],
        "simpleValueType": true,
        "help": "Select where to retrieve the items array from."
      },
      {
        "type": "TEXT",
        "name": "inputArrayVar",
        "displayName": "Items Array Variable",
        "simpleValueType": true,
        "valueHint": "Example: {{Event Data - items}}",
        "help": "Enter the variable that contains the array of items.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "itemsArraySource",
            "paramValue": "useCustomSource",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SELECT",
        "name": "itemParamScope",
        "displayName": "Parameters to Check",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "all",
            "displayValue": "All Parameters"
          },
          {
            "value": "specific",
            "displayValue": "Specific Parameters Only"
          },
          {
            "value": "exclude",
            "displayValue": "All Except Specific Parameters"
          }
        ],
        "simpleValueType": true,
        "help": "Choose whether to check all item parameters or only specific ones."
      },
      {
        "type": "TEXT",
        "name": "itemSpecificParams",
        "displayName": "Parameter Names (comma-separated)",
        "simpleValueType": true,
        "valueHint": "e.g., item_name, item_category, item_brand",
        "help": "Enter the parameter names to include or exclude (based on selection above).",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "itemParamScope",
            "paramValue": "all",
            "type": "NOT_EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "itemIncludeNull",
        "checkboxText": "Also remove null and undefined values",
        "simpleValueType": true,
        "help": "When enabled, item parameters with null or undefined values will also be removed."
      }
    ],
    "enablingConditions": [
      {
        "paramName": "dataLevel",
        "paramValue": "eventLevel",
        "type": "NOT_EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "advancedOptions",
    "displayName": "Advanced Options",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableLogging",
        "checkboxText": "Enable debug logging",
        "simpleValueType": true,
        "help": "When enabled, removed parameters will be logged to the console for debugging.",
        "defaultValue": false
      },
      {
        "type": "CHECKBOX",
        "name": "treatZeroAsEmpty",
        "checkboxText": "Treat 0 (zero) as empty",
        "simpleValueType": true,
        "help": "When enabled, numeric zero values will also be removed.",
        "defaultValue": false
      },
      {
        "type": "CHECKBOX",
        "name": "treatEmptyArrayAsEmpty",
        "checkboxText": "Treat empty arrays [] as empty",
        "simpleValueType": true,
        "help": "When enabled, empty arrays will also be removed.",
        "defaultValue": false
      },
      {
        "type": "CHECKBOX",
        "name": "treatEmptyObjectAsEmpty",
        "checkboxText": "Treat empty objects {} as empty",
        "simpleValueType": true,
        "help": "When enabled, empty objects will also be removed.",
        "defaultValue": false
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

const Object = require('Object');
const getType = require('getType');
const makeString = require('makeString');
const getEventData = require('getEventData');
const getAllEventData = require('getAllEventData');
const logToConsole = require('logToConsole');

// ============================================
// HELPER FUNCTIONS
// ============================================

/**
 * Trim whitespace from string
 */
const trim = function(str) {
  if (getType(str) !== 'string') return str;
  let start = 0;
  let end = str.length;
  while (start < end && (str[start] === ' ' || str[start] === '\t' || str[start] === '\n' || str[start] === '\r')) start++;
  while (end > start && (str[end - 1] === ' ' || str[end - 1] === '\t' || str[end - 1] === '\n' || str[end - 1] === '\r')) end--;
  return str.substring(start, end);
};

/**
 * Split string by delimiter and trim each part
 */
const splitString = function(str, delimiter) {
  const result = [];
  if (getType(str) !== 'string') return result;
  
  let current = '';
  for (let i = 0; i < str.length; i++) {
    if (str[i] === delimiter) {
      const trimmed = trim(current);
      if (trimmed !== '') {
        result.push(trimmed);
      }
      current = '';
    } else {
      current = current + str[i];
    }
  }
  const lastTrimmed = trim(current);
  if (lastTrimmed !== '') {
    result.push(lastTrimmed);
  }
  return result;
};

/**
 * Check if a value should be considered "empty"
 */
const isEmptyValue = function(value, includeNull, treatZeroAsEmpty, treatEmptyArrayAsEmpty, treatEmptyObjectAsEmpty) {
  // Check for null/undefined
  if (value === null || value === undefined) {
    return includeNull;
  }
  
  // Check for empty string or whitespace-only string
  if (getType(value) === 'string') {
    return trim(value) === '';
  }
  
  // Check for zero
  if (treatZeroAsEmpty && getType(value) === 'number' && value === 0) {
    return true;
  }
  
  // Check for empty array
  if (treatEmptyArrayAsEmpty && getType(value) === 'array' && value.length === 0) {
    return true;
  }
  
  // Check for empty object
  if (treatEmptyObjectAsEmpty && getType(value) === 'object') {
    const keys = Object.keys(value);
    if (keys.length === 0) {
      return true;
    }
  }
  
  return false;
};

/**
 * Check if a parameter should be checked based on scope settings
 */
const shouldCheckParam = function(paramName, scope, paramList) {
  if (scope === 'all') {
    return true;
  }
  
  // Check if param is in the list
  let isInList = false;
  for (let i = 0; i < paramList.length; i++) {
    if (paramName === paramList[i]) {
      isInList = true;
      break;
    }
  }
  
  if (scope === 'specific') {
    return isInList;
  } else if (scope === 'exclude') {
    return !isInList;
  }
  
  return true;
};

/**
 * Clean an object by removing empty parameters
 */
const cleanObject = function(obj, scope, paramList, includeNull, treatZeroAsEmpty, treatEmptyArrayAsEmpty, treatEmptyObjectAsEmpty, enableLogging, logPrefix) {
  if (getType(obj) !== 'object') {
    return obj;
  }
  
  const cleanedObj = {};
  const keys = Object.keys(obj);
  
  for (let i = 0; i < keys.length; i++) {
    const key = keys[i];
    const value = obj[key];
    
    // Check if we should evaluate this parameter
    if (shouldCheckParam(key, scope, paramList)) {
      // Check if value is empty
      if (isEmptyValue(value, includeNull, treatZeroAsEmpty, treatEmptyArrayAsEmpty, treatEmptyObjectAsEmpty)) {
        if (enableLogging) {
          logToConsole(logPrefix + 'Removing empty parameter: "' + key + '" (value: ' + makeString(value) + ')');
        }
        // Skip this parameter (don't add to cleaned object)
        continue;
      }
    }
    
    // Keep this parameter
    cleanedObj[key] = value;
  }
  
  return cleanedObj;
};

// ============================================
// MAIN LOGIC
// ============================================

const dataLevel = data.dataLevel;
const enableLogging = data.enableLogging || false;
const treatZeroAsEmpty = data.treatZeroAsEmpty || false;
const treatEmptyArrayAsEmpty = data.treatEmptyArrayAsEmpty || false;
const treatEmptyObjectAsEmpty = data.treatEmptyObjectAsEmpty || false;

// ============================================
// EVENT LEVEL CLEANING
// ============================================
if (dataLevel === 'eventLevel' || dataLevel === 'both') {
  // Get event data
  let eventData;
  if (data.eventDataSource === 'allEventData') {
    eventData = getAllEventData();
  } else {
    eventData = data.eventDataVariable;
  }
  
  if (getType(eventData) !== 'object') {
    if (enableLogging) {
      logToConsole('sGTM Empty Remover: Event data is not a valid object');
    }
    if (dataLevel === 'eventLevel') {
      return undefined;
    }
  } else {
    // Parse parameter list
    const eventParamScope = data.eventParamScope || 'all';
    const eventParamList = data.eventSpecificParams ? splitString(data.eventSpecificParams, ',') : [];
    const eventIncludeNull = data.eventIncludeNull || false;
    
    // Clean the event data
    const cleanedEventData = cleanObject(
      eventData,
      eventParamScope,
      eventParamList,
      eventIncludeNull,
      treatZeroAsEmpty,
      treatEmptyArrayAsEmpty,
      treatEmptyObjectAsEmpty,
      enableLogging,
      'sGTM Empty Remover [Event]: '
    );
    
    // If only event level, return the cleaned event data
    if (dataLevel === 'eventLevel') {
      return cleanedEventData;
    }
    
    // If both levels, we'll handle items separately and return combined result
    // For "both" mode, we return an object with cleaned event data
    // But we need to also clean items within it if they exist
  }
}

// ============================================
// ITEM LEVEL CLEANING
// ============================================
if (dataLevel === 'itemLevel' || dataLevel === 'both') {
  // Get items array
  let itemsArray;
  if (data.itemsArraySource === 'useGa4Source') {
    itemsArray = getEventData('items');
  } else {
    itemsArray = data.inputArrayVar;
  }
  
  if (getType(itemsArray) !== 'array') {
    if (enableLogging) {
      logToConsole('sGTM Empty Remover: Items is not a valid array');
    }
    if (dataLevel === 'itemLevel') {
      return undefined;
    }
  } else {
    // Parse parameter list
    const itemParamScope = data.itemParamScope || 'all';
    const itemParamList = data.itemSpecificParams ? splitString(data.itemSpecificParams, ',') : [];
    const itemIncludeNull = data.itemIncludeNull || false;
    
    // Clean each item in the array
    const cleanedItems = [];
    for (let i = 0; i < itemsArray.length; i++) {
      const item = itemsArray[i];
      
      if (getType(item) === 'object') {
        const cleanedItem = cleanObject(
          item,
          itemParamScope,
          itemParamList,
          itemIncludeNull,
          treatZeroAsEmpty,
          treatEmptyArrayAsEmpty,
          treatEmptyObjectAsEmpty,
          enableLogging,
          'sGTM Empty Remover [Item ' + i + ']: '
        );
        cleanedItems.push(cleanedItem);
      } else {
        // Keep non-object items as-is
        cleanedItems.push(item);
      }
    }
    
    // If only item level, return the cleaned items array
    if (dataLevel === 'itemLevel') {
      return cleanedItems;
    }
  }
}

// ============================================
// BOTH LEVELS - Return combined result
// ============================================
if (dataLevel === 'both') {
  // Get and clean event data
  let eventData;
  if (data.eventDataSource === 'allEventData') {
    eventData = getAllEventData();
  } else {
    eventData = data.eventDataVariable;
  }
  
  if (getType(eventData) !== 'object') {
    if (enableLogging) {
      logToConsole('sGTM Empty Remover: Event data is not a valid object for combined mode');
    }
    return undefined;
  }
  
  const eventParamScope = data.eventParamScope || 'all';
  const eventParamList = data.eventSpecificParams ? splitString(data.eventSpecificParams, ',') : [];
  const eventIncludeNull = data.eventIncludeNull || false;
  
  // Clean the event data (excluding 'items' which we'll handle separately)
  const cleanedEventData = {};
  const eventKeys = Object.keys(eventData);
  
  for (let i = 0; i < eventKeys.length; i++) {
    const key = eventKeys[i];
    const value = eventData[key];
    
    // Handle items array separately
    if (key === 'items' && getType(value) === 'array') {
      // Clean items array
      const itemParamScope = data.itemParamScope || 'all';
      const itemParamList = data.itemSpecificParams ? splitString(data.itemSpecificParams, ',') : [];
      const itemIncludeNull = data.itemIncludeNull || false;
      
      const cleanedItems = [];
      for (let j = 0; j < value.length; j++) {
        const item = value[j];
        if (getType(item) === 'object') {
          const cleanedItem = cleanObject(
            item,
            itemParamScope,
            itemParamList,
            itemIncludeNull,
            treatZeroAsEmpty,
            treatEmptyArrayAsEmpty,
            treatEmptyObjectAsEmpty,
            enableLogging,
            'sGTM Empty Remover [Item ' + j + ']: '
          );
          cleanedItems.push(cleanedItem);
        } else {
          cleanedItems.push(item);
        }
      }
      cleanedEventData.items = cleanedItems;
    } else {
      // Check if we should evaluate this parameter
      if (shouldCheckParam(key, eventParamScope, eventParamList)) {
        if (isEmptyValue(value, eventIncludeNull, treatZeroAsEmpty, treatEmptyArrayAsEmpty, treatEmptyObjectAsEmpty)) {
          if (enableLogging) {
            logToConsole('sGTM Empty Remover [Event]: Removing empty parameter: "' + key + '"');
          }
          continue;
        }
      }
      cleanedEventData[key] = value;
    }
  }
  
  return cleanedEventData;
}

// Fallback
return undefined;


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_event_data",
        "versionId": "1"
      },
      "param": [
        {
          "key": "eventDataAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios: []


___NOTES___

sGTM Empty Parameter Remover Template
=====================================

This template removes empty string parameters ("" or whitespace-only values like "   ")
from event-level and/or item-level data in Google Tag Manager Server-Side containers.

USE CASES:
----------
1. Clean up GA4 data before sending to downstream vendors
2. Remove empty custom dimensions/parameters that cause issues
3. Reduce payload size by removing unnecessary empty values
4. Ensure data quality by filtering out blank values

FEATURES:
---------
1. DATA LEVEL SELECTION
   - Event Level: Clean parameters from the main event data object
   - Item Level: Clean parameters from items in the ecommerce items array
   - Both: Clean both event and item level parameters together

2. FLEXIBLE PARAMETER SCOPE
   - All Parameters: Check every parameter for empty values
   - Specific Parameters Only: Only check listed parameters
   - All Except Specific: Check all EXCEPT listed parameters

3. ADVANCED OPTIONS
   - Include null/undefined: Also remove null and undefined values
   - Treat 0 as empty: Remove numeric zero values
   - Treat empty arrays as empty: Remove [] values
   - Treat empty objects as empty: Remove {} values
   - Debug logging: Log removed parameters to console

RETURN VALUES:
--------------
- Event Level: Returns cleaned event data object
- Item Level: Returns cleaned items array
- Both: Returns cleaned event data object with cleaned items array

EXAMPLES:
---------
Before: { page_title: "", page_location: "https://...", custom_param: "   " }
After:  { page_location: "https://..." }

Before: [{ item_name: "Product", item_brand: "", price: 10 }]
After:  [{ item_name: "Product", price: 10 }]

Created: 11/26/2025
