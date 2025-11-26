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
  "displayName": "sGTM Items Array Transformation",
  "description": "Comprehensive GA4 items array transformation for sGTM. Features: Filter/drop items by field conditions, Drop or Replace parameters conditionally with regex support, Transform values with find/replace patterns, Rename keys (key mapping), Format data types (number/integer/string), Add static key-value pairs, Auto-remove empty parameters. Supports Contains, Equals, Starts With, Ends With, and Regex match types.",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "itemsArraySource",
    "displayName": "Ecommerce Items Array Source",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "useGa4Source",
        "displayValue": "Use GA4 Items Array"
      },
      {
        "value": "useCustomSource",
        "displayValue": "Use Custom Variable"
      }
    ],
    "simpleValueType": true,
    "help": "Select where to retrieve the items array from. GA4 Event Data uses getEventData('items'), or provide a custom variable.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "inputArrayVar",
    "displayName": "Items Array Variable",
    "simpleValueType": true,
    "help": "Enter the variable that contains the array of items you want to transform.",
    "valueHint": "Example: {{Event Data - items}}",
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
    "type": "GROUP",
    "name": "itemFilteringGroup",
    "displayName": "Item Filtering (Drop Entire Items)",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableItemFiltering",
        "checkboxText": "Enable item filtering based on keywords",
        "simpleValueType": true,
        "help": "When enabled, ENTIRE items containing specified keywords in specified fields will be completely removed from the array."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "itemFilterRules",
        "displayName": "Item Filter Rules (Drop ENTIRE items matching these conditions)",
        "simpleTableColumns": [
          {
            "defaultValue": "item_name",
            "displayName": "Field to Check",
            "name": "filterField",
            "type": "TEXT",
            "valueHint": "e.g., item_name, item_category",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Keyword to Match",
            "name": "filterKeyword",
            "type": "TEXT",
            "valueHint": "e.g., Medications, Restricted",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "contains",
            "displayName": "Match Type",
            "name": "filterMatchType",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "contains",
                "displayValue": "Contains"
              },
              {
                "value": "equals",
                "displayValue": "Equals"
              },
              {
                "value": "startsWith",
                "displayValue": "Starts With"
              },
              {
                "value": "endsWith",
                "displayValue": "Ends With"
              }
            ]
          }
        ],
        "help": "Define rules to drop ENTIRE items. If ANY rule matches, the whole item will be removed from the array.",
        "newRowButtonText": "Add Filter Rule",
        "enablingConditions": [
          {
            "paramName": "enableItemFiltering",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "filterCaseSensitive",
        "checkboxText": "Case-sensitive matching",
        "simpleValueType": true,
        "help": "When enabled, keyword matching will be case-sensitive.",
        "enablingConditions": [
          {
            "paramName": "enableItemFiltering",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Configure rules to completely remove ENTIRE items from the array based on field values."
  },
  {
    "type": "GROUP",
    "name": "parameterActionGroup",
    "displayName": "Parameter Actions (Drop/Replace Parameters)",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableParameterActions",
        "checkboxText": "Enable conditional parameter actions",
        "simpleValueType": true,
        "help": "When enabled, you can drop or replace specific parameters based on conditions. The item itself is kept, only the specified parameter is affected."
      },
      {
        "type": "LABEL",
        "name": "dropEmptyLabel",
        "displayName": "── DROP EMPTY PARAMETERS ──",
        "enablingConditions": [
          {
            "paramName": "enableParameterActions",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "dropEmptyParams",
        "checkboxText": "Drop all parameters with empty values",
        "simpleValueType": true,
        "help": "When enabled, ANY parameter with an empty string or whitespace-only value will be removed from all items.",
        "enablingConditions": [
          {
            "paramName": "enableParameterActions",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "dropEmptySpecificParams",
        "displayName": "Only drop these parameters if empty (comma-separated, leave blank for ALL)",
        "simpleValueType": true,
        "valueHint": "e.g., item_name, item_category (blank = all parameters)",
        "help": "Optionally limit which parameters to check. Leave blank to check ALL parameters for empty values.",
        "enablingConditions": [
          {
            "paramName": "enableParameterActions",
            "paramValue": true,
            "type": "EQUALS"
          },
          {
            "paramName": "dropEmptyParams",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "LABEL",
        "name": "dropParamLabel",
        "displayName": "── DROP PARAMETERS (Conditional) ──",
        "enablingConditions": [
          {
            "paramName": "enableParameterActions",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "parameterDropRules",
        "displayName": "IF condition matches → Remove the parameter from the item",
        "simpleTableColumns": [
          {
            "defaultValue": "item_category",
            "displayName": "IF Field",
            "name": "checkField",
            "type": "TEXT",
            "valueHint": "item_category",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "contains",
            "displayName": "Match",
            "name": "checkMatchType",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "contains",
                "displayValue": "Contains"
              },
              {
                "value": "equals",
                "displayValue": "Equals"
              },
              {
                "value": "startsWith",
                "displayValue": "Starts With"
              },
              {
                "value": "endsWith",
                "displayValue": "Ends With"
              },
              {
                "value": "regex",
                "displayValue": "Regex"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Keyword",
            "name": "checkKeyword",
            "type": "TEXT",
            "valueHint": "Medications",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "item_name",
            "displayName": "→ DROP Param",
            "name": "targetParameter",
            "type": "TEXT",
            "valueHint": "item_name",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "help": "Example: IF item_category Contains 'Medications' → DROP item_name",
        "newRowButtonText": "Add Drop Rule",
        "enablingConditions": [
          {
            "paramName": "enableParameterActions",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "LABEL",
        "name": "replaceParamLabel",
        "displayName": "── REPLACE PARAMETERS ──",
        "enablingConditions": [
          {
            "paramName": "enableParameterActions",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "parameterReplaceRules",
        "displayName": "IF condition matches → Replace the parameter with a new value",
        "simpleTableColumns": [
          {
            "defaultValue": "item_name",
            "displayName": "IF Field",
            "name": "checkField",
            "type": "TEXT",
            "valueHint": "item_name",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "contains",
            "displayName": "Match",
            "name": "checkMatchType",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "contains",
                "displayValue": "Contains"
              },
              {
                "value": "equals",
                "displayValue": "Equals"
              },
              {
                "value": "startsWith",
                "displayValue": "Starts With"
              },
              {
                "value": "endsWith",
                "displayValue": "Ends With"
              },
              {
                "value": "regex",
                "displayValue": "Regex"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Keyword",
            "name": "checkKeyword",
            "type": "TEXT",
            "valueHint": "Drug",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "item_link",
            "displayName": "→ REPLACE Param",
            "name": "targetParameter",
            "type": "TEXT",
            "valueHint": "item_link",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "With Value",
            "name": "replacementValue",
            "type": "TEXT",
            "valueHint": "https://site.com/",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "help": "Example: IF item_name Contains 'Drug' → REPLACE item_link With 'https://site.com/'",
        "newRowButtonText": "Add Replace Rule",
        "enablingConditions": [
          {
            "paramName": "enableParameterActions",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "parameterActionCaseSensitive",
        "checkboxText": "Case-sensitive matching",
        "simpleValueType": true,
        "help": "When enabled, keyword matching will be case-sensitive.",
        "enablingConditions": [
          {
            "paramName": "enableParameterActions",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Configure rules to drop or replace specific parameters within items based on conditions. The item itself remains in the array."
  },
  {
    "type": "GROUP",
    "name": "valueTransformGroup",
    "displayName": "Value Transformation (Replace Words)",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableValueTransform",
        "checkboxText": "Enable value transformation",
        "simpleValueType": true,
        "help": "When enabled, specified words/phrases in item values will be replaced with new values."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "valueTransformRules",
        "displayName": "Value Transformation Rules",
        "simpleTableColumns": [
          {
            "defaultValue": "item_name",
            "displayName": "Field to Transform",
            "name": "transformField",
            "type": "TEXT",
            "valueHint": "e.g., item_name or item_.* for regex",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Find (Word/Phrase/Regex)",
            "name": "findValue",
            "type": "TEXT",
            "valueHint": "e.g., Medications or ^Drug.*",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Replace With",
            "name": "replaceValue",
            "type": "TEXT",
            "valueHint": "e.g., Health Products (leave empty to remove)"
          },
          {
            "defaultValue": false,
            "displayName": "Use Regex",
            "name": "useRegex",
            "type": "SELECT",
            "selectItems": [
              {
                "value": false,
                "displayValue": "No"
              },
              {
                "value": true,
                "displayValue": "Yes"
              }
            ]
          }
        ],
        "help": "Define find-and-replace rules. Enable 'Use Regex' per row to use regular expressions. For regex field matching, the field name pattern will match against all item keys.",
        "newRowButtonText": "Add Transform Rule",
        "enablingConditions": [
          {
            "paramName": "enableValueTransform",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "transformFieldRegex",
        "checkboxText": "Use regex for field matching",
        "simpleValueType": true,
        "help": "When enabled, the 'Field to Transform' will be treated as a regex pattern to match multiple fields. E.g., 'item_.*' will match item_name, item_category, etc.",
        "enablingConditions": [
          {
            "paramName": "enableValueTransform",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "transformCaseSensitive",
        "checkboxText": "Case-sensitive transformation",
        "simpleValueType": true,
        "help": "When enabled, find/replace will be case-sensitive.",
        "enablingConditions": [
          {
            "paramName": "enableValueTransform",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Configure rules to transform/replace words within item field values. Supports regex patterns."
  },
  {
    "type": "GROUP",
    "name": "keyMappingGroup",
    "displayName": "Attribute Key Mapping",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableKeyMapping",
        "checkboxText": "Enable key mapping/renaming",
        "simpleValueType": true,
        "help": "When enabled, attribute keys will be renamed according to the mapping table below.",
        "defaultValue": false
      },
      {
        "type": "CHECKBOX",
        "name": "keepUnmappedKeys",
        "checkboxText": "Keep unmapped keys in output",
        "simpleValueType": true,
        "help": "When enabled, keys that are not in the mapping table will be preserved in the output. When disabled, only mapped keys will be included.",
        "defaultValue": true,
        "enablingConditions": [
          {
            "paramName": "enableKeyMapping",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "attrArrayTransformation",
        "displayName": "Key Mapping Table",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Original Attribute Key",
            "name": "exAttrKey",
            "type": "TEXT",
            "valueHint": "e.g., item_name"
          },
          {
            "defaultValue": "",
            "displayName": "New Attribute Key",
            "name": "newAttrKey",
            "type": "TEXT",
            "valueHint": "e.g., product_name"
          }
        ],
        "help": "Map each existing attribute key in the item objects to a new attribute key.",
        "newRowButtonText": "Add Mapping",
        "enablingConditions": [
          {
            "paramName": "enableKeyMapping",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Configure key renaming for item attributes."
  },
  {
    "type": "GROUP",
    "name": "dataFormattingGroup",
    "displayName": "Data Type Formatting",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableNumberFormat",
        "checkboxText": "Ensure specific keys are formatted as numbers",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "numberKeys",
        "displayName": "Keys to format as numbers (comma-separated)",
        "simpleValueType": true,
        "valueHint": "e.g., price, discount",
        "help": "Enter the keys that should be formatted as decimal numbers.",
        "enablingConditions": [
          {
            "paramName": "enableNumberFormat",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "enableIntegerFormat",
        "checkboxText": "Ensure specific keys are formatted as integers",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "integerKeys",
        "displayName": "Keys to format as integers (comma-separated)",
        "simpleValueType": true,
        "valueHint": "e.g., quantity, index",
        "help": "Enter the keys that should be formatted as integers.",
        "enablingConditions": [
          {
            "paramName": "enableIntegerFormat",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "enableStringFormat",
        "checkboxText": "Ensure specific keys are formatted as strings",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "stringKeys",
        "displayName": "Keys to format as strings (comma-separated)",
        "simpleValueType": true,
        "valueHint": "e.g., item_id, item_category",
        "help": "Enter the keys that should be formatted as strings.",
        "enablingConditions": [
          {
            "paramName": "enableStringFormat",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      }
    ],
    "help": "Configure data type formatting for specific keys."
  },
  {
    "type": "GROUP",
    "name": "advanceConfig",
    "displayName": "Static Key-Value Pairs",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SIMPLE_TABLE",
        "name": "staticKeysValue",
        "displayName": "Static Key-Value Mapping",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key Name",
            "name": "staticAttrKey",
            "type": "TEXT",
            "valueHint": "e.g., custom_dimension",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "staticAttrValue",
            "type": "TEXT",
            "valueHint": "e.g., static_value",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "help": "Add static key-value pairs to every item in the transformed array."
      }
    ],
    "help": "Add static key-value pairs to all items."
  }
]


___SANDBOXED_JS_FOR_SERVER___

const Object = require('Object');
const getType = require('getType');
const makeTableMap = require('makeTableMap');
const makeNumber = require('makeNumber');
const makeInteger = require('makeInteger');
const makeString = require('makeString');
const getEventData = require('getEventData');
const logToConsole = require('logToConsole');
const createRegex = require('createRegex');
const testRegex = require('testRegex');

/**
 * Helper function: Check if a string matches based on match type
 */
const checkMatch = function(value, keyword, matchType, caseSensitive) {
  if (getType(value) !== 'string') {
    value = makeString(value);
  }
  
  let compareValue = value;
  let compareKeyword = keyword;
  
  if (!caseSensitive) {
    compareValue = value.toLowerCase();
    compareKeyword = keyword.toLowerCase();
  }
  
  if (matchType === 'contains') {
    return compareValue.indexOf(compareKeyword) !== -1;
  } else if (matchType === 'equals') {
    return compareValue === compareKeyword;
  } else if (matchType === 'startsWith') {
    return compareValue.indexOf(compareKeyword) === 0;
  } else if (matchType === 'endsWith') {
    const expectedIndex = compareValue.length - compareKeyword.length;
    return expectedIndex >= 0 && compareValue.indexOf(compareKeyword) === expectedIndex;
  }
  return false;
};

/**
 * Helper function: Replace all occurrences in a string (non-regex)
 */
const replaceAll = function(str, find, replace, caseSensitive) {
  if (getType(str) !== 'string') {
    return str;
  }
  
  let result = str;
  let searchStr = caseSensitive ? find : find.toLowerCase();
  let index;
  
  // Loop to replace all occurrences
  while (true) {
    let compareStr = caseSensitive ? result : result.toLowerCase();
    index = compareStr.indexOf(searchStr);
    if (index === -1) {
      break;
    }
    result = result.substring(0, index) + replace + result.substring(index + find.length);
  }
  
  return result;
};

/**
 * Helper function: Replace using regex pattern
 */
const replaceWithRegex = function(str, pattern, replace, caseSensitive) {
  if (getType(str) !== 'string') {
    return str;
  }
  
  // Create regex with global flag, optionally case-insensitive
  const flags = caseSensitive ? 'g' : 'gi';
  const regex = createRegex(pattern, flags);
  
  if (regex === null) {
    logToConsole('sGTM Items Transformer: Invalid regex pattern: ' + pattern);
    return str;
  }
  
  // Use String.replace with the regex
  return str.replace(regex, replace);
};

/**
 * Helper function: Test if a field name matches a pattern (regex or exact)
 */
const fieldMatches = function(fieldName, pattern, useRegex, caseSensitive) {
  if (!useRegex) {
    // Exact match
    if (caseSensitive) {
      return fieldName === pattern;
    }
    return fieldName.toLowerCase() === pattern.toLowerCase();
  }
  
  // Regex match
  const flags = caseSensitive ? '' : 'i';
  const regex = createRegex('^' + pattern + '$', flags);
  
  if (regex === null) {
    logToConsole('sGTM Items Transformer: Invalid field regex pattern: ' + pattern);
    return fieldName === pattern; // Fallback to exact match
  }
  
  return testRegex(regex, fieldName);
};

/**
 * Helper function: Trim whitespace from string
 */
const trim = function(str) {
  if (getType(str) !== 'string') return str;
  let start = 0;
  let end = str.length;
  while (start < end && str[start] === ' ') start++;
  while (end > start && str[end - 1] === ' ') end--;
  return str.substring(start, end);
};

/**
 * Helper function: Split string by delimiter
 */
const splitString = function(str, delimiter) {
  const result = [];
  if (getType(str) !== 'string') return result;
  
  let current = '';
  for (let i = 0; i < str.length; i++) {
    if (str[i] === delimiter) {
      result.push(trim(current));
      current = '';
    } else {
      current = current + str[i];
    }
  }
  if (current !== '') {
    result.push(trim(current));
  }
  return result;
};

// ============================================
// MAIN LOGIC
// ============================================

// Determine the source of the items array
let inputArray;
if (data.itemsArraySource === 'useGa4Source') {
  inputArray = getEventData('items');
} else {
  inputArray = data.inputArrayVar;
}

// Check if inputArray is a valid array
if (getType(inputArray) !== 'array') {
  logToConsole('sGTM Items Transformer: Input is not a valid array');
  return undefined;
}

// Make a copy of the array to avoid mutating original
let workingArray = [];
for (let i = 0; i < inputArray.length; i++) {
  // Create a shallow copy of each item
  const itemCopy = {};
  const originalItem = inputArray[i];
  const keys = Object.keys(originalItem);
  for (let j = 0; j < keys.length; j++) {
    itemCopy[keys[j]] = originalItem[keys[j]];
  }
  workingArray.push(itemCopy);
}

// ============================================
// STEP 1: FILTER ITEMS (Drop items matching filter rules)
// ============================================
if (data.enableItemFiltering && getType(data.itemFilterRules) === 'array' && data.itemFilterRules.length > 0) {
  const filterRules = data.itemFilterRules;
  const filterCaseSensitive = data.filterCaseSensitive || false;
  
  workingArray = workingArray.filter(function(item) {
    // Check each filter rule - if ANY matches, drop the item (return false)
    for (let r = 0; r < filterRules.length; r++) {
      const rule = filterRules[r];
      const field = rule.filterField;
      const keyword = rule.filterKeyword;
      const matchType = rule.filterMatchType || 'contains';
      
      // Get the field value from the item
      if (Object.keys(item).indexOf(field) !== -1) {
        const fieldValue = item[field];
        
        if (checkMatch(fieldValue, keyword, matchType, filterCaseSensitive)) {
          logToConsole('sGTM Items Transformer: Dropping item - field "' + field + '" matched "' + keyword + '"');
          return false; // Drop this item
        }
      }
    }
    return true; // Keep this item
  });
}

// ============================================
// STEP 1.5: PARAMETER ACTIONS (Drop or Replace specific parameters)
// ============================================
if (data.enableParameterActions) {
  const actionCaseSensitive = data.parameterActionCaseSensitive || false;
  const dropRules = getType(data.parameterDropRules) === 'array' ? data.parameterDropRules : [];
  const replaceRules = getType(data.parameterReplaceRules) === 'array' ? data.parameterReplaceRules : [];
  const dropEmptyEnabled = data.dropEmptyParams || false;
  const dropEmptySpecific = data.dropEmptySpecificParams ? splitString(data.dropEmptySpecificParams, ',') : [];
  
  // Helper function to check if a value is empty (empty string or whitespace only)
  const isEmptyValue = function(value) {
    if (value === null || value === undefined) {
      return false; // null/undefined is NOT considered "empty string"
    }
    if (getType(value) !== 'string') {
      return false; // non-strings are not empty
    }
    return trim(value) === '';
  };
  
  if (dropRules.length > 0 || replaceRules.length > 0 || dropEmptyEnabled) {
    workingArray = workingArray.map(function(item) {
      // Track which parameters to drop
      const paramsToDrop = [];
      
      // STEP 1.5a: Drop empty parameters
      if (dropEmptyEnabled) {
        const itemKeys = Object.keys(item);
        for (let k = 0; k < itemKeys.length; k++) {
          const key = itemKeys[k];
          const value = item[key];
          
          // Check if we should consider this key
          let shouldCheck = true;
          if (dropEmptySpecific.length > 0) {
            // Only check specific parameters
            shouldCheck = false;
            for (let s = 0; s < dropEmptySpecific.length; s++) {
              if (key === dropEmptySpecific[s]) {
                shouldCheck = true;
                break;
              }
            }
          }
          
          if (shouldCheck && isEmptyValue(value)) {
            logToConsole('sGTM Items Transformer: Dropping empty parameter "' + key + '"');
            paramsToDrop.push(key);
          }
        }
      }
      
      // Helper function to check match with regex support
      const checkRuleMatch = function(fieldValue, keyword, matchType) {
        if (matchType === 'regex') {
          const flags = actionCaseSensitive ? '' : 'i';
          const regex = createRegex(keyword, flags);
          if (regex !== null) {
            return testRegex(regex, makeString(fieldValue));
          } else {
            logToConsole('sGTM Items Transformer: Invalid regex pattern: ' + keyword);
            return false;
          }
        } else {
          return checkMatch(fieldValue, keyword, matchType, actionCaseSensitive);
        }
      };
      
      // STEP 1.5b: Process conditional DROP rules
      for (let r = 0; r < dropRules.length; r++) {
        const rule = dropRules[r];
        const checkField = rule.checkField;
        const checkKeyword = rule.checkKeyword;
        const checkMatchType = rule.checkMatchType || 'contains';
        const targetParameter = rule.targetParameter;
        
        if (Object.keys(item).indexOf(checkField) !== -1) {
          const fieldValue = item[checkField];
          
          if (checkRuleMatch(fieldValue, checkKeyword, checkMatchType)) {
            if (Object.keys(item).indexOf(targetParameter) !== -1) {
              logToConsole('sGTM Items Transformer: Dropping parameter "' + targetParameter + '" - matched on "' + checkField + '"');
              paramsToDrop.push(targetParameter);
            }
          }
        }
      }
      
      // Process REPLACE rules
      for (let r = 0; r < replaceRules.length; r++) {
        const rule = replaceRules[r];
        const checkField = rule.checkField;
        const checkKeyword = rule.checkKeyword;
        const checkMatchType = rule.checkMatchType || 'contains';
        const targetParameter = rule.targetParameter;
        const replacementValue = rule.replacementValue || '';
        
        if (Object.keys(item).indexOf(checkField) !== -1) {
          const fieldValue = item[checkField];
          
          if (checkRuleMatch(fieldValue, checkKeyword, checkMatchType)) {
            logToConsole('sGTM Items Transformer: Replacing parameter "' + targetParameter + '" with "' + replacementValue + '"');
            item[targetParameter] = replacementValue;
          }
        }
      }
      
      // If there are parameters to drop, create a new object without them
      if (paramsToDrop.length > 0) {
        const newItem = {};
        const itemKeys = Object.keys(item);
        for (let k = 0; k < itemKeys.length; k++) {
          const key = itemKeys[k];
          let shouldKeep = true;
          for (let d = 0; d < paramsToDrop.length; d++) {
            if (key === paramsToDrop[d]) {
              shouldKeep = false;
              break;
            }
          }
          if (shouldKeep) {
            newItem[key] = item[key];
          }
        }
        return newItem;
      }
      
      return item;
    });
  }
}

// ============================================
// STEP 2: TRANSFORM VALUES (Find and replace within values)
// ============================================
if (data.enableValueTransform && getType(data.valueTransformRules) === 'array' && data.valueTransformRules.length > 0) {
  const transformRules = data.valueTransformRules;
  const transformCaseSensitive = data.transformCaseSensitive || false;
  const useFieldRegex = data.transformFieldRegex || false;
  
  workingArray = workingArray.map(function(item) {
    const itemKeys = Object.keys(item);
    
    for (let r = 0; r < transformRules.length; r++) {
      const rule = transformRules[r];
      const fieldPattern = rule.transformField;
      const findValue = rule.findValue;
      const replaceValue = rule.replaceValue || ''; // Empty string if not specified
      const useRegexForFind = rule.useRegex === true || rule.useRegex === 'true';
      
      // Iterate through all item keys to find matching fields
      for (let k = 0; k < itemKeys.length; k++) {
        const fieldName = itemKeys[k];
        
        // Check if this field matches the pattern
        if (fieldMatches(fieldName, fieldPattern, useFieldRegex, transformCaseSensitive)) {
          const currentValue = item[fieldName];
          
          if (getType(currentValue) === 'string') {
            // Perform the replacement (regex or plain text)
            if (useRegexForFind) {
              item[fieldName] = replaceWithRegex(currentValue, findValue, replaceValue, transformCaseSensitive);
            } else {
              item[fieldName] = replaceAll(currentValue, findValue, replaceValue, transformCaseSensitive);
            }
          }
        }
      }
    }
    return item;
  });
}

// ============================================
// STEP 3: KEY MAPPING (Rename keys)
// ============================================
if (data.enableKeyMapping && getType(data.attrArrayTransformation) === 'array' && data.attrArrayTransformation.length > 0) {
  const keyMapping = makeTableMap(data.attrArrayTransformation, 'exAttrKey', 'newAttrKey');
  const keepUnmappedKeys = data.keepUnmappedKeys !== false; // Default to true
  
  if (keyMapping) {
    workingArray = workingArray.map(function(item) {
      const transformedItem = {};
      const itemKeys = Object.keys(item);
      
      for (let k = 0; k < itemKeys.length; k++) {
        const originalKey = itemKeys[k];
        
        // Check if this key has a mapping
        if (Object.keys(keyMapping).indexOf(originalKey) !== -1) {
          // Use the mapped key name
          const newKey = keyMapping[originalKey];
          transformedItem[newKey] = item[originalKey];
        } else if (keepUnmappedKeys) {
          // Keep the original key if unmapped keys should be preserved
          transformedItem[originalKey] = item[originalKey];
        }
        // If keepUnmappedKeys is false and no mapping exists, the key is dropped
      }
      
      return transformedItem;
    });
  }
}

// ============================================
// STEP 4: DATA TYPE FORMATTING
// ============================================
const formatNumber = data.enableNumberFormat;
const formatInteger = data.enableIntegerFormat;
const formatString = data.enableStringFormat;

const numberKeys = formatNumber && data.numberKeys ? splitString(data.numberKeys, ',') : [];
const integerKeys = formatInteger && data.integerKeys ? splitString(data.integerKeys, ',') : [];
const stringKeys = formatString && data.stringKeys ? splitString(data.stringKeys, ',') : [];

if (numberKeys.length > 0 || integerKeys.length > 0 || stringKeys.length > 0) {
  workingArray = workingArray.map(function(item) {
    const itemKeys = Object.keys(item);
    
    for (let k = 0; k < itemKeys.length; k++) {
      const key = itemKeys[k];
      
      // Check and apply number formatting
      for (let n = 0; n < numberKeys.length; n++) {
        if (key === numberKeys[n]) {
          item[key] = makeNumber(item[key]);
          break;
        }
      }
      
      // Check and apply integer formatting
      for (let i = 0; i < integerKeys.length; i++) {
        if (key === integerKeys[i]) {
          item[key] = makeInteger(item[key]);
          break;
        }
      }
      
      // Check and apply string formatting
      for (let s = 0; s < stringKeys.length; s++) {
        if (key === stringKeys[s]) {
          item[key] = makeString(item[key]);
          break;
        }
      }
    }
    
    return item;
  });
}

// ============================================
// STEP 5: ADD STATIC KEY-VALUE PAIRS
// ============================================
if (getType(data.staticKeysValue) === 'array' && data.staticKeysValue.length > 0) {
  const staticKeyMapping = makeTableMap(data.staticKeysValue, 'staticAttrKey', 'staticAttrValue');
  
  if (staticKeyMapping) {
    const staticKeys = Object.keys(staticKeyMapping);
    
    workingArray = workingArray.map(function(item) {
      for (let s = 0; s < staticKeys.length; s++) {
        const staticKey = staticKeys[s];
        if (staticKeyMapping[staticKey] !== undefined) {
          item[staticKey] = staticKeyMapping[staticKey];
        }
      }
      return item;
    });
  }
}

// Return the transformed array
return workingArray;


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

This template is designed for Google Tag Manager Server-Side containers.

Features:
1. ITEM FILTERING: Drop entire items from the array if they contain specific keywords
   - Supports multiple match types: Contains, Equals, Starts With, Ends With
   - Case-sensitive or case-insensitive matching
   - Example: Drop all items where item_name contains "Medications"

2. PARAMETER ACTIONS: Drop or Replace specific parameters based on conditions
   - Check a field for a keyword, then perform an action on a target parameter
   - Actions available: DROP (remove parameter) or REPLACE (set new value)
   - The item stays in the array, only the target parameter is affected
   - Example 1: If item_name contains "Medication", DROP item_name
   - Example 2: If item_name contains "Medication", REPLACE item_link with "https://homepage.com"

3. VALUE TRANSFORMATION: Replace words/phrases within item field values
   - Find and replace any word in specified fields
   - Case-sensitive or case-insensitive replacement
   - REGEX SUPPORT: Enable regex for powerful pattern matching
     - Per-rule regex toggle in the "Use Regex" column
     - Field regex matching: Match multiple fields with patterns like "item_.*"
   - Example: Replace "Medications" with "Health Products" in item_name

4. KEY MAPPING: Rename attribute keys
   - Map GA4 keys to custom keys (e.g., item_name -> product_name)
   - Option to keep or discard unmapped keys

5. DATA TYPE FORMATTING: Ensure correct data types
   - Format values as numbers, integers, or strings
   - Useful for ensuring price is a number, quantity is an integer, etc.

6. STATIC KEY-VALUE PAIRS: Add static values to all items
   - Useful for adding custom dimensions or fixed values

Regex Notes (uses Re2 syntax):
- Uses Google Re2 regex engine (not JavaScript regex)
- Common patterns: .* (any chars), ^start, end$, [a-z], \d (digit), \w (word char)
- Flags: g (global), i (case-insensitive) are applied automatically based on settings

Created on 2/15/2025, 8:02:40 AM
Updated on 11/25/2025 - Converted to Server-Side with filtering and value transformation features
Updated on 11/25/2025 - Added regex support for value transformation
Updated on 11/25/2025 - Added Parameter Actions (drop/replace specific parameters conditionally)