# Release Notes

## Version 2.0

The **core engine** was rewritten and *startup time* dropped by 40%.

Main changes:

- Fixed a memory leak in the parser
- Added support for the `TYPST_ROOT` env var
- Details in the [documentation](https://typst.app)

Migration steps:

1. Update the config file
2. Run the migration script
3. Restart the service

> Note: Back up your project before upgrading.

```python
def hello():
    return "world"
```
