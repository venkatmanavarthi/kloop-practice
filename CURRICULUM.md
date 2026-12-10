# Curriculum

The goal is people who can walk into a broken system and fix it, not people who can recite flags.
Every lab is built the same way:

- **Teach, then break.** Each lab alternates **Learn** steps (do or build the thing on a working
  system) with **Fix** steps (something you just learned breaks; find out why and fix it). You
  always meet a failure after the idea it tests, so fixing it reinforces the idea instead of
  being a guess.
- **Real systems.** Each lab runs a real Docker daemon, a real Kubernetes cluster (k3s) or a real
  toolchain. The failures are the ones that page people at 3 a.m.
- **Investigate, don't guess.** Each step teaches the tool that finds the cause (`docker logs`,
  `kubectl describe`, events, endpoints, `nslookup`), not just the fix.
- **One idea per step, building up.** Steps in a lab, and labs in a track, go from symptom-reading
  to design judgement: why the fix is right, and what the tempting wrong fix costs.
- **Checks prove behaviour.** Checks run the system and reject shortcuts (deleting the deny-all,
  `STOPSIGNAL SIGKILL`, hard-coding an IP).

Every lab below is written and verified against a real environment. Each track runs from beginner to advanced, in the order listed; the app shows them in that order (`level`, then `order` in `lab.json`).

## Linux

| Lab | Level | Steps (L = learn, F = fix) |
| --- | --- | --- |
| First steps in the shell | Beginner | L: Find your way around, L: Search files, L: Pipes, F: The report is wrong, L: How the shell finds commands, F: The nightly backup never runs |
| Users and permissions | Beginner | L: Users and groups, L: Permission bits, F: The backup fails every night, L: Shared folders, F: Bob can't edit the plan, F: Anyone can read the database password |
| Processes and signals | Intermediate | L: Processes, L: Signals, F: The site is slow, L: What a process has open, F: The site is down for maintenance… still, F: The worker won't start after a crash |
| Disks and networks | Advanced | L: Disk space, F: No space left on device, F: The disk is full, but nothing is using it, L: Names and addresses, F: The app can't reach its database, L: Listening sockets, F: Other servers can't reach the API |

## Docker

| Lab | Level | Steps (L = learn, F = fix) |
| --- | --- | --- |
| Your first containers | Beginner | L: Your first container, L: Publish a port, F: Running, but nobody can reach it, L: Settings and logs, F: It stops straight away, L: Today's specials, F: The name is already in use |
| Your first Dockerfile | Beginner | L: Write a Dockerfile, F: The build fails, L: What a container runs, F: The container exits at once, L: EXPOSE and -p, F: Published, but refused, L: Tags are names, F: Unable to find image |
| An image you'd ship | Intermediate | L: Build and run the shop, F: COPY can't find a folder that's right there, L: Where the size comes from, F: A 130 MB image for a 1 KB website, L: How containers stop, F: Ten seconds to stop, L: Who a container runs as, F: The deploy gate says no |
| Containers that won't stay up | Intermediate | L: Containers talking to containers, F: Running, but nobody can connect, L: Restart policies, F: Up, down, up, down, F: bad address 'db', L: Volumes outlive containers, F: Yesterday's orders are gone |
| Compose that half works | Intermediate | L: Your first compose.yaml, F: Started isn't ready, L: Variables in compose.yaml, F: The password is right there, L: Mounting files into a service, F: The site is gone, F: One api isn't enough |
| Builds that are slow and leaky | Advanced | L: Read an image's history, F: Every build reinstalls everything, F: Cached locally, rebuilt in CI, L: Build stages, F: 140 MB to print one line, L: An image is just files, F: The token is in the image |
| The container that ate the host | Advanced | L: Limits and docker stats, F: Exit code 137, F: Slow, but not busy, L: Where logs live, F: The disk fills up with logs, F: Free space, keep the data |
| Locked down | Advanced | L: A read-only container, F: Read-only root, L: Capabilities, F: Only the capabilities it needs, F: The password in plain sight, L: Where a port is published, F: The admin pages, open to everyone |

## Kubernetes

The labs from Ingress onwards run k3s v1.33, whose bundled Traefik serves both Ingress and the
Gateway API; the autoscaling lab keeps k3s's metrics-server; the Helm lab installs the `helm`
binary from the `alpine/helm` image.

| Lab | Level | Steps (L = learn, F = fix) |
| --- | --- | --- |
| First steps with kubectl | Beginner | L: Look around the cluster, L: Three copies for the sale, L: Release version 2.0, F: One address for three pods, F: The pod nobody manages |
| Pods that won't run | Intermediate | L: Write a Pod, F: ImagePullBackOff, L: When a container ends, F: CrashLoopBackOff, L: What the node can hold, F: Pending forever, L: Who gets traffic, F: Running, but never Ready |
| Rollouts that go wrong | Intermediate | L: Liveness probes restart containers, F: Killed while starting, F: Every deploy is an outage, L: Rollout history, F: A bad release |
| Config and Secrets | Intermediate | L: ConfigMaps, L: Secrets are encoded, not encrypted, F: The password is wrong, but it's right, F: Applied, but nothing changed, F: A Secret in another namespace, F: Debug logging that isn't |
| Jobs, CronJobs and init containers | Intermediate | L: Init containers, F: Stuck in Init, L: Run a Job, F: The migration failed, F: Out of time, L: Cron schedules, F: Run the nightly report now |
| The Service that gets no traffic | Advanced | L: Services, labels and endpoints, F: A Service with no endpoints, F: Endpoints, but connection refused, L: Service DNS names, F: Can't resolve "catalog", F: Zero trust, zero traffic |
| Storage that keeps its data | Advanced | L: Claim some storage, F: Orders vanish on restart, L: Storage classes, F: Stuck in Pending, F: Two databases, two disks |
| Who is allowed to do that | Advanced | L: Roles and bindings, F: CI can't deploy, F: Forbidden again, L: What can it do?, F: The monitoring agent is cluster-admin, F: One Secret, not all of them |
| Scheduling and limits | Advanced | L: Requests and limits, F: OOMKilled, F: A Deployment with no pods, L: Labels and taints on nodes, F: Reserved for batch work, F: Only on SSD nodes |
| Traffic from outside: Ingress and Gateway API | Advanced | L: Route a host to a Service, F: Applied, but the edge says 404, F: The storefront's 404 on /api/orders, L: Gateways and HTTPRoutes, F: Route not accepted, F: 500 on /reviews |
| Autoscaling with the HPA | Advanced | L: Scale on CPU, F: cpu: <unknown>, F: Every deploy drops to one pod, L: Scaling down gently, F: The autoscaler stopped scaling |
| Draining a node without an outage | Advanced | L: Cordon, drain, uncordon, F: The release that never finishes, L: Disruption budgets, F: The drain that never finishes, F: A budget that protects nothing, F: Stuck on pods that were already down |
| Shipping with Helm | Advanced | L: Install a chart, L: Values for production, F: One pod and a dev banner, F: The upgrade that won't render, F: A bad release, F: Helm won't take it over |
| Debugging pods with no shell | Advanced | L: A shell for a pod that has none, F: Connection refused, and no netstat, F: The debug container won't start, F: Crashes before you can look |

## Python

| Lab | Level | Steps (L = learn, F = fix) |
| --- | --- | --- |
| The app that won't start | Beginner | L: Virtual environments, F: The virtualenv points nowhere, L: Where imports come from, F: json has no attribute dumps, L: Running a script, F: A start script from Windows |
| Tests pass on my machine | Beginner | L: Write a test, F: Works here, fails in CI, F: Passes alone, fails together, L: Floats are approximate, F: Three apples cost 0.30000000000000004 |
| Dependency hell | Intermediate | L: How pip resolves, F: ResolutionImpossible, L: Freezing an environment, F: Works on my machine, F: The import nobody declared |
| Async that isn't | Advanced | L: One thread, many waits, F: One slow call freezes everything, F: Awaited one at a time, F: Orders that weren't saved, F: The timeout that never fires |

## Go

| Lab | Level | Steps (L = learn, F = fix) |
| --- | --- | --- |
| The inventory service won't build | Beginner | L: Modules and packages, F: The build can't find its own packages, L: Goroutines and channels, F: All goroutines are asleep, L: Write a test, F: The test that fails on Tuesdays |
| Races, leaks and lost deadlines | Intermediate | L: The race detector, F: Concurrent map writes, F: Goroutines that never end, L: Contexts and deadlines, F: The deadline nobody honours, F: Some prices go missing |
| A service under load | Advanced | L: How a client times out, F: A thousand idle connections, F: A new connection for every call, F: Hung on the pricing service, F: Every deploy drops requests |

## Next

Candidates for later: an incident capstone per track (several faults at once, from earlier labs, no
step-by-step guidance); Linux systemd, cron and TLS; Docker registries and multi-arch builds; Go profiling with pprof; Python packaging
and memory profiling.
