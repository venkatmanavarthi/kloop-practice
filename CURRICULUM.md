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

Status: ✅ written and verified · 🔜 next

## Docker

| | Lab | Level | Covers |
| --- | --- | --- | --- |
| ✅ | An image you'd ship | Intermediate | build context and `.dockerignore`, layer size, PID 1 and signals, non-root users |
| ✅ | Containers that won't stay up | Intermediate | listen addresses and published ports, restart loops, user-defined networks and DNS, volumes |
| 🔜 | Builds that take forever | Intermediate | layer cache order, cache busting, multi-stage builds, BuildKit cache mounts |
| 🔜 | Compose that half works | Intermediate | `depends_on` vs readiness, healthchecks, env files and precedence, profiles |
| 🔜 | The container that ate the host | Advanced | memory limits and OOM kills, CPU throttling, log growth, `docker system df` and pruning |
| 🔜 | Locked down | Advanced | read-only root filesystems, dropped capabilities, seccomp, secrets that leak into layers |

## Kubernetes

| | Lab | Level | Covers |
| --- | --- | --- | --- |
| ✅ | Pods that won't run | Intermediate | ImagePullBackOff, CrashLoopBackOff, Pending and requests, readiness probes |
| ✅ | The Service that gets no traffic | Advanced | selectors and endpoints, targetPort, DNS across namespaces, stale env, NetworkPolicy |
| 🔜 | Rollouts that go wrong | Intermediate | stuck rollouts, `maxUnavailable` and `maxSurge`, rollback, liveness probes that kill healthy pods |
| 🔜 | Config and secrets | Intermediate | ConfigMap volumes vs env, Secret encoding, immutable config, projected volumes |
| 🔜 | Storage that won't bind | Advanced | PVC Pending, StorageClasses, access modes, StatefulSet volume claims |
| 🔜 | Who's allowed to do that | Advanced | ServiceAccounts, Roles and RoleBindings, `kubectl auth can-i`, least privilege |
| 🔜 | Nodes under pressure | Advanced | limits and OOMKilled, QoS classes, evictions, taints, tolerations and affinity |
| 🔜 | Jobs, CronJobs and init containers | Intermediate | backoffLimit, completions, concurrency policy, init ordering |

## Go

| | Lab | Level | Covers |
| --- | --- | --- | --- |
| ✅ | The inventory service won't build | Beginner | module paths, goroutine deadlocks, map iteration order |
| 🔜 | Races and leaks | Intermediate | the race detector, mutexes vs channels, goroutine leaks, context cancellation |
| 🔜 | A service under load | Advanced | HTTP timeouts, connection reuse, pprof, graceful shutdown |

## Python

| | Lab | Level | Covers |
| --- | --- | --- | --- |
| ✅ | The app that won't start | Beginner | virtualenvs, shadowed modules, CRLF and the executable bit |
| ✅ | Tests pass on my machine | Beginner | working-directory paths, mutable defaults, Decimal for money |
| 🔜 | Dependency hell | Intermediate | pinning, lock files, conflicting requirements, `pip check` |
| 🔜 | Async that isn't | Advanced | blocking calls in the event loop, gather vs sequential awaits, cancellation |
