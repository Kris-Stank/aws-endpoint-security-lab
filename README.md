# AWS Endpoint Security Lab



A hands-on cloud security project demonstrating secure AWS infrastructure deployment, threat detection, vulnerability assessment, and operating system security compliance using Terraform and native AWS security services.



## Project Overview



This project implements a monitored Amazon EC2 environment with secure remote administration, threat detection, vulnerability monitoring, and CIS Benchmark assessment.



The infrastructure is provisioned using Infrastructure as Code (IaC), while security monitoring services are configured and validated through the AWS Management Console.



## Technology Stack



| Technology | Purpose |

|---|---|

| Terraform | Infrastructure as Code |

| AWS EC2 | Compute infrastructure |

| Amazon VPC | Network isolation |

| AWS IAM | Identity and access management |

| AWS Systems Manager | Secure remote administration |

| Amazon GuardDuty | Threat detection |

| Amazon Inspector | Vulnerability assessment |

| CIS Benchmarks | Security configuration assessment |

| Amazon Linux 2023 | Operating system |

| AWS CLI | Infrastructure verification |



## Architecture



```mermaid

flowchart TD

    Admin[Administrator] --> SSM[AWS Systems Manager]

    

    subgraph AWS["AWS Environment"]

        subgraph VPC["Amazon VPC"]

            IGW[Internet Gateway]

            subgraph Subnet["Public Subnet"]

                EC2[Amazon EC2]

                EBS[Encrypted EBS]

                SG[Security Group]

            end

        end



        IAM[IAM Instance Role]

        GD[Amazon GuardDuty]

        INS[Amazon Inspector]

        CIS[CIS Level 1 Assessment]

    end



    SSM -. Session Manager .-> EC2

    IAM -. Attached role .-> EC2

    SG -. Network controls .-> EC2

    EC2 --- EBS

    EC2 --> IGW

    EC2 -. Monitored activity .-> GD

    INS -. Vulnerability scanning .-> EC2

    INS --> CIS

```



## Security Controls



- Infrastructure deployed and managed using Terraform.

- No inbound SSH access required.

- Remote administration through AWS Systems Manager Session Manager.

- IAM instance profile with AWS-managed service policies.

- Mandatory Instance Metadata Service Version 2 (IMDSv2).

- Encrypted GP3 EBS root volume.

- Dedicated VPC, subnet, route table, and security group.

- Threat detection using Amazon GuardDuty.

- Vulnerability monitoring using Amazon Inspector.

- Operating system assessment against CIS Level 1 Benchmarks.



## Threat Detection



Amazon GuardDuty was activated to monitor suspicious activity within the AWS environment.



A controlled DNS request to an official AWS test domain was generated from the monitored EC2 instance.



```bash

dig guarddutyc2activityb.com

```



The test successfully generated the following finding:



| Attribute | Result |

|---|---|

| Finding type | Backdoor:EC2/C\&CActivity.B!DNS |

| Severity | High |

| Detection source | DNS activity |

| Finding count | 2 |

| Test result | Successful |



This was a controlled security validation using an AWS-provided test domain, not an actual malware infection.



## Vulnerability Assessment



Amazon Inspector successfully discovered the deployed EC2 instance and established active monitoring.



| Metric | Result |

|---|---:|

| Deployed EC2 instances | 1 |

| Monitored EC2 instances | 1 |

| EC2 monitoring coverage | 100% |

| Active vulnerability findings | 0 |



The absence of active findings represents the observed assessment result and does not guarantee that the instance is free of vulnerabilities.



## CIS Benchmark Assessment



A one-time CIS Level 1 Benchmark scan was performed against the Amazon Linux 2023 instance.



| Check status | Count | Percentage |

|---|---:|---:|

| Passed | 110 | 61.5% |

| Failed | 48 | 26.8% |

| Skipped | 21 | 11.7% |

| **Total** | **179** | **100%** |



The assessment identified configuration deviations related to:



- SSH hardening.

- Password and authentication policies.

- Privilege management.

- System logging.

- Network security configuration.

- Operating system hardening.



The failed checks were documented as potential remediation opportunities. Full remediation was outside the scope of this assessment.



## Deployment Instructions



### Prerequisites



- AWS account with appropriate permissions.

- Terraform 1.5 or later.

- AWS CLI with configured authentication.

- Git.

- An AWS Region supporting the required security services.



### 1. Clone the repository



```bash

git clone https://github.com/Kris-Stank/aws-endpoint-security-lab.git

cd aws-endpoint-security-lab/terraform

```



### 2. Initialize Terraform



```bash

terraform init

terraform validate

```



### 3. Review and deploy infrastructure



```bash

terraform plan

terraform apply

```



Review the execution plan before confirming deployment.



### 4. Configure security monitoring



Using the AWS Management Console:



1. Verify EC2 connectivity through Systems Manager.

2. Enable Amazon GuardDuty in the deployment region.

3. Generate the controlled DNS test activity.

4. Review the resulting GuardDuty finding.

5. Enable Amazon Inspector EC2 scanning.

6. Verify EC2 resource coverage.

7. Create a one-time CIS Level 1 scan targeting the instance using its Project tag.

8. Review the vulnerability and compliance assessment results.



GuardDuty and Inspector activation and CIS scan scheduling are performed manually in the current project version.



## Infrastructure Cleanup



Following the assessment, the CIS scan configuration was deleted and the security services activated for this lab were disabled.



The Terraform-managed infrastructure was removed using:



```bash

terraform destroy

terraform state list

```



The original deployment and subsequent CIS policy attachment resulted in 11 Terraform-managed resources, all of which were successfully destroyed.



Before disabling security services, ensure that they are not required by other workloads in your AWS account.



## Security and Cost Considerations



This project is intended for isolated learning and security testing environments.



- Do not commit AWS credentials or Terraform state files.

- Review IAM permissions before deployment.

- Use only AWS-approved test indicators.

- Monitor AWS Billing and Cost Management.

- Remove unused resources after testing.



This project may generate AWS charges depending on service usage and account eligibility.



## Future Improvements



- Automate GuardDuty and Inspector activation with Terraform.

- Implement private subnets and VPC endpoints.

- Automate Terraform validation and security scanning with GitHub Actions.

- Implement CIS hardening and repeat compliance assessments.

- Integrate security findings with a centralized SIEM.

- Implement automated incident response workflows.



## Skills Demonstrated



`Cloud Security` `DevSecOps` `Infrastructure as Code` `AWS`

`Terraform` `Threat Detection` `Vulnerability Management`

`IAM` `Security Compliance` `Linux Hardening`



## References



- [Amazon GuardDuty documentation](https://docs.aws.amazon.com/guardduty/)

- [Amazon Inspector documentation](https://docs.aws.amazon.com/inspector/)

- [AWS Systems Manager documentation](https://docs.aws.amazon.com/systems-manager/)

- [Terraform documentation](https://developer.hashicorp.com/terraform)



## Author



**Kristina Butorina**


