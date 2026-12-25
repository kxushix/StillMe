# Security and Privacy Engineering Rules

## 1. Security Philosophy

Treat security and privacy as design requirements.

Still Me handles potentially sensitive information about users' attention, habits and application usage.

Collect and process only what is necessary.

Prefer local processing when it satisfies the product requirement.

Never compromise user privacy for implementation convenience.

## 2. Secrets Management

Never:
- Hardcode API keys.
- Commit private keys.
- Commit passwords.
- Commit access tokens.
- Expose signing credentials.
- Store production secrets in source code.

Use appropriate environment configuration and secret management.

Remember that values embedded in a distributed mobile application cannot be treated as secret.

## 3. Sensitive Data

Never log:
- Authentication tokens.
- Passwords.
- Private user data.
- Sensitive usage records.
- Personal identifiers unless strictly necessary and appropriately protected.

Use sanitized diagnostic logs.

Do not expose internal exceptions or stack traces to end users.

## 4. Storage

Choose storage based on sensitivity.

- Use secure storage for credentials and sensitive secrets.
- Use ordinary local storage only for data appropriate to that storage's security model.
- Define data retention and deletion behavior.
- Avoid storing unnecessary personal information.
- Consider backup and device migration behavior.
- Protect sensitive information from accidental exposure through logs and exports.

Do not claim local data is encrypted unless encryption is actually implemented and verified.

## 5. Permissions

Request permissions only when needed.

Explain why a permission is needed before requesting it.

Handle:
- First-time permission request.
- Permission denied.
- Permanent denial.
- Permission revoked in system settings.
- Restricted device or OS behavior.
- Missing platform capability.

Never assume permission remains granted indefinitely.

Provide graceful fallback behavior.

## 6. Platform Security

For Android and iOS:
- Verify platform-specific permission requirements.
- Inspect package permissions and entitlements.
- Avoid unnecessary permissions.
- Validate platform channel inputs.
- Handle platform exceptions.
- Avoid trusting platform responses without validation.

Do not assume identical security behavior across platforms.

## 7. Application Blocking and Usage Data

For app-blocking and focus functionality:

- Explain what device permissions and capabilities are required.
- Respect OS restrictions.
- Do not promise blocking behavior the operating system does not support.
- Handle unavailable usage statistics.
- Handle revoked permissions.
- Handle device restart and app process termination.
- Handle focus session interruption.
- Handle time changes and session expiration.
- Handle users disabling or bypassing a restriction.
- Avoid collecting more usage data than necessary.

Never design coercive behavior that prevents users from managing their own device.

Blocking should support user agency, not undermine it.

## 8. Network Security

If remote services are introduced:

- Use HTTPS.
- Validate inputs.
- Handle authentication securely.
- Handle expired credentials.
- Avoid leaking data in URLs.
- Apply least privilege.
- Avoid trusting client-side authorization alone.
- Define retry behavior carefully.
- Avoid duplicate requests causing duplicate mutations.

Never put sensitive information into analytics events.

## 9. Dependencies

Before introducing a package:
- Inspect maintenance status.
- Review permissions.
- Review transitive dependencies.
- Consider known vulnerabilities.
- Verify platform support.
- Avoid abandoned packages for security-critical functionality.

## 10. Review Checklist

- [ ] No secrets committed.
- [ ] Sensitive logs are sanitized.
- [ ] Permissions are justified.
- [ ] Permission revocation is handled.
- [ ] Storage matches data sensitivity.
- [ ] Network communication is protected.
- [ ] Platform limitations are understood.
- [ ] Usage data collection is minimized.
- [ ] No unnecessary personal data is collected.
