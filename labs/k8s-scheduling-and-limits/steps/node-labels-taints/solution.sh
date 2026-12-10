set -e
cd "$LAB_DIR"
node=$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}')
kubectl label node "$node" lab-zone=practice --overwrite >/dev/null
mkdir -p notes
t=$(kubectl get node "$node" -o jsonpath='{range .spec.taints[*]}{.key}={.value}:{.effect}{"\n"}{end}')
echo "${t:-none}" > notes/taints.txt
