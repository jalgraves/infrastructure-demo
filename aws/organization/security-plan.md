# AWS Organization Security Plan

This is a repository-based plan, not a live AWS account audit. No code changes were made to produce it. The current configuration in [organization.tf](./organization.tf) defines an organization, enables several policy types, and attaches a per-account region-deny policy. [configs.tf](./configs.tf) defines `api`, `audit`, and `data` OUs, with a `log` account in `audit`. The Terraform search found no configuration for centralized logging or the other security services below.

## Security Hub organization plan

This section focuses on managing Security Hub across the organization. The repository currently does not include Security Hub configuration: the Organizations service-principal list in [organization.tf](./organization.tf) does not include `securityhub.amazonaws.com`, and its enabled policy types do not include `SECURITYHUB_POLICY`. This describes the Terraform source only; it does not establish what is enabled in AWS.

### 1. Decide the Security Hub scope

- Use Security Hub V2 as the central OCSF findings and exposure view.
- Decide whether to use Security Hub CSPM as well for security controls and standards such as AWS Foundational Security Best Practices. Security Hub V2 and CSPM have related but distinct roles; make the standards decision explicit.
- Define which source services and finding types the security team expects to monitor. Start with GuardDuty and Inspector, then add other sources based on workload and data needs.

### 2. Establish organization ownership

- Designate a dedicated Security account as the delegated administrator. The current account configuration has a `log` account in `audit`, but no separate Security account; keep security operations separate from log storage.
- Use the Organizations management account for the organization-level onboarding and delegation decision, then have the Security account own routine Security Hub administration.
- Integrate Security Hub with the organization using its service onboarding flow, and plan for both existing accounts and accounts added later.

### 3. Apply a centrally managed baseline

- Use Security Hub organization policies (`SECURITYHUB_POLICY`) to centrally define which Regions and security configuration apply across accounts and OUs.
- Attach a common baseline high enough in the OU structure to cover all intended accounts. Use narrower child policies only for documented, intentional exceptions.
- Decide whether to explicitly list Regions or include all supported Regions. The current account configuration in [configs.tf](./configs.tf) names `us-east-1`, `eu-west-1`, `ap-east-1`, `ca-central-1`, `eu-central-1`, and `us-east-2`; align Security Hub coverage with the organization's actual operating Regions and the existing region guardrail.
- Define how new accounts and accounts moved between OUs inherit the baseline. Review effective policy and exception behavior as part of account onboarding.

### 4. Set up cross-Region visibility

- Select a Security Hub home/aggregation Region based on operational and data-residency needs; do not assume the provider's current `us-east-1` setting is automatically the right choice.
- Ensure Security Hub is configured in every Region where the organization operates and that the aggregation setup links those Regions to the home Region.
- Include a process for reviewing Region coverage when workload Regions or the organization's approved Region list change.

### 5. Connect sources and define operations

- Confirm GuardDuty and Inspector organization coverage and that their findings flow into the central Security Hub view. Add CSPM and AWS Config coverage if the organization chooses to use standards and configuration controls.
- Define who owns incoming findings, how they are prioritized and routed, and how responders track remediation through closure. Include Security Hub exposure findings and attack paths in the review workflow.
- Restrict notification recipients to authorized security personnel. Protect any downstream destinations with encryption and appropriately scoped resource policies.
- Record configuration and policy changes in the organization's audit process, and periodically review delegated access, policy targets, finding coverage, and open exceptions.

### 6. Roll out and verify

- Pilot the baseline in a dedicated test account or OU before applying it broadly. The current OU list has no test OU, so decide whether to create one or use a designated nonproduction account.
- Verify organization integration, delegated administration, policy inheritance, Region aggregation, and GuardDuty/Inspector source coverage before considering the rollout complete.
- Track coverage by account and Region, and compare it with the intended organization footprint. Recheck when accounts join, move OUs, or change operating Regions.

**Suggested implementation order:** choose Security Hub V2/CSPM scope → designate the Security account → establish organization integration and policy support → pilot Region and policy coverage → connect and verify sources → roll out and operate the finding workflow.

## 1. Clarify account and OU boundaries

- Keep the management account for organization administration and billing—not workloads.
- Separate security operations from log storage: evolve the current `audit`/`log` arrangement into distinct **Security** and **Log Archive** accounts or OUs.
- Group workload accounts by environment and shared controls, such as **Production**, **Nonproduction**, and **Sandbox**. Keep production and nonproduction workloads in separate accounts.
- Apply baseline controls at the OU level where practical, with explicit exceptions for accounts that need different controls. This would give the existing per-account region policy a clearer place in the hierarchy.
- Review account provisioning and decommissioning safeguards. [accounts.tf](./accounts.tf) currently sets `close_on_deletion = true`; make account removal an explicit, reviewed lifecycle step.

## 2. Establish centralized identity and access

- Use IAM Identity Center with your workforce identity provider for human access, temporary credentials, MFA, and role-based permission sets.
- Define separate administrator, security-read-only, and workload-operator access. Keep permissions least-privilege and review them regularly.
- Use temporary role credentials for automation where possible. Maintain a tightly controlled, monitored break-glass process for account recovery.

## 3. Centralize audit logs and configuration visibility

- Use the existing `log` account as the starting point for a dedicated log archive boundary; restrict who can access or alter stored logs.
- Plan organization-wide, multi-Region CloudTrail coverage, including the data events needed for your workloads. Encrypt logs, enable integrity validation, and define retention and access monitoring.
- Add AWS Config coverage and centralized aggregation so you can assess account and resource configuration consistently.
- Define a process for reviewing security events and retaining evidence for investigations.

## 4. Centralize detection and posture management

- Assign a dedicated Security account to operate delegated security administration.
- Roll out GuardDuty and Inspector organization-wide, then verify account and workload coverage.
- Use Security Hub as the central findings view; evaluate Security Hub CSPM standards where compliance controls are needed.
- Add Macie for S3 data discovery where sensitive-data visibility is required, and consider Detective for investigations and Security Lake for centralized security data if those use cases justify them.
- Define finding ownership, notification recipients, response procedures, and coverage checks before expanding service deployment.

## 5. Turn organization policies into tested guardrails

- Keep SCPs as permission guardrails—not as a substitute for granting access—and organize them into a small baseline plus documented exceptions.
- Review the existing region-deny policy's exception list and test it against global-service and security-administration workflows before changing its scope.
- Use resource control policies and S3-specific policies only where their supported resource scope and intended enforcement are clear.
- Roll out new guardrails to a test OU first, check expected allow/deny behavior, and document an exception and rollback process.

## 6. Operate the baseline as a lifecycle

- Make new-account onboarding inherit identity, logging, detection, and guardrail baselines.
- Track coverage by account and enabled Region; review drift, privileged access, security-service coverage, and exceptions on a recurring schedule.
- Keep Terraform changes for organization-wide controls reviewed and tested before applying them.

## Suggested order

Account/OU design → identity and log archive foundations → delegated security operations and service coverage → guardrail rollout → recurring coverage and drift reviews.

## AWS references

- [Organizations best practices](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_best-practices.html)
- [IAM best practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html)
- [CloudTrail security best practices](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/best-practices-security.html)
- [Security Hub recommendations](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-recommendations.html)
- [Security Hub policies in AWS Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html)
- [Managing Security Hub CSPM across an organization](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-accounts-orgs.html)
