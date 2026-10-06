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
  "displayName": "sGTM Event Name Transformer",
  "description": "Change the event name based on parameter conditions. Transform event names when a specific parameter exists (regardless of value) OR when a parameter has a specific value. Supports multiple rules with priority ordering.",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "eventNameSource",
    "displayName": "Original Event Name Source",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "auto",
        "displayValue": "Auto-detect (event_name from Event Data)"
      },
      {
        "value": "custom",
        "displayValue": "Custom Variable"
      }
    ],
    "simpleValueType": true,
    "help": "Choose how to get the original event name. Auto-detect uses getEventData('event_name').",
    "defaultValue": "auto"
  },
  {
    "type": "TEXT",
    "name": "customEventName",
    "displayName": "Event Name Variable",
    "simpleValueType": true,
    "valueHint": "Example: {{Event Name}}",
    "help": "Enter a variable that returns the current event name.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ],
    "enablingConditions": [
      {
        "paramName": "eventNameSource",
        "paramValue": "custom",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "paramExistsGroup",
    "displayName": "Transform When Parameter EXISTS (Any Value)",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableParamExistsRules",
        "checkboxText": "Enable parameter existence rules",
        "simpleValueType": true,
        "help": "When enabled, the event name will be changed if a specified parameter exists in the event data, regardless of its value."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "paramExistsRules",
        "displayName": "Parameter Existence Rules",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "IF Event Name Equals",
            "name": "sourceEventName",
            "type": "TEXT",
            "valueHint": "e.g., view_cart (leave blank for any)",
            "isUnique": false
          },
          {
            "defaultValue": "",
            "displayName": "AND Parameter Exists",
            "name": "parameterName",
            "type": "TEXT",
            "valueHint": "e.g., event_action",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "→ Change Event Name To",
            "name": "newEventName",
            "type": "TEXT",
            "valueHint": "e.g., cart_updated",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "help": "Define rules to change event name when a parameter EXISTS (regardless of value). Leave 'IF Event Name Equals' blank to apply to any event. First matching rule wins.",
        "newRowButtonText": "Add Rule",
        "enablingConditions": [
          {
            "paramName": "enableParamExistsRules",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Change the event name when a specific parameter exists in the event data, regardless of its value."
  },
  {
    "type": "GROUP",
    "name": "paramValueGroup",
    "displayName": "Transform When Parameter Has SPECIFIC VALUE",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableParamValueRules",
        "checkboxText": "Enable parameter value rules",
        "simpleValueType": true,
        "help": "When enabled, the event name will be changed if a specified parameter has a specific value."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "paramValueRules",
        "displayName": "Parameter Value Rules",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "IF Event Name Equals",
            "name": "sourceEventName",
            "type": "TEXT",
            "valueHint": "e.g., view_cart (leave blank for any)",
            "isUnique": false
          },
          {
            "defaultValue": "",
            "displayName": "AND Parameter",
            "name": "parameterName",
            "type": "TEXT",
            "valueHint": "e.g., event_action",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "equals",
            "displayName": "Match Type",
            "name": "matchType",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "equals",
                "displayValue": "Equals"
              },
              {
                "value": "contains",
                "displayValue": "Contains"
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
            "displayName": "Value",
            "name": "parameterValue",
            "type": "TEXT",
            "valueHint": "e.g., update",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "→ Change Event Name To",
            "name": "newEventName",
            "type": "TEXT",
            "valueHint": "e.g., cart_updated",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "help": "Define rules to change event name when a parameter has a SPECIFIC VALUE. Leave 'IF Event Name Equals' blank to apply to any event. First matching rule wins.",
        "newRowButtonText": "Add Rule",
        "enablingConditions": [
          {
            "paramName": "enableParamValueRules",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "valueCaseSensitive",
        "checkboxText": "Case-sensitive value matching",
        "simpleValueType": true,
        "help": "When enabled, value matching will be case-sensitive.",
        "enablingConditions": [
          {
            "paramName": "enableParamValueRules",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Change the event name when a specific parameter has a specific value."
  },
  {
    "type": "GROUP",
    "name": "priorityGroup",
    "displayName": "Rule Priority",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SELECT",
        "name": "rulePriority",
        "displayName": "Which rules take priority?",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "valueFirst",
            "displayValue": "Parameter VALUE rules first (more specific)"
          },
          {
            "value": "existsFirst",
            "displayValue": "Parameter EXISTS rules first"
          }
        ],
        "simpleValueType": true,
        "help": "Choose which type of rules should be checked first. 'Parameter VALUE rules first' is recommended as they are more specific.",
        "defaultValue": "valueFirst"
      }
    ],
    "help": "Configure rule evaluation priority when both types of rules are enabled."
  }
]


___SANDBOXED_JS_FOR_SERVER___

const getType = require('getType');
const makeString = require('makeString');
const getEventData = require('getEventData');
const getAllEventData = require('getAllEventData');
const logToConsole = require('logToConsole');
const createRegex = require('createRegex');
const testRegex = require('testRegex');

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
 * Helper function: Check if a string matches based on match type
 */
const checkMatch = function(value, keyword, matchType, caseSensitive) {
  if (value === null || value === undefined) {
    return false;
  }
  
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
  } else if (matchType === 'regex') {
    const flags = caseSensitive ? '' : 'i';
    const regex = createRegex(keyword, flags);
    if (regex !== null) {
      return testRegex(regex, value);
    } else {
      logToConsole('sGTM Event Name Transformer: Invalid regex pattern: ' + keyword);
      return false;
    }
  }
  return false;
};

/**
 * Helper function: Check if event name matches (or if rule applies to any event)
 */
const eventNameMatches = function(currentEventName, ruleEventName) {
  // If rule event name is empty or blank, it applies to any event
  if (!ruleEventName || trim(ruleEventName) === '') {
    return true;
  }
  // Otherwise, exact match (case-sensitive for event names)
  return currentEventName === ruleEventName;
};

// ============================================
// MAIN LOGIC
// ============================================

// Get the current event name
let currentEventName;
if (data.eventNameSource === 'custom') {
  currentEventName = data.customEventName;
} else {
  currentEventName = getEventData('event_name');
}

// If no event name, return undefined
if (!currentEventName) {
  logToConsole('sGTM Event Name Transformer: No event name found');
  return undefined;
}

// Get all event data to check for parameters
const allEventData = getAllEventData();

if (getType(allEventData) !== 'object') {
  logToConsole('sGTM Event Name Transformer: Could not get event data');
  return currentEventName;
}

// Determine rule priority
const valueFirst = data.rulePriority !== 'existsFirst';

/**
 * Check Parameter EXISTS rules
 */
const checkExistsRules = function() {
  if (!data.enableParamExistsRules || getType(data.paramExistsRules) !== 'array') {
    return null;
  }
  
  const rules = data.paramExistsRules;
  
  for (let i = 0; i < rules.length; i++) {
    const rule = rules[i];
    const ruleEventName = rule.sourceEventName;
    const paramName = rule.parameterName;
    const newEventName = rule.newEventName;
    
    // Check if this rule applies to the current event
    if (!eventNameMatches(currentEventName, ruleEventName)) {
      continue;
    }
    
    // Check if the parameter exists in the event data
    const paramValue = allEventData[paramName];
    
    if (paramValue !== undefined && paramValue !== null) {
      logToConsole('sGTM Event Name Transformer: Parameter "' + paramName + '" exists. Changing "' + currentEventName + '" to "' + newEventName + '"');
      return newEventName;
    }
  }
  
  return null;
};

/**
 * Check Parameter VALUE rules
 */
const checkValueRules = function() {
  if (!data.enableParamValueRules || getType(data.paramValueRules) !== 'array') {
    return null;
  }
  
  const rules = data.paramValueRules;
  const caseSensitive = data.valueCaseSensitive || false;
  
  for (let i = 0; i < rules.length; i++) {
    const rule = rules[i];
    const ruleEventName = rule.sourceEventName;
    const paramName = rule.parameterName;
    const matchType = rule.matchType || 'equals';
    const expectedValue = rule.parameterValue;
    const newEventName = rule.newEventName;
    
    // Check if this rule applies to the current event
    if (!eventNameMatches(currentEventName, ruleEventName)) {
      continue;
    }
    
    // Get the parameter value from event data
    const actualValue = allEventData[paramName];
    
    // Check if the value matches
    if (checkMatch(actualValue, expectedValue, matchType, caseSensitive)) {
      logToConsole('sGTM Event Name Transformer: Parameter "' + paramName + '" ' + matchType + ' "' + expectedValue + '". Changing "' + currentEventName + '" to "' + newEventName + '"');
      return newEventName;
    }
  }
  
  return null;
};

// Apply rules based on priority
let newEventName = null;

if (valueFirst) {
  // Check value rules first (more specific), then exists rules
  newEventName = checkValueRules();
  if (newEventName === null) {
    newEventName = checkExistsRules();
  }
} else {
  // Check exists rules first, then value rules
  newEventName = checkExistsRules();
  if (newEventName === null) {
    newEventName = checkValueRules();
  }
}

// Return the new event name if a rule matched, otherwise return original
if (newEventName !== null) {
  return newEventName;
}

return currentEventName;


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

sGTM Event Name Transformer Template

This template allows you to dynamically change the event name based on parameter conditions.

FEATURES:

1. PARAMETER EXISTS RULES
   - Change event name when a specific parameter exists (regardless of its value)
   - Example: If "view_cart" has parameter "event_action" → change to "cart_interaction"
   - Leave "IF Event Name Equals" blank to apply to any event

2. PARAMETER VALUE RULES
   - Change event name when a parameter has a specific value
   - Supports multiple match types: Equals, Contains, Starts With, Ends With, Regex
   - Example: If "view_cart" has "event_action" = "update" → change to "cart_updated"
   - Case-sensitive or case-insensitive matching

3. RULE PRIORITY
   - Choose which rules take priority when both types are enabled
   - Default: Parameter VALUE rules first (more specific)

USE CASES:

- Transform "view_cart" to "cart_updated" when event_action = "update"
- Transform any event with "transaction_id" parameter to include "_confirmed" suffix
- Normalize event names based on custom parameters from your data layer
- Handle app vs web event naming differences

USAGE:

1. Create a new Variable using this template
2. Configure your rules (EXISTS and/or VALUE based)
3. Use the variable output as the Event Name in your tags
4. Or use it in a transformation to modify the event before it reaches tags

Created on 12/4/2025
