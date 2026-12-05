# 01: Example lab

**Level**: Beginner · **Duration**: about 10 minutes · **Environment**: Linux or macOS, Docker + kind · **Cost**: free
**Versions**: kind v0.31.0 (node image `kindest/node:v1.35.0`)
**Verified**: not yet

Replace this file with the lab. Keep the header: level, duration, environment, cost, pinned versions, and the "Verified" date of the last real run.

## Steps

### 1. Create the cluster

```bash
make cluster-up
```

### 2. Apply the manifests

```bash
make lab LAB=01-example
```

### 3. Verify

```bash
make verify LAB=01-example
```

> Expected: paste the real output of the command here, unedited.

### 4. Clean up

```bash
make clean
```
