# DevOps · Class directory

[Learning journal](../README.md) · [Tools and workflows](Tools.md) · [SRE course](../SRE/docs/README.md) · [Daily log](../DAILY.md)

**Study guides through session 198 · Understanding inventory** Choose a section to browse the lesson list. Open a class to see its main idea, a short explanation and a practical check. Each guide ends with a review question.

![Course map from setup through the capstone](Map.svg)

## Study by section

| Section | Classes | Learning goal |
| --- | --- | --- |
| [01 · Start Here](../Start-Here/Classes.md) | 1–9 | Prepare the editor, shell and account for a first lab. |
| [02 · Networking and tools](../Essentials/Classes.md) | 10–21 | Trace a browser request and ask a troubleshooting question with useful evidence. |
| [03 · Linux](../Linux/Classes.md) | 22–39 | Check a web host from its operating system to the response sent to a browser. |
| [04 · Bash](../Bash/Classes.md) | 40–50 | Turn individual Linux checks into a report that preserves warnings and failures. |
| [05 · Git and GitHub](../Git/Classes.md) | 51–75 | Trace a change through staging, review, conflict resolution and verification. |
| [06 · DevOps Lifecycle](../DevOps-Lifecycle/Classes.md) | 76–88 | Follow a requirement from a backlog item to a production check. |
| [07 · AWS Cloud](../AWS/README.md) | 92–155 | Trace a deployment from the web tier to a durable database. |
| [08 · Azure Cloud](../Azure/README.md) | 156–166 | Map the same workload to Azure services and access scopes. |
| [09 · Terraform](../Terraform/README.md) | 167–188 | Provision reusable multi-cloud infrastructure with variables, state and modules. |
| [10 · Ansible](../Ansible/README.md) | 189–198 | Configure the control environment, SSH and inventory for managed hosts. |

## Class directory

Expand a section to see its classes. Completed lessons in sections 2–10 include an overview, an example and a practice task for every class. [Browse the 64 AWS overviews](../AWS/classes/README.md) or [review the separate SRE course](../SRE/docs/README.md#class-directory). Durations are rounded values from the [Udemy course](https://www.udemy.com/course/devops-for-beginners-docker-k8s-cloud-cicd-4-projects/).

<details>
<summary><strong>1–9 · Start Here</strong></summary>

- [01 · What you will build](../Start-Here/Classes.md#class-01-what-you-will-build) · 11 min
- [02 · Course roadmap](../Start-Here/Classes.md#class-02-course-roadmap) · 9 min
- [03 · A DevOps engineer’s work](../Start-Here/Classes.md#class-03-a-devops-engineers-work) · 6 min
- [04 · Tools, accounts and costs](../Start-Here/Classes.md#class-04-tools-accounts-and-costs) · 7 min
- [05 · Windows setup](../Start-Here/Classes.md#class-05-windows-setup) · 3 min
- [06 · macOS setup](../Start-Here/Classes.md#class-06-macos-setup) · 4 min
- [07 · AWS account readiness](../Start-Here/Classes.md#class-07-aws-account-readiness) · 8 min
- [08 · First server](../Start-Here/Classes.md#class-08-first-server) · 10 min
- [09 · AI as a study partner](../Start-Here/Classes.md#class-09-ai-as-a-study-partner) · 7 min

</details>

<details>
<summary><strong>10–21 · Networking and tools</strong></summary>

| Class and topic | Time | Overview |
| --- | --- | --- |
| [10 · Getting oriented](../Essentials/Classes.md#class-10-getting-oriented) | 2 min | Understand what happens between a URL and a response. |
| [11 · Learning through practice](../Essentials/Classes.md#class-11-learning-through-practice) | 3 min | Capture the expected result before running a command. |
| [12 · Community support](../Essentials/Classes.md#class-12-community-support) | 1 min | Give others enough context to reproduce the issue. |
| [13 · Internet and networking](../Essentials/Classes.md#class-13-internet-and-networking) | 18 min | Separate connectivity from application behavior. |
| [14 · Application architecture](../Essentials/Classes.md#class-14-application-architecture) | 15 min | Trace responsibilities across the stack. |
| [15 · Domains and DNS](../Essentials/Classes.md#class-15-domains-and-dns) | 15 min | Name resolution is only one step in reaching a site. |
| [16 · VS Code](../Essentials/Classes.md#class-16-vs-code) | 3 min | Open the project folder before editing. |
| [17 · Using ChatGPT](../Essentials/Classes.md#class-17-using-chatgpt) | 8 min | Ask for an explanation you can verify. |
| [18 · Coding assistant access](../Essentials/Classes.md#class-18-coding-assistant-access) | 1 min | Separate the client from the model provider. |
| [19 · Alternative model providers](../Essentials/Classes.md#class-19-alternative-model-providers) | 5 min | Know where your prompts and code go. |
| [20 · AI-assisted troubleshooting](../Essentials/Classes.md#class-20-ai-assisted-troubleshooting) | 29 min | Find the first point where expected data disappears. |
| [21 · Writing effective questions](../Essentials/Classes.md#class-21-writing-effective-questions) | 2 min | Ask one reproducible question at a time. |

</details>

<details>
<summary><strong>22–39 · Linux</strong></summary>

| Class and topic | Time | Overview |
| --- | --- | --- |
| [22 · Linux in DevOps](../Linux/Classes.md#class-22-linux-in-devops) | 6 min | Treat the operating system as the starting point for diagnosis. |
| [23 · Optional replay](../Linux/Classes.md#class-23-optional-replay) | 1 min | Use the replay to revisit an unfamiliar step. |
| [24 · Kernel, shell and distribution](../Linux/Classes.md#class-24-kernel-shell-and-distribution) | 19 min | Distinguish the kernel from the tools around it. |
| [25 · Linux virtual machine](../Linux/Classes.md#class-25-linux-virtual-machine) | 11 min | Confirm the remote session before changing files. |
| [26 · Required course notice](../Linux/Classes.md#class-26-required-course-notice) | 1 min | Read the instructor’s notice before the project. |
| [27 · Begin the Nginx project](../Linux/Classes.md#class-27-begin-the-nginx-project) | 19 min | Establish a working baseline before replacing the site. |
| [28 · Service control](../Linux/Classes.md#class-28-service-control) | 9 min | Check service state and request behavior separately. |
| [29 · File navigation](../Linux/Classes.md#class-29-file-navigation) | 20 min | Understand relative and absolute paths. |
| [30 · Filesystem hierarchy](../Linux/Classes.md#class-30-filesystem-hierarchy) | 17 min | Use directory conventions to find evidence. |
| [31 · Publish the site](../Linux/Classes.md#class-31-publish-the-site) | 25 min | Verify the artifact served to the browser. |
| [32 · Editors, packages and sudo](../Linux/Classes.md#class-32-editors-packages-and-sudo) | 35 min | Understand the effect of a change before using elevated privileges. |
| [33 · Permissions and ACLs](../Linux/Classes.md#class-33-permissions-and-acls) | 28 min | Check each directory along the path. |
| [34 · Users and groups](../Linux/Classes.md#class-34-users-and-groups) | 20 min | Test access using the identity that runs the service. |
| [35 · Archives and compression](../Linux/Classes.md#class-35-archives-and-compression) | 19 min | Verify the contents before trusting an archive. |
| [36 · Processes](../Linux/Classes.md#class-36-processes) | 20 min | Identify a busy process before deciding how to act. |
| [37 · Network checks](../Linux/Classes.md#class-37-network-checks) | 26 min | Follow the connection one layer at a time. |
| [38 · System health](../Linux/Classes.md#class-38-system-health) | 19 min | Read load, memory and disk together. |
| [39 · First shell automation](../Linux/Classes.md#class-39-first-shell-automation) | 18 min | Make a repeated task predictable. |

</details>

<details>
<summary><strong>40–50 · Bash</strong></summary>

| Class and topic | Time | Overview |
| --- | --- | --- |
| [40 · Shell and Bash](../Bash/Classes.md#class-40-shell-and-bash) | 6 min | Choose the interpreter the script expects. |
| [41 · Bash environment](../Bash/Classes.md#class-41-bash-environment) | 4 min | Measure the intended host. |
| [42 · Before installing WSL](../Bash/Classes.md#class-42-before-installing-wsl) | 1 min | Check the instructor’s prerequisite note. |
| [43 · Ubuntu under WSL](../Bash/Classes.md#class-43-ubuntu-under-wsl) | 8 min | Confirm the Linux environment is usable. |
| [44 · First Bash script](../Bash/Classes.md#class-44-first-bash-script) | 9 min | Check syntax before execution. |
| [45 · Variables and arguments](../Bash/Classes.md#class-45-variables-and-arguments) | 7 min | Keep configuration separate from check logic. |
| [46 · Arrays](../Bash/Classes.md#class-46-arrays) | 4 min | Store related paths in one collection. |
| [47 · Loops](../Bash/Classes.md#class-47-loops) | 6 min | Apply the same check to every item. |
| [48 · Writing reports](../Bash/Classes.md#class-48-writing-reports) | 7 min | Keep errors with the report they explain. |
| [49 · Conditionals](../Bash/Classes.md#class-49-conditionals) | 8 min | Test exactly at the warning threshold. |
| [50 · Functions](../Bash/Classes.md#class-50-functions) | 6 min | Keep a failure visible after later checks succeed. |

</details>

<details>
<summary><strong>51–75 · Git and GitHub</strong></summary>

| Class and topic | Time | Overview |
| --- | --- | --- |
| [51 · Git workflow overview](../Git/Classes.md#class-51-git-workflow-overview) | 7 min | A change should be easy to inspect and explain. |
| [52 · Optional Git replay](../Git/Classes.md#class-52-optional-git-replay) | 1 min | Use the replay to compare Git states. |
| [53 · Version control](../Git/Classes.md#class-53-version-control) | 6 min | A commit records a project snapshot. |
| [54 · Why teams use Git](../Git/Classes.md#class-54-why-teams-use-git) | 7 min | Use history to investigate behavior. |
| [55 · Git installation](../Git/Classes.md#class-55-git-installation) | 4 min | Verify the executable in the shell you will use. |
| [56 · Repository structure](../Git/Classes.md#class-56-repository-structure) | 7 min | Know where the repository begins. |
| [57 · Initialize a repository](../Git/Classes.md#class-57-initialize-a-repository) | 9 min | Create an isolated workspace for experiments. |
| [58 · Author identity](../Git/Classes.md#class-58-author-identity) | 14 min | Distinguish the author from the account used to push. |
| [59 · Adding files](../Git/Classes.md#class-59-adding-files) | 4 min | Decide which files should enter history. |
| [60 · Status](../Git/Classes.md#class-60-status) | 9 min | Read the change list before staging. |
| [61 · Staging](../Git/Classes.md#class-61-staging) | 4 min | Stage a coherent change. |
| [62 · Committing](../Git/Classes.md#class-62-committing) | 5 min | Describe the behavior the change protects. |
| [63 · History](../Git/Classes.md#class-63-history) | 9 min | Limit history to the file under investigation. |
| [64 · Branches](../Git/Classes.md#class-64-branches) | 8 min | Work on a change without advancing main. |
| [65 · Switching branches](../Git/Classes.md#class-65-switching-branches) | 10 min | Check the working tree before changing context. |
| [66 · Merging](../Git/Classes.md#class-66-merging) | 5 min | Resolve conflicts by deciding what the result should do. |
| [67 · GitHub introduction](../Git/Classes.md#class-67-github-introduction) | 6 min | A remote host makes work reviewable. |
| [68 · GitHub features](../Git/Classes.md#class-68-github-features) | 8 min | Use the right record for each question. |
| [69 · Account setup](../Git/Classes.md#class-69-account-setup) | 9 min | Check what collaborators can see. |
| [70 · Authentication](../Git/Classes.md#class-70-authentication) | 3 min | Use an approved credential for the remote protocol. |
| [71 · Linking a remote](../Git/Classes.md#class-71-linking-a-remote) | 10 min | Verify the destination before pushing. |
| [72 · Synchronizing changes](../Git/Classes.md#class-72-synchronizing-changes) | 6 min | Fetch first when you want to inspect incoming work. |
| [73 · Pushing commits](../Git/Classes.md#class-73-pushing-commits) | 4 min | Publish only the intended branch. |
| [74 · Cloning](../Git/Classes.md#class-74-cloning) | 4 min | Use a fresh checkout to test reproducibility. |
| [75 · Pull requests](../Git/Classes.md#class-75-pull-requests) | 2 min | Explain the reason, test and risk of a change. |

</details>

<details>
<summary><strong>76–88 · DevOps Lifecycle</strong></summary>

| Class and topic | Time | Overview |
| --- | --- | --- |
| [76 · Lifecycle overview](../DevOps-Lifecycle/Classes.md#class-76-lifecycle-overview) | 1 min | Follow a change from a user need to evidence. |
| [77 · Optional lifecycle replay](../DevOps-Lifecycle/Classes.md#class-77-optional-lifecycle-replay) | 1 min | Look for the decision each stage supports. |
| [78 · Software development lifecycle](../DevOps-Lifecycle/Classes.md#class-78-software-development-lifecycle) | 13 min | Connect planning, design, implementation, testing and operation. |
| [79 · SDLC challenges](../DevOps-Lifecycle/Classes.md#class-79-sdlc-challenges) | 6 min | Shorten the time between a mistake and its discovery. |
| [80 · Agile delivery](../DevOps-Lifecycle/Classes.md#class-80-agile-delivery) | 9 min | Use feedback to revise priorities. |
| [81 · Scrum framework](../DevOps-Lifecycle/Classes.md#class-81-scrum-framework) | 12 min | Use a Sprint Goal to coordinate a short cycle of work. |
| [82 · Scrum events and artifacts](../DevOps-Lifecycle/Classes.md#class-82-scrum-events-and-artifacts) | 13 min | Inspect the product and team process separately. |
| [83 · Jira profile](../DevOps-Lifecycle/Classes.md#class-83-jira-profile) | 6 min | Use the right identity and workspace. |
| [84 · Jira Scrum project](../DevOps-Lifecycle/Classes.md#class-84-jira-scrum-project) | 18 min | Turn a goal into observable acceptance criteria. |
| [85 · DevOps responsibilities](../DevOps-Lifecycle/Classes.md#class-85-devops-responsibilities) | 11 min | Make a change repeatable, observable and recoverable. |
| [86 · Continuous integration](../DevOps-Lifecycle/Classes.md#class-86-continuous-integration) | 12 min | Check small changes automatically. |
| [87 · Continuous delivery](../DevOps-Lifecycle/Classes.md#class-87-continuous-delivery) | 7 min | Keep a tested revision ready for production. |
| [88 · Continuous deployment](../DevOps-Lifecycle/Classes.md#class-88-continuous-deployment) | 4 min | Automate promotion only after required checks pass. |

</details>

<details>
<summary><strong>92–99 · AWS · Cloud fundamentals</strong></summary>

- [92 · AWS section introduction](../AWS/classes/89-96-Foundations.md#class-89-aws-section-introduction) · 2 min
- [93 · Cloud computing](../AWS/classes/89-96-Foundations.md#class-90-cloud-computing) · 7 min
- [94 · Deployment models](../AWS/classes/89-96-Foundations.md#class-91-deployment-models) · 5 min
- [95 · Traditional data centers](../AWS/classes/89-96-Foundations.md#class-92-traditional-data-centers) · 5 min
- [96 · Service models](../AWS/classes/89-96-Foundations.md#class-93-service-models) · 6 min
- [97 · Core cloud concepts](../AWS/classes/89-96-Foundations.md#class-94-core-cloud-concepts) · 6 min
- [98 · Benefits and trade-offs](../AWS/classes/89-96-Foundations.md#class-95-benefits-and-trade-offs) · 7 min
- [99 · Comparing providers](../AWS/classes/89-96-Foundations.md#class-96-comparing-providers) · 3 min

</details>

<details>
<summary><strong>100–109 · AWS · Account, billing and CLI</strong></summary>

- [100 · AWS accounts](../AWS/classes/97-106-Account-and-CLI.md#class-97-aws-accounts) · 4 min
- [101 · Account setup](../AWS/classes/97-106-Account-and-CLI.md#class-98-account-setup) · 5 min
- [102 · Free Tier and costs](../AWS/classes/97-106-Account-and-CLI.md#class-99-free-tier-and-costs) · 4 min
- [103 · Account protection](../AWS/classes/97-106-Account-and-CLI.md#class-100-account-protection) · 6 min
- [104 · MFA and passwords](../AWS/classes/97-106-Account-and-CLI.md#class-101-mfa-and-passwords) · 5 min
- [105 · Ways to interact with AWS](../AWS/classes/97-106-Account-and-CLI.md#class-102-ways-to-interact-with-aws) · 8 min
- [106 · Management Console](../AWS/classes/97-106-Account-and-CLI.md#class-103-management-console) · 9 min
- [107 · Install the AWS CLI](../AWS/classes/97-106-Account-and-CLI.md#class-104-install-the-aws-cli) · 3 min
- [108 · Use the AWS CLI](../AWS/classes/97-106-Account-and-CLI.md#class-105-use-the-aws-cli) · 4 min
- [109 · VS Code and the CLI](../AWS/classes/97-106-Account-and-CLI.md#class-106-vs-code-and-the-cli) · 4 min

</details>

<details>
<summary><strong>110–115 · AWS · Regions and IAM</strong></summary>

- [110 · Regions and Availability Zones](../AWS/classes/107-112-Regions-and-IAM.md#class-107-regions-and-availability-zones) · 14 min
- [111 · Identity and Access Management](../AWS/classes/107-112-Regions-and-IAM.md#class-108-identity-and-access-management) · 7 min
- [112 · Users, groups and roles](../AWS/classes/107-112-Regions-and-IAM.md#class-109-users-groups-and-roles) · 9 min
- [113 · IAM user and group exercise](../AWS/classes/107-112-Regions-and-IAM.md#class-110-iam-user-and-group-exercise) · 8 min
- [114 · Sign-in and role creation](../AWS/classes/107-112-Regions-and-IAM.md#class-111-sign-in-and-role-creation) · 5 min
- [115 · IAM policies](../AWS/classes/107-112-Regions-and-IAM.md#class-112-iam-policies) · 10 min

</details>

<details>
<summary><strong>116–122 · AWS · S3, websites and EBS</strong></summary>

- [116 · S3 object storage](../AWS/classes/113-119-Storage.md#class-113-s3-object-storage) · 7 min
- [117 · Availability, durability and replication](../AWS/classes/113-119-Storage.md#class-114-availability-durability-and-replication) · 6 min
- [118 · Storage classes](../AWS/classes/113-119-Storage.md#class-115-storage-classes) · 10 min
- [119 · Bucket demonstration](../AWS/classes/113-119-Storage.md#class-116-bucket-demonstration) · 7 min
- [120 · Static website concepts](../AWS/classes/113-119-Storage.md#class-117-static-website-concepts) · 12 min
- [121 · Static website lab](../AWS/classes/113-119-Storage.md#class-118-static-website-lab) · 9 min
- [122 · Elastic Block Store](../AWS/classes/113-119-Storage.md#class-119-elastic-block-store) · 6 min

</details>

<details>
<summary><strong>123–127 · AWS · VPC networking</strong></summary>

- [123 · Networking overview](../AWS/classes/120-124-Networking.md#class-120-networking-overview) · 1 min
- [124 · Virtual Private Cloud](../AWS/classes/120-124-Networking.md#class-121-virtual-private-cloud) · 4 min
- [125 · Routes, internet gateways and NAT](../AWS/classes/120-124-Networking.md#class-122-routes-internet-gateways-and-nat) · 8 min
- [126 · Design public and private subnets](../AWS/classes/120-124-Networking.md#class-123-design-public-and-private-subnets) · 10 min
- [127 · Security groups and network ACLs](../AWS/classes/120-124-Networking.md#class-124-security-groups-and-network-acls) · 6 min

</details>

<details>
<summary><strong>128–135 · AWS · EC2 and React</strong></summary>

- [128 · AWS compute choices](../AWS/classes/125-132-Compute.md#class-125-aws-compute-choices) · 4 min
- [129 · Virtual machines](../AWS/classes/125-132-Compute.md#class-126-virtual-machines) · 6 min
- [130 · EC2 fundamentals](../AWS/classes/125-132-Compute.md#class-127-ec2-fundamentals) · 4 min
- [131 · EC2 components](../AWS/classes/125-132-Compute.md#class-128-ec2-components) · 6 min
- [132 · Instance families and sizes](../AWS/classes/125-132-Compute.md#class-129-instance-families-and-sizes) · 9 min
- [133 · First instance launch](../AWS/classes/125-132-Compute.md#class-130-first-instance-launch) · 14 min
- [134 · SSH and the HTTP service](../AWS/classes/125-132-Compute.md#class-131-ssh-and-the-http-service) · 8 min
- [135 · Run a React site on a VM](../AWS/classes/125-132-Compute.md#class-132-run-a-react-site-on-a-vm) · 19 min

</details>

<details>
<summary><strong>136–140 · AWS · RDS and EpicBooks</strong></summary>

- [136 · Data types and storage](../AWS/classes/133-137-Databases.md#class-133-data-types-and-storage) · 5 min
- [137 · Relational databases](../AWS/classes/133-137-Databases.md#class-134-relational-databases) · 5 min
- [138 · Managed databases with RDS](../AWS/classes/133-137-Databases.md#class-135-managed-databases-with-rds) · 7 min
- [139 · RDS setup](../AWS/classes/133-137-Databases.md#class-136-rds-setup) · 12 min
- [140 · EpicBooks monolith deployment](../AWS/classes/133-137-Databases.md#class-137-epicbooks-monolith-deployment) · 25 min

</details>

<details>
<summary><strong>141–148 · AWS · Scaling and load balancing</strong></summary>

- [141 · Why scale automatically](../AWS/classes/138-145-Scaling.md#class-138-why-scale-automatically) · 7 min
- [142 · EC2 Auto Scaling groups](../AWS/classes/138-145-Scaling.md#class-139-ec2-auto-scaling-groups) · 4 min
- [143 · Scaling policies](../AWS/classes/138-145-Scaling.md#class-140-scaling-policies) · 8 min
- [144 · Launch templates and older configurations](../AWS/classes/138-145-Scaling.md#class-141-launch-templates-and-older-configurations) · 6 min
- [145 · Load balancing basics](../AWS/classes/138-145-Scaling.md#class-142-load-balancing-basics) · 3 min
- [146 · Elastic Load Balancing choices](../AWS/classes/138-145-Scaling.md#class-143-elastic-load-balancing-choices) · 5 min
- [147 · Listeners, target groups and health](../AWS/classes/138-145-Scaling.md#class-144-listeners-target-groups-and-health) · 5 min
- [148 · Instructor update before deployment](../AWS/classes/138-145-Scaling.md#class-145-instructor-update-before-deployment) · 1 min

</details>

<details>
<summary><strong>149–155 · AWS · Two-tier and three-tier applications</strong></summary>

- [149 · Two-tier deployment](../AWS/classes/146-152-Applications.md#class-146-two-tier-deployment) · 1 h 10 min
- [150 · Debug the two-tier deployment](../AWS/classes/146-152-Applications.md#class-147-debug-the-two-tier-deployment) · 16 min
- [151 · High availability I · Identify failure points](../AWS/classes/146-152-Applications.md#class-148-high-availability-i-identify-failure-points) · 30 min
- [152 · High availability II · Replace application instances](../AWS/classes/146-152-Applications.md#class-149-high-availability-ii-replace-application-instances) · 38 min
- [153 · High availability III · Database recovery](../AWS/classes/146-152-Applications.md#class-150-high-availability-iii-database-recovery) · 20 min
- [154 · Book Review architecture](../AWS/classes/146-152-Applications.md#class-151-book-review-architecture) · 11 min
- [155 · Deploy the Book Review application](../AWS/classes/146-152-Applications.md#class-152-deploy-the-book-review-application) · 1 h 24 min

</details>


### Azure · 156–166

| Lesson | Time | What you’ll learn |
| --- | --- | --- |
| [156 · Azure introduction](../Azure/README.md#class-156-azure-introduction) | 3 min | Follow a request across Azure services. |
| [157 · Live session replay](../Azure/README.md#class-157-live-session-replay) | 1 min | Use the replay to reconstruct one decision. |
| [158 · Azure account](../Azure/README.md#class-158-azure-account) | 21 min | Separate identity, billing and resource scope. |
| [159 · Create Azure account I](../Azure/README.md#class-159-create-azure-account-i) | 2 min | Check the environment before registration. |
| [160 · Create Azure account II](../Azure/README.md#class-160-create-azure-account-ii) | 2 min | Verify access and cost visibility after setup. |
| [161 · Azure global infrastructure](../Azure/README.md#class-161-azure-global-infrastructure) | 13 min | Distinguish a Region from an availability zone. |
| [162 · Azure architecture and resource management](../Azure/README.md#class-162-azure-architecture-and-resource-management) | 10 min | Choose where to group resources and assign access. |
| [163 · Azure compute](../Azure/README.md#class-163-azure-compute) | 34 min | Choose a runtime by operational responsibility. |
| [164 · Azure networking](../Azure/README.md#class-164-azure-networking) | 37 min | Trace inbound and outbound paths separately. |
| [165 · Azure storage](../Azure/README.md#class-165-azure-storage) | 18 min | Choose storage from the application’s access pattern. |
| [166 · Azure databases](../Azure/README.md#class-166-azure-databases) | 13 min | Use query patterns to select a database. |

### Terraform · 167–188

| Lesson | Time | What you’ll learn |
| --- | --- | --- |
| [167 · Terraform introduction](../Terraform/README.md#class-167-terraform-introduction) | 4 min | Connect a cloud object to its Terraform address. |
| [168 · Infrastructure as Code](../Terraform/README.md#class-168-infrastructure-as-code) | 12 min | Describe the desired state and review differences. |
| [169 · Why Terraform](../Terraform/README.md#class-169-why-terraform) | 10 min | Evaluate repeatability, reviewability and provider differences. |
| [170 · Installing Terraform](../Terraform/README.md#class-170-installing-terraform) | 2:07 | Verify which Terraform executable your shell uses. |
| [171 · First Terraform script](../Terraform/README.md#class-171-first-terraform-script) | 38:17 | Read a configuration and follow a change from initialization to cleanup. |
| [172 · Terraform for Azure](../Terraform/README.md#class-172-terraform-for-azure) | 20:01 | Explain which identity acts in which subscription. |
| [173 · Create an Azure storage account](../Terraform/README.md#class-173-create-an-azure-storage-account) | 17:05 | Connect a storage account to its resource group. |
| [174 · Terraform resources](../Terraform/README.md#class-174-terraform-resources) | 5:12 | Distinguish a Terraform address from a remote object name. |
| [175 · Debugging Terraform](../Terraform/README.md#class-175-debugging-terraform) | 2:28 | Use the first failing command to narrow down the problem. |
| [176 · Troubleshooting practice](../Terraform/README.md#class-176-troubleshooting-practice) | 3:19 | Correct a broken reference and verify the fix. |
| [177 · Terraform state](../Terraform/README.md#class-177-terraform-state) | 20:25 | Explain how Terraform recognizes existing infrastructure. |
| [178 · Terraform providers](../Terraform/README.md#class-178-terraform-providers) | 11:06 | Separate provider requirements from provider configuration. |
| [179 · Multi-cloud setup in Terraform](../Terraform/README.md#class-179-multi-cloud-setup-in-terraform) | 11:18 | Configure independent AWS and Azure providers in one root module. |
| [180 · Create infrastructure for a React application](../Terraform/README.md#class-180-create-infrastructure-for-a-react-application) | 4:36 | Trace the dependencies for an Azure VM serving React. |
| [181 · Multi-region setup in Terraform](../Terraform/README.md#class-181-multi-region-setup-in-terraform) | 8:25 | Use provider aliases and choose resource locations explicitly. |
| [182 · Terraform variables](../Terraform/README.md#class-182-terraform-variables) | 36:04 | Define typed inputs, reusable locals and outputs. |
| [183 · Dynamic variables in Terraform](../Terraform/README.md#class-183-dynamic-variables-in-terraform) | 22:36 | Supply environment-specific values without duplicating infrastructure. |
| [184 · Conditional expressions](../Terraform/README.md#class-184-conditional-expressions) | 16:14 | Select values and optionally create resources. |
| [185 · Terraform built-in functions](../Terraform/README.md#class-185-terraform-built-in-functions) | 15:36 | Transform inputs and enforce consistent naming. |
| [186 · Terraform modules](../Terraform/README.md#class-186-terraform-modules) | 8:34 | Break infrastructure into reusable, versioned building blocks. |
| [187 · Creating your first Terraform module](../Terraform/README.md#class-187-creating-your-first-terraform-module) | 9:58 | Build a network module with an explicit interface. |
| [188 · Guided lab VM using a VNet module](../Terraform/README.md#class-188-guided-lab-vm-using-a-vnet-module) | 12:07 | Connect a VM to a module-created subnet. |

### Ansible · 189–198

| Lesson | Time | What you’ll learn |
| --- | --- | --- |
| [189 · Ansible configuration management](../Ansible/README.md#class-189-ansible-configuration-management) | 3:07 | Explain where Ansible fits after provisioning. |
| [190 · Why Ansible matters](../Ansible/README.md#class-190-why-ansible-matters) | 21:14 | Understand agentless, repeatable host configuration. |
| [191 · Ansible vs Python vs Shell](../Ansible/README.md#class-191-ansible-vs-python-vs-shell) | 7:39 | Choose an automation tool for the problem. |
| [192 · How Ansible works](../Ansible/README.md#class-192-how-ansible-works) | 13:36 | Follow a task from the control node to managed hosts. |
| [193 · Installing Ansible on Linux](../Ansible/README.md#class-193-installing-ansible-on-linux) | 8:40 | Prepare a Linux control node and verify commands. |
| [194 · Installing Ansible on Windows](../Ansible/README.md#class-194-installing-ansible-on-windows) | 7:59 | Use WSL as a Linux control environment. |
| [195 · Ansible installation steps](../Ansible/README.md#class-195-ansible-installation-steps) | 3:30 | Confirm dependencies and executable paths before automation. |
| [196 · Setting up your development environment](../Ansible/README.md#class-196-setting-up-your-development-environment) | 4:19 | Organize a source-controlled automation workspace. |
| [197 · Setting up SSH access](../Ansible/README.md#class-197-setting-up-ssh-access) | 22:07 | Authenticate to hosts safely using SSH keys. |
| [198 · Understanding inventory](../Ansible/README.md#class-198-understanding-inventory) | 28:53 | Group hosts and inspect their connection variables. |

## Matching older notes to the player

**December 30 update** — Numbering is reconstructed from the December 28 player baseline (Terraform starts at 167) and the December 30 public Udemy curriculum: 22 timed Terraform lectures followed by Ansible. Direct verification of the signed-in player on December 30 was unavailable. Untimed assignments/quizzes are not numbered or marked complete.


**December 28 update** — Sections 1–6 retain the earlier guide numbers. The AWS links above use current player numbers 92–155. The linked AWS files preserve their original headings and display the player number next to the duration. Subtract three from an AWS player number to find its older guide number. For example, the last AWS deployment is player 155 and guide 152. [Compare all 64 pairs](../AWS/classes/README.md).

### December 16 numbering


Udemy added nine setup classes before Essentials. For the original classes 1–79, **add nine** to find the December 16 number. The [December 16 course outline](../README.md#course-progress) uses the updated numbering. Older PDFs, project records and daily log entries retain their original references.

| Topic | Original | December 16 |
| --- | --- | --- |
| Essentials | 1–12 | 10–21 |
| Linux | 13–30 | 22–39 |
| Bash | 31–41 | 40–50 |
| Git | 42–66 | 51–75 |
| Lifecycle | 67–79 | 76–88 |

## Scope

These original summaries use the December 16, 2026 course sidebar, earlier lesson notes and repository examples. They are study aids, not a transcript. Practice prompts describe suggested work. The exact instructor notices in classes 26, 42 and 145 should be read in Udemy. For AWS classes 148–150 the focus of each part is suggested. Quizzes are excluded. [AWS assignments](../AWS/Assignments.md) are separate.

The new setup section remains unreviewed. Sections 2–8 are completed. Section 9 lessons 167–188 are complete; section 10 is complete through 198. Assignment completion remains unconfirmed. [Remaining sections](Tools.md#coming-up) are on the roadmap.
