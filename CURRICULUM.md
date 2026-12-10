# Curriculum

The goal is people who can walk into a broken system and fix it, not people who can recite flags.
Every lab is built the same way:

- **Real systems.** Each lab runs a real Docker daemon, a real Kubernetes cluster (k3s) or a real
  toolchain. The failures are the ones that page people at 3 a.m.
- **Investigate, don't guess.** Each step teaches the tool that finds the cause (`docker logs`,
  `kubectl describe`, events, endpoints, `nslookup`), not just the fix.
- **One idea per step, building up.** Steps in a lab, and labs in a track, go from symptom-reading
  to design judgement: why the fix is right, and what the tempting wrong fix costs.
- **Checks prove behaviour.** Checks run the system and reject shortcuts (deleting the deny-all,
  `STOPSIGNAL SIGKILL`, hard-coding an IP).

Every lab below is written and verified against a real environment. Each track runs from beginner to advanced, in the order listed; the app shows them in that order (`level`, then `order` in `lab.json`).

## Docker

| Lab | Level | Covers |
| --- | --- | --- |
| Your first containers | Beginner | `docker run`, publishing ports, logs and env vars, bind mounts, container names |
| Your first Dockerfile | Beginner | `COPY` and the build context, foreground processes, container ports, image tags |
| An image you'd ship | Intermediate | build context and `.dockerignore`, image size, PID 1 and signals, non-root users |
| Containers that won't stay up | Intermediate | listen addresses and published ports, restart loops, user-defined networks and DNS, volumes |
| Compose that half works | Intermediate | `depends_on` vs readiness and healthchecks, variable precedence, bind mounts that hide the image, scaling |
| Builds that are slow and leaky | Advanced | layer cache order, cache-busting build args, multi-stage builds, secrets leaked into layers |
| The container that ate the host | Advanced | memory limits and OOM kills, CPU throttling, log rotation, pruning without losing data |
| Locked down | Advanced | read-only root, dropped capabilities, secrets as files, admin ports off the network |

## Kubernetes

| Lab | Level | Covers |
| --- | --- | --- |
| First steps with kubectl | Beginner | namespaces, scaling from YAML, a rolling release, Services, unmanaged pods |
| Pods that won't run | Intermediate | ImagePullBackOff, CrashLoopBackOff, Pending and requests, readiness probes |
| Rollouts that go wrong | Intermediate | liveness vs startup probes, zero-downtime rolling updates and preStop, rollback |
| Config and Secrets | Intermediate | base64 and invisible bytes, env read once at start, namespace-bound Secrets, envFrom names |
| Jobs, CronJobs and init containers | Intermediate | init containers, backoffLimit and immutable Jobs, parallelism vs deadlines, running a CronJob now |
| The Service that gets no traffic | Advanced | selectors and endpoints, targetPort, DNS across namespaces, NetworkPolicy |
| Storage that keeps its data | Advanced | emptyDir vs PVCs, StorageClasses and Pending claims, StatefulSets and headless Services |
| Who is allowed to do that | Advanced | Roles and bindings, ServiceAccount subjects, least privilege, resourceNames |
| Scheduling and limits | Advanced | OOMKilled, ResourceQuota, taints and tolerations, node selectors |

## Go

| Lab | Level | Covers |
| --- | --- | --- |
| The inventory service won't build | Beginner | module paths, goroutine deadlocks, map iteration order |
| Races, leaks and lost deadlines | Intermediate | the race detector, goroutine leaks, context cancellation, WaitGroup misuse |
| A service under load | Advanced | server timeouts, connection reuse, client timeouts, graceful shutdown |

## Python

| Lab | Level | Covers |
| --- | --- | --- |
| The app that won't start | Beginner | virtualenvs, shadowed modules, the executable bit |
| Tests pass on my machine | Beginner | working-directory paths, mutable defaults, Decimal for money |
| Dependency hell | Intermediate | resolver conflicts, unpinned major versions, undeclared transitive imports |
| Async that isn't | Advanced | blocking the event loop, sequential awaits, fire-and-forget tasks, swallowed cancellation |

## Next

Candidates for later: Docker registries and multi-arch builds; Kubernetes Ingress, HPA, PodDisruptionBudgets
and Helm; Go profiling with pprof; Python packaging and memory profiling.
