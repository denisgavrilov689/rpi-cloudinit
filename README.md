```bash
for node in rpi1 rpi6; do
  mkdir -p "out/$node"
  NODE="$node" envsubst '${NODE}' < user-data.tpl > "out/$node/user-data"
done
```