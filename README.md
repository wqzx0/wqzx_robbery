# wqzx_robbery

Run timed register and safe robberies with configurable rewards, police alerts and location cooldowns.

## Installation

1. Install and start `ox_lib`, `es_extended`, `ox_target`, `ox_inventory`. Enable OneSync.
2. Place the resource in `resources/[local]/wqzx_robbery` with `fxmanifest.lua` directly inside.
3. Review the setup below and edit [shared/config.lua](shared/config.lua).
4. Add this line to `server.cfg` after the dependencies.

```cfg
ensure wqzx_robbery
```

## Gameplay defaults

Target a configured location with ox_target and complete the timed action. Verify that your inventory supports the item names below.

| Target | Requirement | Duration | Reward |
| --- | --- | --- | --- |
| Register | Equipped firearm | 10 seconds | 2,500–8,000 `money` |
| Safe | `lockpick` | 18 seconds | 5,000–15,000 `black_money` |

## Server settings

- Add locations to `Config.Points` using a `kind` of `'register'` or `'safe'` and a `pos` set to a `vector3`.
- Edit `Config.Rewards` to change amounts, items and durations in milliseconds. `Config.RequireFirearm` applies to registers only.
- Each location has a 900-second cooldown. Change `Config.Cooldown` to adjust it.
- `Config.Police` includes police, sheriff and trooper jobs. Officers cannot rob by default. Set `Config.MinimumPolice` above zero to require officers online.
- `Config.Dispatch` defaults to `'internal'`. Test alerts with an officer before switching to an external dispatch integration.

## Languages

English is the default. Set `Config.Locale = 'cs'` in [shared/config.lua](shared/config.lua) for Czech. Edit [English](locales/en.json) or [Czech](locales/cs.json) translations and restart the resource to apply changes.

## Credits and license

Adapted by [WQZX](https://github.com/wqzx0) from [nwvh/wx_robbery](https://github.com/nwvh/wx_robbery). See [LICENSE](LICENSE).
