# grid

Site root. Each publish is a commit tagged `b<N>`; the loader watches those tags.

```bash
./publish.sh
```

That bumps `build.txt`, commits, tags `b<N>`, and pushes. Open tabs update within
~3 s of jsDelivr indexing the tag (usually 30–60 s after the push).

The frozen loader is `loader.txt`:

    https://cdn.jsdelivr.net/gh/0CarterMD0/grid@main/loader.txt
