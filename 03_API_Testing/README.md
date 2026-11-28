# 03 - API Testing (Postman + Newman)

REST API under test: `https://api.practicesoftwaretesting.com` (Swagger: `/docs`).

| File | Contents |
|---|---|
| postman/Toolshop-API.postman_collection.json | 23 requests in 3 folders, 77 assertions |
| postman/toolshop.postman_environment.json | Main API |
| postman/toolshop-with-bugs.postman_environment.json | API with planted bugs |
| API_Test_Cases.xlsx | Every request: method, endpoint, auth, expected status, checks, last result |
| run-api-tests.bat | Runs the collection on Windows and writes an HTML report |

## What the collection shows

* Chaining: the register request creates a user, login saves the token in a variable, later requests reuse it.
* Positive and negative tests: wrong password -> 401, missing token -> 401, duplicate email -> 409/422, unknown product -> 404.
* Schema and data checks: fields exist, types are right, the password is never returned.
* Response time: each request under 3 seconds.

## Run

```bat
npm install -g newman newman-reporter-htmlextra
run-api-tests.bat                       :: main API
run-api-tests.bat toolshop-with-bugs    :: API with planted bugs
```
The report opens from `reports\api-report.html`. In CI the workflow API Tests runs the collection on every change and every night.
