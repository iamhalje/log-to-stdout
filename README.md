# log-to-stdout

Minimal sidecar container that tails log files and pipes them to stdout

## Usage

Pass log file paths as arguments:

```sh
log-to-stdout /logs/app.log /logs/error.log
```

Multiple files are tailed simultaneously and output is interleaved
Files that don't exist yet are handled gracefully — tail will start streaming once they appear

---

## Kubernetes

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: myapp
spec:
  replicas: 2
  selector:
    matchLabels:
      app: myapp
  template:
    metadata:
      labels:
        app: myapp
    spec:
      containers:
        - name: app
          image: myapp:latest
          volumeMounts:
            - name: logs
              mountPath: /logs
        - name: log-to-stdout
          image: docker.io/halje/log-to-stdout:latest
          args:
            - /logs/app.log
          resources:
            requests:
              cpu: 1m
              memory: 8Mi
            limits:
              memory: 16Mi
          volumeMounts:
            - name: logs
              mountPath: /logs
      volumes:
        - name: logs
          emptyDir: {}
```
