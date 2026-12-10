# Works on my machine

Someone loosened `textfmt` to "always get the latest fixes". It still works in their old virtualenv. In CI, which installs fresh every time, the app now crashes.

An unpinned requirement means "whatever is newest **today**". When a dependency ships a new major version with breaking changes, every fresh install picks it up, while existing environments keep the old one. That's how "works on my machine" happens. A version range like `>=2.0,<3` takes bug fixes but not breaking changes (by semantic versioning's convention).

## Your task

1. Install fresh (`rm -rf .venv` first) and run the app. What changed in `textfmt`?
2. Constrain `textfmt` in `requirements.txt` so fresh installs work, while still allowing 2.x fixes.
