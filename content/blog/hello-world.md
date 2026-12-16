+++
title = "Hello, world"
date = 2026-12-16
description = "Why I'm starting this blog."
draft = false

[taxonomies]
tags = ["meta"]
+++

First post. I'll be writing here about forecasting, ML systems, Rust, Linux and whatever else I'm into.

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
