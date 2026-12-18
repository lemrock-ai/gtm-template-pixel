___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community Template Gallery Developer Terms of Service available at https://developers.google.com/tag-manager/gallery-tos (or such other URL as Google may provide), as modified from time to time.

___INFO___

{
  "type": "TAG",
  "id": "cvt_lemrock_pixel",
  "version": 1,
  "securityGroups": [],
  "categories": ["ADVERTISING", "CONVERSIONS"],
  "displayName": "Lemrock Pixel",
  "brand": {
    "id": "lemrock",
    "displayName": "Lemrock",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAACcUlEQVR42u2ZO4vUUBiGn8xkHMVLuZ29xSKDgiLoL1C84AUviyBYWYij+Ce0FKxsLAWxsLTYZrFSu620EFEQFywUUZlLYvMeDDGTy0ySTdzvgWGGzOTke95zCTkDhmEYhmEYhmEYhmEYxtbCK+k38xDWVH/4P3Zct6yO8XJcaBsQlNzzHbX7veC5Hb27erbrs5fy+xEwndWgn3J8AtwA7gI/gF4J8q7wncBN4JmKDAqKHwVuAwPVmRTAGNgF3AceRJxyBeAaXAL2VjCEhznl4+JH1CFnClxrKW20+xknjzVkRwuOgFAFBMB14HGGfJL4EDgXEZlmTOGxptk4rTA/xxrhqaDOAsO+qxCvAk9mDccC4h21mTVtvKx1zqdaAhXyE7gEPJ8hHxc/DNyZU7wQVQYwVbHfgAvAiwT5uPghLW7nI99VIl51AE7+qxastZh8XPygFrfaxKsMwMl/Bk4BryLySeJD4GJEdKLPXWrAr0j+A3ACWNc1gtiqf0BDPUncp0b8CuTfSf6tbp3TiPhA4pc3W7zsACZqax04CbzXPXgUEb8l8V4TxMsMwMm/AU4Dn3R8BCzrdnalaeJlBeDkXwJngS86vqweXwH6TRQvIwAnvwocB34D+/WQ03jxRQMIdO5T3bv3aXFbAXa0QXyRANwt7RFwD3gIXNOzeWvE5w3APdWtAb+A18CeNorPG4CnEAbAsTaLLzIFPGB3ZCuqleJ5Awj1CmZsXrjvm0iQp76sAHrq5X4LO7cfcSgcgEttA/hIeZuideI2RTdiTv/M5zSq2Bavk8xt8S3PZv41VhehdbNhGIZhGIZhGIZhGIbxlz/oPpDmAx4G3QAAAABJRU5ErkJggg=="
  },
  "description": "Loads the Lemrock Pixel and reports a funnel event (contents viewed, items added, checkout started, order created) for visitors who arrived from a Lemrock ad.",
  "containerContexts": ["WEB"]
}

___TEMPLATE_PARAMETERS___

[
  {
    "type": "GROUP",
    "name": "pixelSettings",
    "displayName": "Pixel setup",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "pixelId",
        "displayName": "Pixel ID",
        "simpleValueType": true,
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "help": "The Pixel ID Lemrock gave you, starting with lr_px_. Use the same one in every Lemrock Pixel tag.",
        "alwaysInSummary": true
      },
      {
        "type": "CHECKBOX",
        "name": "enableDebug",
        "checkboxText": "Print what the pixel does to the browser console",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Leave this off. Check it if Lemrock support asks you to, so they can see what the pixel does on your live site. GTM Preview turns it on by itself."
      },
      {
        "type": "GROUP",
        "name": "userData",
        "displayName": "User data (optional)",
        "groupStyle": "ZIPPY_OPEN_ON_PARAM",
        "subParams": [
          {
            "type": "LABEL",
            "name": "userDataLabel",
            "displayName": "Hashed identifiers that match a conversion when the click token is lost."
          },
          {
            "type": "TEXT",
            "name": "emailSha256",
            "displayName": "Email SHA-256",
            "simpleValueType": true,
            "help": "The SHA-256 of the email, trimmed and lower-cased before hashing, as 64 lowercase hex characters. Never the email itself: Lemrock refuses an event carrying a raw value. Applies to events on the same page only. Fill it on every page where the visitor is known, such as the order confirmation page."
          },
          {
            "type": "TEXT",
            "name": "phoneNumberSha256",
            "displayName": "Phone SHA-256",
            "simpleValueType": true,
            "help": "The SHA-256 of the phone number with its country code and digits only (no +, leading zeroes or punctuation), as 64 lowercase hex characters. Never the number itself. Applies to events on the same page only, like the email."
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "sendEvent",
        "checkboxText": "Send a measurement event when this tag fires",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Clear this for a tag that only loads the pixel. Add one such tag on an All Pages trigger: the pixel stores the visitor's click token when it loads and, for a visitor who holds one, reports the page load itself, so a landing page needs no event tag."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "eventSettings",
    "displayName": "Event",
    "groupStyle": "ZIPPY_OPEN",
    "enablingConditions": [
      {
        "paramName": "sendEvent",
        "paramValue": true,
        "type": "EQUALS"
      }
    ],
    "subParams": [
      {
        "type": "SELECT",
        "name": "eventName",
        "displayName": "Event",
        "simpleValueType": true,
        "defaultValue": "contents_viewed",
        "alwaysInSummary": true,
        "selectItems": [
          {
            "value": "contents_viewed",
            "displayValue": "Contents viewed"
          },
          {
            "value": "items_added",
            "displayValue": "Items added"
          },
          {
            "value": "checkout_started",
            "displayValue": "Checkout started"
          },
          {
            "value": "order_created",
            "displayValue": "Order created"
          }
        ],
        "help": "The funnel step this tag reports."
      },
      {
        "type": "TEXT",
        "name": "eventId",
        "displayName": "Event ID",
        "simpleValueType": true,
        "help": "Optional. The order id, or another id stable across retries, so one conversion is not counted twice. Blank lets the pixel generate one."
      },
      {
        "type": "SELECT",
        "name": "amountFormat",
        "displayName": "Amount format",
        "simpleValueType": true,
        "defaultValue": "currency_units",
        "selectItems": [
          {
            "value": "currency_units",
            "displayValue": "Currency units: enter 25.99 for €25.99"
          },
          {
            "value": "cents",
            "displayValue": "Cents: enter 2599 for €25.99"
          }
        ],
        "help": "How you write the Amount fields below. Cents sends them unchanged. Currency units multiplies them by 100, so 25.99 is sent as 2599. For currencies without cents (JPY, XOF, XPF…), choose Cents and enter the price as-is."
      },
      {
        "type": "TEXT",
        "name": "amount",
        "displayName": "Amount",
        "simpleValueType": true,
        "help": "Optional. The event value, in the format chosen in \"Amount format\". Requires Currency."
      },
      {
        "type": "TEXT",
        "name": "currency",
        "displayName": "Currency",
        "simpleValueType": true,
        "help": "Three-letter ISO 4217 code such as EUR. Required when Amount is set."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "contents",
        "displayName": "Contents",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "ID",
            "name": "id",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Name",
            "name": "name",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Quantity",
            "name": "quantity",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Amount",
            "name": "amount",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Currency",
            "name": "currency",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add an item",
        "help": "Optional. The items this event is about. Quantity is a whole number; Amount uses the format chosen in \"Amount format\"."
      }
    ]
  }
]

___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const createArgumentsQueue = require('createArgumentsQueue');
const getContainerVersion = require('getContainerVersion');
const getUrl = require('getUrl');
const injectScript = require('injectScript');
const logToConsole = require('logToConsole');
const makeInteger = require('makeInteger');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const Math = require('Math');

const PIXEL_URL = 'https://cdn.lemrock.com/scripts/pixel/latest/pixel.js';
const CACHE_TOKEN = 'lemrock_pixel';
const GTM_SANDBOX_HOST = 'gtm-msr.appspot.com';

const containerVersion = getContainerVersion() || {};
const debugEnabled =
  data.enableDebug === true ||
  containerVersion.debugMode === true ||
  containerVersion.previewMode === true;
const amountsInCents = data.amountFormat === 'cents';

const hasValue = value => value !== undefined && value !== null && makeString(value).trim() !== '';

const isDigits = value => {
  const text = makeString(value);
  if (text.length === 0) {
    return false;
  }
  for (let i = 0; i < text.length; i += 1) {
    if ('0123456789'.indexOf(text.charAt(i)) < 0) {
      return false;
    }
  }
  return true;
};

const isDecimal = value => {
  const parts = makeString(value).split('.');
  if (parts.length > 2 || !isDigits(parts[0])) {
    return false;
  }
  return parts.length === 1 || isDigits(parts[1]);
};

const isAmount = value => (amountsInCents ? isDigits(value) : isDecimal(value));

const AMOUNT_FORMAT = amountsInCents
  ? 'a whole number in the currency\'s minor unit, such as 2599 for 25.99, because "Amount format" is set to Cents'
  : 'a number with a dot for decimals, such as 25.99, because "Amount format" is set to Currency units';

const hasAnyValue = row => {
  if (!row) {
    return false;
  }
  for (const key in row) {
    if (hasValue(row[key])) {
      return true;
    }
  }
  return false;
};

const addString = (target, key, value) => {
  if (hasValue(value)) {
    target[key] = makeString(value).trim();
  }
};

const addInteger = (target, key, value) => {
  if (hasValue(value)) {
    target[key] = makeInteger(value);
  }
};

const addAmount = (target, key, value) => {
  if (hasValue(value)) {
    target[key] = amountsInCents ? makeInteger(value) : Math.round(makeNumber(value) * 100);
  }
};

const callLemrock = (command, arg1, arg2, arg3) => {
  if (copyFromWindow('lemrock')) {
    callInWindow('lemrock', command, arg1, arg2, arg3);
    return;
  }

  createArgumentsQueue('lemrock', 'lemrock.q')(command, arg1, arg2, arg3);
};

const buildInitConfig = () => {
  const initConfig = {
    pixelId: makeString(data.pixelId).trim(),
    integration: 'gtm'
  };
  if (debugEnabled) {
    initConfig.debug = true;
  }
  const user = {};
  addString(user, 'email_sha256', data.emailSha256);
  addString(user, 'phone_number_sha256', data.phoneNumberSha256);
  if (hasAnyValue(user)) {
    initConfig.user = user;
  }
  return initConfig;
};

const buildContents = () => {
  const rows = data.contents || [];
  const contents = [];
  for (let i = 0; i < rows.length; i += 1) {
    const row = rows[i];
    if (!hasAnyValue(row)) {
      continue;
    }
    const content = {};
    addString(content, 'id', row.id);
    addString(content, 'name', row.name);
    addInteger(content, 'quantity', row.quantity);
    addAmount(content, 'amount', row.amount);
    addString(content, 'currency', row.currency);
    contents.push(content);
  }
  return contents;
};

const buildEventData = () => {
  const eventData = {
    type: 'contents'
  };
  addAmount(eventData, 'amount', data.amount);
  addString(eventData, 'currency', data.currency);
  const contents = buildContents();
  if (contents.length > 0) {
    eventData.contents = contents;
  }
  return eventData;
};

const buildEventOptions = () => {
  if (!hasValue(data.eventId)) {
    return undefined;
  }
  return {event_id: makeString(data.eventId).trim()};
};

const validate = () => {
  if (data.sendEvent !== true) {
    return null;
  }

  if (hasValue(data.amount) && !isAmount(data.amount)) {
    return 'Amount must be ' + AMOUNT_FORMAT + '.';
  }

  if (hasValue(data.amount) && !hasValue(data.currency)) {
    return 'Amount requires Currency, a three-letter ISO 4217 code such as EUR.';
  }

  const rows = data.contents || [];
  for (let i = 0; i < rows.length; i += 1) {
    const row = rows[i];
    if (!hasAnyValue(row)) {
      continue;
    }
    if (hasValue(row.quantity) && !isDigits(row.quantity)) {
      return 'Contents: Quantity must be a whole number.';
    }
    if (hasValue(row.amount) && !isAmount(row.amount)) {
      return 'Contents: Amount must be ' + AMOUNT_FORMAT + '.';
    }
  }

  return null;
};

const fail = message => {
  logToConsole('[Lemrock Pixel] GTM tag not sent: ' + message);
  data.gtmOnFailure();
};

if (getUrl('host') === GTM_SANDBOX_HOST) {
  logToConsole('[Lemrock Pixel] GTM tag not sent: ' + GTM_SANDBOX_HOST + ' is a Google Tag Manager sandbox, not a page visitors see');
  data.gtmOnSuccess();
  return;
}

const validationError = validate();
if (validationError) {
  fail(validationError);
  return;
}

callLemrock('init', buildInitConfig());

if (data.sendEvent === true) {
  callLemrock('measure', data.eventName, buildEventData(), buildEventOptions());
}

injectScript(PIXEL_URL, data.gtmOnSuccess, () => fail('failed to load ' + PIXEL_URL), CACHE_TOKEN);


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_container_data",
        "versionId": "1"
      },
      "param": []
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
            "string": "all"
          }
        }
      ]
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "lemrock"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "lemrock.q"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://cdn.lemrock.com/scripts/pixel/latest/pixel.js"
              }
            ]
          }
        }
      ]
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_url",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urlParts",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "host",
          "value": {
            "type": 8,
            "boolean": true
          }
        }
      ]
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: queues init and an order with its contents, then loads the pixel
  code: |-
    const queued = [];
    let injectedUrl;
    let injectedCacheToken;

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', path => {
      assertThat(path).isEqualTo('lemrock');
      return undefined;
    });
    mock('createArgumentsQueue', (fnKey, arrayKey) => {
      assertThat(fnKey).isEqualTo('lemrock');
      assertThat(arrayKey).isEqualTo('lemrock.q');
      return (command, arg1, arg2, arg3) => {
        queued.push([command, arg1, arg2, arg3]);
      };
    });
    mock('injectScript', (url, onSuccess, onFailure, cacheToken) => {
      injectedUrl = url;
      injectedCacheToken = cacheToken;
      onSuccess();
    });

    runCode({
      pixelId: ' lr_px_test ',
      sendEvent: true,
      eventName: 'order_created',
      eventId: 'order-12345',
      amount: '129',
      currency: 'eur',
      contents: [
        {id: 'sku_trail_01', name: 'Trail runner', quantity: '1', amount: '129', currency: 'EUR'},
        {id: '', name: '', quantity: '', amount: '', currency: ''}
      ]
    });

    assertThat(queued).hasLength(2);
    assertThat(queued[0][0]).isEqualTo('init');
    assertThat(queued[0][1]).isEqualTo({pixelId: 'lr_px_test', integration: 'gtm'});
    assertThat(queued[1][0]).isEqualTo('measure');
    assertThat(queued[1][1]).isEqualTo('order_created');
    assertThat(queued[1][2]).isEqualTo({
      type: 'contents',
      amount: 12900,
      currency: 'eur',
      contents: [{id: 'sku_trail_01', name: 'Trail runner', quantity: 1, amount: 12900, currency: 'EUR'}]
    });
    assertThat(queued[1][3]).isEqualTo({event_id: 'order-12345'});
    assertThat(injectedUrl).isEqualTo('https://cdn.lemrock.com/scripts/pixel/latest/pixel.js');
    assertThat(injectedCacheToken).isEqualTo('lemrock_pixel');
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: a tag that sends no event still loads the pixel, so a landing page stores the click
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1, arg2, arg3) => {
      queued.push([command, arg1, arg2, arg3]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: false
    });

    assertThat(queued).hasLength(1);
    assertThat(queued[0][0]).isEqualTo('init');
    assertApi('gtmOnSuccess').wasCalled();
- name: a measure without event id or amount carries no options
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1, arg2, arg3) => {
      queued.push([command, arg1, arg2, arg3]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'contents_viewed',
      eventId: '',
      amount: '',
      currency: '',
      contents: []
    });

    assertThat(queued[1][0]).isEqualTo('measure');
    assertThat(queued[1][1]).isEqualTo('contents_viewed');
    assertThat(queued[1][2]).isEqualTo({type: 'contents'});
    assertThat(queued[1][3]).isEqualTo(undefined);
- name: with no amount format set, a data layer price in euros is sent in cents
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1, arg2, arg3) => {
      queued.push([command, arg1, arg2, arg3]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'order_created',
      amount: 25.99,
      currency: 'EUR',
      contents: [{id: 'sku_1', quantity: '1', amount: '25.99'}]
    });

    assertThat(queued[1][2]).isEqualTo({
      type: 'contents',
      amount: 2599,
      currency: 'EUR',
      contents: [{id: 'sku_1', quantity: 1, amount: 2599}]
    });
    assertApi('gtmOnSuccess').wasCalled();
- name: in currency units, a whole price is sent times 100
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1, arg2, arg3) => {
      queued.push([command, arg1, arg2, arg3]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'order_created',
      amountFormat: 'currency_units',
      amount: 25,
      currency: 'EUR',
      contents: [{id: 'sku_1', quantity: '1', amount: '25'}]
    });

    assertThat(queued[1][2]).isEqualTo({
      type: 'contents',
      amount: 2500,
      currency: 'EUR',
      contents: [{id: 'sku_1', quantity: 1, amount: 2500}]
    });
    assertApi('gtmOnSuccess').wasCalled();
- name: an amount without a currency is refused before anything is queued, and warned about
  code: |-
    let queuedCount = 0;
    let logged = '';

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => () => { queuedCount += 1; });
    mock('injectScript', () => {});
    mock('logToConsole', message => { logged = message; });

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'order_created',
      amount: '25.99',
      currency: ''
    });

    assertThat(queuedCount).isEqualTo(0);
    assertThat(logged).contains('Currency');
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: a blank currency is refused too, since it is trimmed to nothing before sending
  code: |-
    let queuedCount = 0;
    let logged = '';

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => () => { queuedCount += 1; });
    mock('injectScript', () => {});
    mock('logToConsole', message => { logged = message; });

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'order_created',
      amount: '25.99',
      currency: '  '
    });

    assertThat(queuedCount).isEqualTo(0);
    assertThat(logged).contains('Currency');
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: fields holding only spaces are left out instead of sent empty, and a row of them is dropped
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1, arg2, arg3) => {
      queued.push([command, arg1, arg2, arg3]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      emailSha256: '  ',
      sendEvent: true,
      eventName: 'contents_viewed',
      eventId: '  ',
      amount: '  ',
      currency: '  ',
      contents: [
        {id: 'sku_1', name: ' ', quantity: '  ', amount: '25', currency: '  '},
        {id: ' ', name: ' ', quantity: ' ', amount: ' ', currency: ' '}
      ]
    });

    assertThat(queued[0][1]).isEqualTo({pixelId: 'lr_px_test', integration: 'gtm'});
    assertThat(queued[1][2]).isEqualTo({
      type: 'contents',
      contents: [{id: 'sku_1', amount: 2500}]
    });
    assertThat(queued[1][3]).isEqualTo(undefined);
    assertApi('gtmOnSuccess').wasCalled();
- name: currency units round away the float noise of a computed price
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1, arg2, arg3) => {
      queued.push([command, arg1, arg2, arg3]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'order_created',
      amountFormat: 'currency_units',
      amount: 3 * 8.33,
      currency: 'EUR',
      contents: [{id: 'sku_1', quantity: '3', amount: '8.33'}]
    });

    assertThat(queued[1][2]).isEqualTo({
      type: 'contents',
      amount: 2499,
      currency: 'EUR',
      contents: [{id: 'sku_1', quantity: 3, amount: 833}]
    });
    assertApi('gtmOnSuccess').wasCalled();
- name: in currency units, a price with a comma is refused before anything is queued, and the warning shows the dot
  code: |-
    let queuedCount = 0;
    let logged = '';

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => () => { queuedCount += 1; });
    mock('injectScript', () => {});
    mock('logToConsole', message => { logged = message; });

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'order_created',
      amountFormat: 'currency_units',
      amount: '25,99',
      currency: 'EUR'
    });

    assertThat(queuedCount).isEqualTo(0);
    assertThat(logged).contains('25.99');
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: in cents, whole amounts are sent as they are
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1, arg2, arg3) => {
      queued.push([command, arg1, arg2, arg3]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'order_created',
      amountFormat: 'cents',
      amount: '2599',
      currency: 'EUR',
      contents: [{id: 'sku_1', quantity: '1', amount: 2599}]
    });

    assertThat(queued[1][2]).isEqualTo({
      type: 'contents',
      amount: 2599,
      currency: 'EUR',
      contents: [{id: 'sku_1', quantity: 1, amount: 2599}]
    });
- name: in cents, a decimal amount is refused before anything is queued, and warned about
  code: |-
    let queuedCount = 0;
    let injected = false;
    let logged = '';

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => () => { queuedCount += 1; });
    mock('injectScript', () => { injected = true; });
    mock('logToConsole', message => { logged = message; });

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'order_created',
      amountFormat: 'cents',
      amount: '25.99',
      currency: 'EUR'
    });

    assertThat(queuedCount).isEqualTo(0);
    assertThat(injected).isFalse();
    assertThat(logged).contains('whole number');
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: a decimal quantity on a content row is refused too
  code: |-
    let queuedCount = 0;

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => () => { queuedCount += 1; });
    mock('injectScript', () => {});
    mock('logToConsole', () => {});

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'items_added',
      contents: [{id: 'sku_1', quantity: '1.5'}]
    });

    assertThat(queuedCount).isEqualTo(0);
    assertApi('gtmOnFailure').wasCalled();
- name: a loaded pixel is called directly instead of queued
  code: |-
    const called = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => 'a function');
    mock('createArgumentsQueue', () => {
      fail('createArgumentsQueue must not be called once the pixel is loaded');
    });
    mock('callInWindow', (path, command, arg1, arg2, arg3) => {
      assertThat(path).isEqualTo('lemrock');
      called.push([command, arg1, arg2, arg3]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'items_added'
    });

    assertThat(called).hasLength(2);
    assertThat(called[0][0]).isEqualTo('init');
    assertThat(called[1][0]).isEqualTo('measure');
    assertThat(called[1][1]).isEqualTo('items_added');
- name: GTM Preview turns the pixel's debug on
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: true}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1) => {
      queued.push([command, arg1]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: false
    });

    assertThat(queued[0][1]).isEqualTo({pixelId: 'lr_px_test', integration: 'gtm', debug: true});
- name: the debug checkbox turns the pixel's debug on outside Preview
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1) => {
      queued.push([command, arg1]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: false,
      enableDebug: true
    });

    assertThat(queued[0][1]).isEqualTo({pixelId: 'lr_px_test', integration: 'gtm', debug: true});
- name: init carries the filled identifiers, so they go on the page's events
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1) => {
      queued.push([command, arg1]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: false,
      emailSha256: ' 86e0b9e56c17cc4d12387e1949b85053fbe73bc3ce5a1188713a9d300cc6133d ',
      phoneNumberSha256: ''
    });

    assertThat(queued).hasLength(1);
    assertThat(queued[0][1]).isEqualTo({
      pixelId: 'lr_px_test',
      integration: 'gtm',
      user: {email_sha256: '86e0b9e56c17cc4d12387e1949b85053fbe73bc3ce5a1188713a9d300cc6133d'}
    });
- name: empty identifier fields add no user key, so an event tag does not wipe what an earlier tag set
  code: |-
    const queued = [];

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => (command, arg1) => {
      queued.push([command, arg1]);
    });
    mock('injectScript', (url, onSuccess) => onSuccess());

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: true,
      eventName: 'order_created',
      emailSha256: '',
      phoneNumberSha256: undefined
    });

    assertThat(queued[0][1]).isEqualTo({pixelId: 'lr_px_test', integration: 'gtm'});
- name: a pixel that fails to load fails the tag
  code: |-
    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'shop.example');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => () => {});
    mock('injectScript', (url, onSuccess, onFailure) => onFailure());
    mock('logToConsole', () => {});

    runCode({
      pixelId: 'lr_px_test',
      sendEvent: false
    });

    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: on the GTM sandbox host the tag queues nothing, loads no pixel and still succeeds
  code: |-
    let queuedCount = 0;
    let injected = false;
    let logged = '';

    mock('getContainerVersion', () => ({debugMode: false, previewMode: false}));
    mock('getUrl', () => 'gtm-msr.appspot.com');
    mock('copyFromWindow', () => undefined);
    mock('createArgumentsQueue', () => () => { queuedCount += 1; });
    mock('injectScript', () => { injected = true; });
    mock('logToConsole', message => { logged = message; });

    runCode({
      pixelId: 'lr_px_test',
      emailSha256: 'not-a-hash',
      sendEvent: true,
      eventName: 'order_created',
      eventId: 'order-12345'
    });

    assertApi('getUrl').wasCalledWith('host');
    assertThat(queuedCount).isEqualTo(0);
    assertThat(injected).isFalse();
    assertThat(logged).contains('gtm-msr.appspot.com');
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();


___NOTES___

Lemrock Pixel GTM template. Sandboxed JavaScript, one fixed pixel URL, the lemrock global and its queue as the only globals, the page host as the only part of the URL read, and the pixel's debug narration on during GTM Preview. Each tag calls init then measure the way the snippet does, so the queued order is what the pixel expects. On gtm-msr.appspot.com, a Google Tag Manager sandbox that runs containers outside the advertiser's site, the tag does nothing, so no conversion is reported from a page no visitor saw.
