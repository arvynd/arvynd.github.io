+++
title = "Hello, world"
date = 2026-12-16
description = "Why I'm starting this blog."
draft = true

[taxonomies]
tags = ["meta"]
+++

This is a placeholder first post. Replace it with your own, then set `draft = false`.

Code blocks are highlighted and follow the reader's light or dark mode:

```python
import pandas as pd

def mape(actual: pd.Series, forecast: pd.Series) -> float:
    return (abs(actual - forecast) / actual).mean() * 100
```

```rust
fn main() {
    println!("hello from zola");
}
```
