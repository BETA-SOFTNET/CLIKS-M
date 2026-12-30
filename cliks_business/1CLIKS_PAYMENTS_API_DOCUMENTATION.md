# 1-CLIKS-FE (Personal) — Payments Module API Documentation (with Request Body & Response)

> **Base URL**:  `https://api.cliksbusiness.com/api/v1`
> **Required Headers**:
>
> ```json
> {![alt text](image.png)
>   "Authorization": "Bearer <access_token>",
>   "Content-Type": "application/json"
> }
> ```

---

## 1. `/payments/people` (`pages/People.jsx`)

### 1.1 People / Contacts & Network Requests

- **List People**: `GET /people` → `{ "success": true, "data": [{ "id": 1, "name": "Karthik", "phone": "9876543210", "bnxmail": "karthik@bnxmail.com", "net_balance": 500 }] }`
- **Create Person**: `POST /people`
  - Request Body: `{ "name": "Karthik", "phone": "9876543210", "bnxmail": "karthik@bnxmail.com" }`
  - Response: `{ "success": true, "data": { "id": 1, "name": "Karthik" } }`
- **Update / Delete Person**: `PUT /people/:id` | `DELETE /people/:id`
- **Incoming Connection Requests**: `GET /people/requests/incoming` → `{ "success": true, "data": [...] }`
- **Respond to Connection Request**: `POST /people/requests/:id/respond`
  - Request Body: `{ "action": "accept" }` (`"accept"` | `"reject"`)
  - Response: `{ "success": true }`

### 1.2 Person Transactions & Reminders

- **List Transactions**: `GET /people/:id/transactions` (or `GET /people/transactions`) → `{ "success": true, "data": [...] }`
- **Create Transaction**: `POST /people/:id/transactions`
  - Request Body: `{ "type": "gave", "amount": 500, "date": "2026-12-16", "notes": "Lunch split" }`
  - Response: `{ "success": true, "data": { "id": 21, "amount": 500 } }`
- **Update / Delete Transaction**: `PUT /people/transactions/:id` | `DELETE /people/transactions/:id`
- **Reminders**: `GET /people/reminders` | `POST /people/:id/reminders` (Body: `{ "amount": 500, "due_date": "2026-12-20", "note": "Follow up" }`) | `PUT /people/reminders/:id` | `DELETE /people/reminders/:id`

### 1.3 Financial Groups & Syndicates

- **List Groups**: `GET /people/groups` → `{ "success": true, "data": [{ "id": 10, "name": "Flatmates", "members": [...] }] }`
- **Create Group**: `POST /people/groups`
  - Request Body: `{ "name": "Flatmates", "description": "Monthly rent & utilities" }`
  - Response: `{ "success": true, "data": { "id": 10, "name": "Flatmates" } }`
- **Get Group Details / Delete Group**: `GET /people/groups/:id` | `DELETE /people/groups/:id`
- **Invite / Remove Member**: `POST /people/groups/:id/invite` (Body: `{ "bnxmail": "friend@bnxmail.com" }`) | `DELETE /people/groups/:id/members/:memberId`
- **Group Transactions**: `POST /people/groups/:id/transactions` (Body: `{ "amount": 3000, "description": "Electricity Bill", "paid_by": 1 }`) | `DELETE /people/groups/transactions/:txId`
- **Member Private Note**: `POST /people/groups/:id/members/:memberId/note` (Body: `{ "note": "Owes ₹500" }`) | `DELETE /people/groups/:id/members/:memberId/note`

---

## 2. `/payments/transactions` (`pages/Finance.jsx`)

### 2.1 Transactions, Income & Expenses

- **Create Transaction**: `POST /transactions`
  - Request Body: `{ "type": "expense", "category": "Food", "amount": 250, "date": "2026-12-16", "account_id": 1, "notes": "Dinner" }`
  - Response: `{ "success": true, "data": { "id": 105, "amount": 250 } }`
- **Create Income / Expense**: `POST /income` | `POST /expenses`
- **Receive / Pay Supplier**:
  - `POST /payments/receive` (Body: `{ "customer_id": 12, "amount": 500, "payment_mode": "UPI" }`) → `{ "success": true }`
  - `POST /payments/pay-supplier` (Body: `{ "supplier_id": 5, "amount": 1000, "payment_mode": "Bank Transfer" }`) → `{ "success": true }`
- **Payment Reports**: `GET /payments/reports` → `{ "success": true, "data": { "total_inflow": 50000, "total_outflow": 22000 } }`

---

## 3. `/payments/segregations` (Fund Segregation Wallets)

- **List Wallets**: `GET /goal-wallets` → `{ "success": true, "data": [{ "id": 1, "name": "Emergency Fund", "target_amount": 100000, "current_amount": 45000 }] }`
- **Create Wallet**: `POST /goal-wallets`
  - Request Body: `{ "name": "Emergency Fund", "target_amount": 100000, "target_date": "2027-06-01" }`
  - Response: `{ "success": true, "data": { "id": 1, "name": "Emergency Fund" } }`
- **Add / Withdraw Funds**: `POST /goal-wallets/:id/transactions`
  - Request Body: `{ "type": "deposit", "amount": 5000, "notes": "Monthly saving" }`
  - Response: `{ "success": true, "data": { "current_amount": 50000 } }`
- **Delete Wallet**: `DELETE /goal-wallets/:id` → `{ "success": true }`

---

## 4. `/payments/split-collect` (`pages/SplitExpense.jsx`)

### 4.1 Split Groups & Expenses

- **List Splits**: `GET /split-expenses` → `{ "success": true, "data": [{ "id": 1, "title": "Goa Trip", "total_amount": 12000, "participants": [...] }] }`
- **Create Split**: `POST /split-expenses`
  - Request Body: `{ "title": "Goa Trip", "participants": [{ "name": "Karthik", "bnxmail": "karthik@bnxmail.com" }] }`
  - Response: `{ "success": true, "data": { "id": 1, "title": "Goa Trip" } }`
- **Update / Delete Split**: `PUT /split-expenses/:id` | `DELETE /split-expenses/:id`
- **Add / Update / Delete Expense**:
  - `POST /split-expenses/:id/expenses` (Body: `{ "description": "Hotel", "amount": 6000, "paid_by": 1, "split_type": "equal" }`) → `{ "success": true, "data": { "id": 10 } }`
  - `PUT /split-expenses/:id/expenses/:expenseId` | `DELETE /split-expenses/:id/expenses/:expenseId`
- **Invite / Role / Remove Participant**:
  - `POST /split-expenses/:id/invite` (Body: `{ "bnxmail": "friend@bnxmail.com" }`)
  - `POST /split-expenses/:id/respond` (Body: `{ "action": "accept" }`)
  - `PATCH /split-expenses/:id/members/:memberId/role` (Body: `{ "role": "admin" }`)
  - `DELETE /split-expenses/:id/participants/:participantId`
- **Upload Attachment**: `POST /split-expenses/upload` (`multipart/form-data` with `file`) → `{ "success": true, "url": "https://..." }`

---

## 5. `/payments/plan` (Financial Planner)

- **List Planned Payments**: `GET /planned-payments` → `{ "success": true, "data": [{ "id": 1, "title": "House Rent", "amount": 18000, "due_date": "2026-12-05", "status": "pending" }] }`
- **Create Planned Payment**: `POST /planned-payments`
  - Request Body: `{ "title": "House Rent", "amount": 18000, "due_date": "2026-12-05", "frequency": "monthly" }`
  - Response: `{ "success": true, "data": { "id": 1, "title": "House Rent" } }`
- **Update / Delete Planned Payment**: `PUT /planned-payments/:id` | `DELETE /planned-payments/:id`
- **Financial Goals**: `GET /finance-plus/goals` | `POST /finance-plus/goals` | `DELETE /finance-plus/goals/:id`

[{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/client/api_client.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 24,
 "startColumn": 10,
 "endLineNumber": 24,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/client/api_client.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 25,
 "startColumn": 10,
 "endLineNumber": 25,
 "endColumn": 22,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/client/api_client.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 26,
 "startColumn": 10,
 "endLineNumber": 26,
 "endColumn": 18,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'tokenProvider' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'tokenProvider'.",
 "source": "dart",
 "startLineNumber": 42,
 "startColumn": 11,
 "endLineNumber": 42,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'staticToken' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'staticToken'.",
 "source": "dart",
 "startLineNumber": 43,
 "startColumn": 11,
 "endLineNumber": 43,
 "endColumn": 22,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'timeout' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'timeout'.",
 "source": "dart",
 "startLineNumber": 44,
 "startColumn": 11,
 "endLineNumber": 44,
 "endColumn": 18,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "missing_required_argument",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/missing_required_argument",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter '_client' is required, but there's no corresponding argument.\nTry adding the required argument.",
 "source": "dart",
 "startLineNumber": 46,
 "startColumn": 20,
 "endLineNumber": 46,
 "endColumn": 38,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'client' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'client'.",
 "source": "dart",
 "startLineNumber": 47,
 "startColumn": 11,
 "endLineNumber": 47,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'tokenProvider' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'tokenProvider'.",
 "source": "dart",
 "startLineNumber": 49,
 "startColumn": 13,
 "endLineNumber": 49,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'staticToken' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'staticToken'.",
 "source": "dart",
 "startLineNumber": 50,
 "startColumn": 13,
 "endLineNumber": 50,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'timeout' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'timeout'.",
 "source": "dart",
 "startLineNumber": 51,
 "startColumn": 13,
 "endLineNumber": 51,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'config' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'config'.",
 "source": "dart",
 "startLineNumber": 53,
 "startColumn": 11,
 "endLineNumber": 53,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "missing_required_argument",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/missing_required_argument",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter '_client' is required, but there's no corresponding argument.\nTry adding the required argument.",
 "source": "dart",
 "startLineNumber": 55,
 "startColumn": 17,
 "endLineNumber": 55,
 "endColumn": 32,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'client' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'client'.",
 "source": "dart",
 "startLineNumber": 56,
 "startColumn": 11,
 "endLineNumber": 56,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'tokenProvider' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'tokenProvider'.",
 "source": "dart",
 "startLineNumber": 58,
 "startColumn": 13,
 "endLineNumber": 58,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'staticToken' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'staticToken'.",
 "source": "dart",
 "startLineNumber": 59,
 "startColumn": 13,
 "endLineNumber": 59,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'timeout' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'timeout'.",
 "source": "dart",
 "startLineNumber": 60,
 "startColumn": 13,
 "endLineNumber": 60,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'config' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'config'.",
 "source": "dart",
 "startLineNumber": 62,
 "startColumn": 11,
 "endLineNumber": 62,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "missing_required_argument",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/missing_required_argument",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter '_client' is required, but there's no corresponding argument.\nTry adding the required argument.",
 "source": "dart",
 "startLineNumber": 64,
 "startColumn": 20,
 "endLineNumber": 64,
 "endColumn": 38,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'client' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'client'.",
 "source": "dart",
 "startLineNumber": 65,
 "startColumn": 11,
 "endLineNumber": 65,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'tokenProvider' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'tokenProvider'.",
 "source": "dart",
 "startLineNumber": 67,
 "startColumn": 13,
 "endLineNumber": 67,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'staticToken' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'staticToken'.",
 "source": "dart",
 "startLineNumber": 68,
 "startColumn": 13,
 "endLineNumber": 68,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'timeout' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'timeout'.",
 "source": "dart",
 "startLineNumber": 69,
 "startColumn": 13,
 "endLineNumber": 69,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'config' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'config'.",
 "source": "dart",
 "startLineNumber": 71,
 "startColumn": 11,
 "endLineNumber": 71,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "missing_required_argument",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/missing_required_argument",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter '_client' is required, but there's no corresponding argument.\nTry adding the required argument.",
 "source": "dart",
 "startLineNumber": 73,
 "startColumn": 22,
 "endLineNumber": 73,
 "endColumn": 42,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'client' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'client'.",
 "source": "dart",
 "startLineNumber": 74,
 "startColumn": 11,
 "endLineNumber": 74,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'tokenProvider' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'tokenProvider'.",
 "source": "dart",
 "startLineNumber": 76,
 "startColumn": 13,
 "endLineNumber": 76,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'staticToken' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'staticToken'.",
 "source": "dart",
 "startLineNumber": 77,
 "startColumn": 13,
 "endLineNumber": 77,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'timeout' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'timeout'.",
 "source": "dart",
 "startLineNumber": 78,
 "startColumn": 13,
 "endLineNumber": 78,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'config' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'config'.",
 "source": "dart",
 "startLineNumber": 80,
 "startColumn": 11,
 "endLineNumber": 80,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "missing_required_argument",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/missing_required_argument",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter '_client' is required, but there's no corresponding argument.\nTry adding the required argument.",
 "source": "dart",
 "startLineNumber": 82,
 "startColumn": 25,
 "endLineNumber": 82,
 "endColumn": 48,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'client' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'client'.",
 "source": "dart",
 "startLineNumber": 83,
 "startColumn": 11,
 "endLineNumber": 83,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'tokenProvider' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'tokenProvider'.",
 "source": "dart",
 "startLineNumber": 85,
 "startColumn": 13,
 "endLineNumber": 85,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'staticToken' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'staticToken'.",
 "source": "dart",
 "startLineNumber": 86,
 "startColumn": 13,
 "endLineNumber": 86,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'timeout' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'timeout'.",
 "source": "dart",
 "startLineNumber": 87,
 "startColumn": 13,
 "endLineNumber": 87,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'config' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'config'.",
 "source": "dart",
 "startLineNumber": 89,
 "startColumn": 11,
 "endLineNumber": 89,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "missing_required_argument",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/missing_required_argument",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter '_client' is required, but there's no corresponding argument.\nTry adding the required argument.",
 "source": "dart",
 "startLineNumber": 91,
 "startColumn": 19,
 "endLineNumber": 91,
 "endColumn": 36,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'client' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'client'.",
 "source": "dart",
 "startLineNumber": 92,
 "startColumn": 11,
 "endLineNumber": 92,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'tokenProvider' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'tokenProvider'.",
 "source": "dart",
 "startLineNumber": 94,
 "startColumn": 13,
 "endLineNumber": 94,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'staticToken' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'staticToken'.",
 "source": "dart",
 "startLineNumber": 95,
 "startColumn": 13,
 "endLineNumber": 95,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'timeout' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'timeout'.",
 "source": "dart",
 "startLineNumber": 96,
 "startColumn": 13,
 "endLineNumber": 96,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "missing_required_argument",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/missing_required_argument",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter '_client' is required, but there's no corresponding argument.\nTry adding the required argument.",
 "source": "dart",
 "startLineNumber": 99,
 "startColumn": 20,
 "endLineNumber": 99,
 "endColumn": 39,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'client' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'client'.",
 "source": "dart",
 "startLineNumber": 100,
 "startColumn": 11,
 "endLineNumber": 100,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'tokenProvider' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'tokenProvider'.",
 "source": "dart",
 "startLineNumber": 102,
 "startColumn": 13,
 "endLineNumber": 102,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'staticToken' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'staticToken'.",
 "source": "dart",
 "startLineNumber": 103,
 "startColumn": 13,
 "endLineNumber": 103,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'timeout' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'timeout'.",
 "source": "dart",
 "startLineNumber": 104,
 "startColumn": 13,
 "endLineNumber": 104,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "missing_required_argument",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/missing_required_argument",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter '_client' is required, but there's no corresponding argument.\nTry adding the required argument.",
 "source": "dart",
 "startLineNumber": 107,
 "startColumn": 23,
 "endLineNumber": 107,
 "endColumn": 44,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'client' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'client'.",
 "source": "dart",
 "startLineNumber": 108,
 "startColumn": 11,
 "endLineNumber": 108,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'tokenProvider' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'tokenProvider'.",
 "source": "dart",
 "startLineNumber": 110,
 "startColumn": 13,
 "endLineNumber": 110,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'staticToken' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'staticToken'.",
 "source": "dart",
 "startLineNumber": 111,
 "startColumn": 13,
 "endLineNumber": 111,
 "endColumn": 24,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'timeout' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'timeout'.",
 "source": "dart",
 "startLineNumber": 112,
 "startColumn": 13,
 "endLineNumber": 112,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/facade/bit_tool_api_facade.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'config' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'config'.",
 "source": "dart",
 "startLineNumber": 114,
 "startColumn": 11,
 "endLineNumber": 114,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 15,
 "startColumn": 19,
 "endLineNumber": 15,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 16,
 "startColumn": 10,
 "endLineNumber": 16,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 241,
 "startColumn": 17,
 "endLineNumber": 241,
 "endColumn": 18,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 242,
 "startColumn": 17,
 "endLineNumber": 242,
 "endColumn": 18,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 276,
 "startColumn": 17,
 "endLineNumber": 276,
 "endColumn": 18,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 277,
 "startColumn": 17,
 "endLineNumber": 277,
 "endColumn": 18,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 278,
 "startColumn": 15,
 "endLineNumber": 278,
 "endColumn": 16,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 279,
 "startColumn": 15,
 "endLineNumber": 279,
 "endColumn": 16,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 280,
 "startColumn": 20,
 "endLineNumber": 280,
 "endColumn": 21,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 281,
 "startColumn": 20,
 "endLineNumber": 281,
 "endColumn": 21,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calculator/calculator_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 282,
 "startColumn": 19,
 "endLineNumber": 282,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calendar/calendar_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 14,
 "startColumn": 19,
 "endLineNumber": 14,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/calendar/calendar_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 15,
 "startColumn": 10,
 "endLineNumber": 15,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/contacts/contacts_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 15,
 "startColumn": 19,
 "endLineNumber": 15,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/contacts/contacts_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 16,
 "startColumn": 10,
 "endLineNumber": 16,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/currency/currency_rate_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 11,
 "startColumn": 38,
 "endLineNumber": 11,
 "endColumn": 45,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/notes/notes_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 15,
 "startColumn": 19,
 "endLineNumber": 15,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/notes/notes_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 16,
 "startColumn": 10,
 "endLineNumber": 16,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/notes/notes_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 96,
 "startColumn": 16,
 "endLineNumber": 96,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/notes/notes_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 97,
 "startColumn": 18,
 "endLineNumber": 97,
 "endColumn": 19,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/notes/notes_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 98,
 "startColumn": 16,
 "endLineNumber": 98,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/notes/notes_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 99,
 "startColumn": 19,
 "endLineNumber": 99,
 "endColumn": 20,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/notes/notes_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'null-aware-elements' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.8.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 100,
 "startColumn": 21,
 "endLineNumber": 100,
 "endColumn": 22,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/notifications/notifications_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 15,
 "startColumn": 19,
 "endLineNumber": 15,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/notifications/notifications_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 16,
 "startColumn": 10,
 "endLineNumber": 16,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/user_profile/user_profile_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 16,
 "startColumn": 19,
 "endLineNumber": 16,
 "endColumn": 26,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/user_profile/user_profile_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 17,
 "startColumn": 10,
 "endLineNumber": 17,
 "endColumn": 17,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/modules/weather/weather_api_service.dart",
 "owner": "dartAnalysisLSP",
 "code": "experiment_not_enabled",
 "severity": 8,
 "message": "This requires the 'private-named-parameters' language feature to be enabled.\nTry updating your pubspec.yaml to set the minimum SDK constraint to 3.12.0 or higher, and running 'pub get'.",
 "source": "dart",
 "startLineNumber": 10,
 "startColumn": 36,
 "endLineNumber": 10,
 "endColumn": 43,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/ui/bit_tool_api_directory_view.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "duplicate_definition",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/duplicate_definition",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The name '_' is already defined.\nTry renaming one of the declarations.",
 "source": "dart",
 "startLineNumber": 247,
 "startColumn": 43,
 "endLineNumber": 247,
 "endColumn": 44,
 "relatedInformation": [
  {
   "startLineNumber": 247,
   "startColumn": 40,
   "endLineNumber": 247,
   "endColumn": 41,
   "message": "The first definition of this name.",
   "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/bit_tool_export/bit_tool_api_module/lib/src/ui/bit_tool_api_directory_view.dart"
  }
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/profile_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_named_parameter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_named_parameter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The named parameter 'allowMultiple' isn't defined.\nTry correcting the name to an existing named parameter's name, or defining a named parameter with the name 'allowMultiple'.",
 "source": "dart",
 "startLineNumber": 31,
 "startColumn": 9,
 "endLineNumber": 31,
 "endColumn": 22,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/profile_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_getter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_getter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The getter 'files' isn't defined for the type 'List<PlatformFile>'.\nTry importing the library that defines 'files', correcting the name to the name of an existing getter, or defining a getter or field named 'files'.",
 "source": "dart",
 "startLineNumber": 33,
 "startColumn": 36,
 "endLineNumber": 33,
 "endColumn": 41,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/profile_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_getter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_getter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The getter 'files' isn't defined for the type 'List<PlatformFile>'.\nTry importing the library that defines 'files', correcting the name to the name of an existing getter, or defining a getter or field named 'files'.",
 "source": "dart",
 "startLineNumber": 34,
 "startColumn": 33,
 "endLineNumber": 34,
 "endColumn": 38,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/profile_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "undefined_getter",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/undefined_getter",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 8,
 "message": "The getter 'files' isn't defined for the type 'List<PlatformFile>'.\nTry importing the library that defines 'files', correcting the name to the name of an existing getter, or defining a getter or field named 'files'.",
 "source": "dart",
 "startLineNumber": 50,
 "startColumn": 30,
 "endLineNumber": 50,
 "endColumn": 35,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/profile_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "unnecessary_null_comparison",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/unnecessary_null_comparison",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "The operand can't be 'null', so the condition is always 'true'.\nRemove the condition.",
 "source": "dart",
 "startLineNumber": 33,
 "startColumn": 18,
 "endLineNumber": 33,
 "endColumn": 25,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/manage_account_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "unnecessary_null_comparison",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/unnecessary_null_comparison",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "The operand can't be 'null', so the condition is always 'false'.\nTry removing the condition, an enclosing condition, or the whole conditional statement.",
 "source": "dart",
 "startLineNumber": 1160,
 "startColumn": 23,
 "endLineNumber": 1160,
 "endColumn": 30,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/manage_account_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 1160,
 "startColumn": 31,
 "endLineNumber": 1160,
 "endColumn": 50,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/manage_account_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 1160,
 "startColumn": 52,
 "endLineNumber": 1169,
 "endColumn": 10,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/manage_account_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "unnecessary_null_comparison",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/unnecessary_null_comparison",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "The operand can't be 'null', so the condition is always 'true'.\nRemove the condition.",
 "source": "dart",
 "startLineNumber": 1171,
 "startColumn": 23,
 "endLineNumber": 1171,
 "endColumn": 30,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/manage_account_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 1171,
 "startColumn": 31,
 "endLineNumber": 1171,
 "endColumn": 75,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/manage_account_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "unnecessary_null_comparison",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/unnecessary_null_comparison",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "The operand can't be 'null', so the condition is always 'true'.\nRemove the condition.",
 "source": "dart",
 "startLineNumber": 1178,
 "startColumn": 45,
 "endLineNumber": 1178,
 "endColumn": 52,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/profile/presentation/manage_account_screen.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 1180,
 "startColumn": 17,
 "endLineNumber": 1180,
 "endColumn": 33,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "unnecessary_null_comparison",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/unnecessary_null_comparison",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "The operand can't be 'null', so the condition is always 'false'.\nTry removing the condition, an enclosing condition, or the whole conditional statement.",
 "source": "dart",
 "startLineNumber": 77,
 "startColumn": 21,
 "endLineNumber": 77,
 "endColumn": 28,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 77,
 "startColumn": 29,
 "endLineNumber": 77,
 "endColumn": 48,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 77,
 "startColumn": 49,
 "endLineNumber": 77,
 "endColumn": 59,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 77,
 "startColumn": 61,
 "endLineNumber": 82,
 "endColumn": 8,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "unnecessary_null_comparison",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/unnecessary_null_comparison",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "The operand can't be 'null', so the condition is always 'false'.\nTry removing the condition, an enclosing condition, or the whole conditional statement.",
 "source": "dart",
 "startLineNumber": 84,
 "startColumn": 21,
 "endLineNumber": 84,
 "endColumn": 28,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 84,
 "startColumn": 29,
 "endLineNumber": 84,
 "endColumn": 70,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 84,
 "startColumn": 72,
 "endLineNumber": 89,
 "endColumn": 8,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "unnecessary_null_comparison",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/unnecessary_null_comparison",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "The operand can't be 'null', so the condition is always 'true'.\nRemove the condition.",
 "source": "dart",
 "startLineNumber": 97,
 "startColumn": 41,
 "endLineNumber": 97,
 "endColumn": 48,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "dead_code",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/dead_code",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "Dead code.\nTry removing the code, or fixing the code before it so that it can be reached.",
 "source": "dart",
 "startLineNumber": 99,
 "startColumn": 13,
 "endLineNumber": 99,
 "endColumn": 29,
 "tags": [
  1
 ],
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/settings/pages/connected_settings_page.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "unnecessary_null_comparison",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/unnecessary_null_comparison",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 4,
 "message": "The operand can't be 'null', so the condition is always 'true'.\nRemove the condition.",
 "source": "dart",
 "startLineNumber": 101,
 "startColumn": 21,
 "endLineNumber": 101,
 "endColumn": 28,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/data/expense_provider.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "use_null_aware_elements",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/use_null_aware_elements",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 2,
 "message": "Use the null-aware marker '?' rather than a null check via an 'if'.\nTry using '?'.",
 "source": "dart",
 "startLineNumber": 554,
 "startColumn": 9,
 "endLineNumber": 554,
 "endColumn": 11,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/data/expense_provider.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "use_null_aware_elements",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/use_null_aware_elements",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 2,
 "message": "Use the null-aware marker '?' rather than a null check via an 'if'.\nTry using '?'.",
 "source": "dart",
 "startLineNumber": 583,
 "startColumn": 13,
 "endLineNumber": 583,
 "endColumn": 15,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/data/expense_provider.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "use_null_aware_elements",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/use_null_aware_elements",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 2,
 "message": "Use the null-aware marker '?' rather than a null check via an 'if'.\nTry using '?'.",
 "source": "dart",
 "startLineNumber": 584,
 "startColumn": 13,
 "endLineNumber": 584,
 "endColumn": 15,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/billing/providers/income_api_provider.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "prefer_initializing_formals",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/prefer_initializing_formals",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 2,
 "message": "Use an initializing formal to assign a parameter to a field.\nTry using an initialing formal ('this._onMutated') to initialize the field.",
 "source": "dart",
 "startLineNumber": 119,
 "startColumn": 8,
 "endLineNumber": 119,
 "endColumn": 30,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/help/providers/support_tickets_provider.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "prefer_initializing_formals",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/prefer_initializing_formals",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 2,
 "message": "Use an initializing formal to assign a parameter to a field.\nTry using an initialing formal ('this._repository') to initialize the field.",
 "source": "dart",
 "startLineNumber": 250,
 "startColumn": 8,
 "endLineNumber": 250,
 "endColumn": 32,
 "origin": "extHost1"
},{
 "resource": "/Users/btrldev004/Desktop/CLIKS-M/cliks_business/lib/features/help/providers/support_tickets_provider.dart",
 "owner": "dartAnalysisLSP",
 "code": {
  "value": "prefer_initializing_formals",
  "target": {
   "$mid": 1,
   "path": "/diagnostics/prefer_initializing_formals",
   "scheme": "https",
   "authority": "dart.dev"
  }
 },
 "severity": 2,
 "message": "Use an initializing formal to assign a parameter to a field.\nTry using an initialing formal ('this._accountKey') to initialize the field.",
 "source": "dart",
 "startLineNumber": 251,
 "startColumn": 8,
 "endLineNumber": 251,
 "endColumn": 32,
 "origin": "extHost1"
}]
