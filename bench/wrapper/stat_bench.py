import json
from collections import defaultdict

# 加载数据
with open('result.json', 'r') as f:
    data = json.load(f)

# 定义参考方案和要比较的方案
reference_key = "origin"
target_keys = [
    "llsct", 
    "LightCut", 
    "LightSLH", 
    "fence",
    "SSLH", 
    "LightFence"
]

# 统计结构：dict of dict
results = defaultdict(list)

for entry in data:
    key = (entry["benchmark"], entry["lib"], entry["size"])
    base = float(entry.get(reference_key, 0.0))
    if base == 0.0:
        continue  # 避免除以 0

    row = {}
    for method in target_keys:
        if method in entry:
            val = float(entry[method])
            overhead = (val - base) / base * 100
            row[method] = overhead
    results[key].append(row)

# 打印结果
for (benchmark, lib, size), rows in results.items():
    print(f"\n=== Benchmark: {benchmark}, Lib: {lib}, Size: {size} ===")
    for row in rows:
        for method, overhead in row.items():
            print(f"{method:30s}: {overhead:7.2f}%")
