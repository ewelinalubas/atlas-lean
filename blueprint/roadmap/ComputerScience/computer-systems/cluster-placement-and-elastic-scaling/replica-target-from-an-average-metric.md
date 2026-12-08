# Horizontal scaling from an average metric

A replica controller can convert an average per-replica load into a target replica count by multiplying the current count by the ratio of measured load to desired load and rounding upward.

For a positive current count $n$ (a natural number), a measured average $a\ge0$ and a positive target $t$ (both real numbers), with $a$ and $t$ expressed in the same units, the basic Kubernetes horizontal-autoscaling raw recommendation (a natural number) is

$$
n_{\mathrm{raw}}=\left\lceil n\frac{a}{t}\right\rceil.
$$

## Sources

- Kubernetes documentation for version 1.32, "Horizontal Pod Autoscaling", source file `content/en/docs/tasks/run-application/horizontal-pod-autoscale.md` of the `kubernetes/website` repository on its `release-1.32` branch, pinned at commit 399e9adaf04e5e10b118a7c4673ff812f6d0d0c8 (the branch's last change to this file, 18 February 2025): <https://github.com/kubernetes/website/blob/399e9adaf04e5e10b118a7c4673ff812f6d0d0c8/content/en/docs/tasks/run-application/horizontal-pod-autoscale.md>. Section "How does a HorizontalPodAutoscaler work?" (scaling down only above the configured minimum); section "Algorithm details": the formula $desiredReplicas = \lceil currentReplicas \times currentMetricValue / desiredMetricValue \rceil$, the `200m`/`100m` doubling and `50m` halving example, the tolerance (0.1 by default), missing metrics and not-yet-ready Pods, the largest recommendation over several metrics, and the downscale stabilization window; section "Scaling on multiple metrics" (the configured overall maximum); section "Configurable scaling behavior": stabilization windows, scaling policies and the minimum allowed replicas.
