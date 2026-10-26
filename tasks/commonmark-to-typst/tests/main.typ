= Release Notes

== Version 2.0

The *core engine* was rewritten and _startup time_ dropped by 40%.

Main changes:

- Fixed a memory leak in the parser
- Added support for the `TYPST_ROOT` env var
- Details in the #link("https://typst.app")[documentation]

Migration steps:

+ Update the config file
+ Run the migration script
+ Restart the service

#quote(block: true)[Note: Back up your project before upgrading.]

```python
def hello():
    return "world"
```
