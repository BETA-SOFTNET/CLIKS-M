# 1-CLIKS-FE (Personal) — Payments Module API Documentation (with Request Body & Response)

> **Base URL**:  `https://api.cliksbusiness.com/api/v1`
> **Required Headers**:
> ```json
> {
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
