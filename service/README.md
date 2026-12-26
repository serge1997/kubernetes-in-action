## Service

Service enabling clients to discover and talk to pods.
Pods são efêmeros, ganham IP só depois de agendados e têm várias cópias: clientes não podem depender de IPs de pods. O Service dá um nome e um IP estáveis na frente de um grupo de pods (escolhidos por labels), descoberto por DNS. Para fora do cluster: NodePort, LoadBalancer e Ingress. A readinessProbe decide quem recebe tráfego.

## Service properties

| Property | Location | Description | Default | Values |
|----------|----------|-------------|---------|--------|
| `sessionAffinity` | `spec` | ClientIP send a same client always to the same pod | None | ClientIP and None |
`internalTrafficPolicy` | `spec` | controls how a node routes external traffic: - `Cluster` (default): the node that receives the request can forward it to a pod on another node. - `Local`: the node that receives the request sends it only to a pod on that same node (no extra hop). If the node has no local pod, the request is dropped. | Cluster | Cluster | Cluster, Local