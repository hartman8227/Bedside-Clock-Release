# Bedside Clock (Midnight UI) — v1

A touchscreen bedside clock for Home Assistant. It runs ESPHome on a cheap 2.8"
ESP32 display board and sits in a 3D-printed wedge case. The screen shows:

- the time and date, and a calendar;
- the room's temperature and humidity, with 24-hour graphs;
- the weather;
- controls for the lights, switches and thermostat in the clock's room.

It also has four alarms that ring on the clock itself, so they still work while
Home Assistant is down.

![Clock face and climate pages](docs/images/screen-mockup.png)

**v1** is the build that has been in daily use since December 2026: firmware 3.19.4,
case revision r10 with the r6 spacer rings, an SHT45 sensor and a speaker. It runs
on USB power. It is the version to build.

The clock itself needs only the board, Wi-Fi and Home Assistant. Every other
feature is optional. Until a feature is set up it is either hidden or shows `--`,
and none of them can stop the clock from building or running.

## Parts

| Part | Notes |
|---|---|
| LCDWiki 2.8" ESP32-32E display, model **E32R28T** (resistive touch) | ESP32-WROOM-32E, 4 MB flash, no PSRAM. ILI9341 320×240 screen, XPT2046 touch. Pin map: http://www.lcdwiki.com/2.8inch_ESP32-32E_Display |
| SHT45 temperature and humidity breakout (optional) | About 10 × 13 mm. It plugs into the board's 4-pin "SPI peripheral" connector; wiring is below. |
| 4 Ω cavity speaker (optional) | Plugs into the board's speaker socket. It is stuck inside the case's back wall, so the vent slots act as its grille. |
| 8 × M3 × 10 socket head cap screws | They thread straight into the printed pilot holes. |
| USB power: a USB-A charger and an A-to-C cable | USB-C chargers and power banks don't power this board (its USB-C port seems to lack the CC resistors). A straight USB-C plug goes in through the opening in the end wall. |
| Filament | PLA works; the v1 clock is black and steel grey PLA. |

## Case

The case files are in `case/`:
- `case/stl/`: the parts, already in print orientation;
- `case/wedge_case.scad`: the OpenSCAD source;
- `case/images/`: renders, including the steel grey and black colourway.

![Case colourways](case/images/wedge_colours_r10.png)

| Part | File | Print |
|---|---|---|
| Body | `wedge_body_r10.stl` | Upside down (flat top on the bed). No supports. |
| Face plate | `wedge_plate_r10.stl` | Face down. No supports. |
| Base | `wedge_base_r10.stl` | Flat. No supports. |
| 4 spacer rings | `wedge_spacer_rings_r6.stl` | Any colour. |

The SCAD's own `spacers` part (r10) gives thread-on collars. Their 2.9 mm hole
proved too tight for a screw, so v1 uses the loose r6 rings instead.

The board dimensions come from the manufacturer's drawing. Measure your board
before printing, and change the SCAD if it differs.

### Assembly

1. Put the board on the face plate's four posts, screen first. Put a spacer ring
   under the head of each of four screws, then screw the board down. The rings stop
   the screws reaching the front of the plate.
2. Plug in the sensor lead and the speaker. Stick the speaker to the inside of the
   body's back wall, behind the vent slots.
3. Tip the plate into the body from below. First push its top edge up into the
   slot behind the top of the frame, then swing the bottom forward into the opening.
4. Put the sensor in the base pocket and lay its lead in the slot in the back wall.
   Fit the base (its groove traps the plate's bottom edge) and fix it with the other
   four screws from below.

USB-C is on the left as you face the clock. A straight plug goes in through the
opening in the end wall.

### Sensor wiring

The SHT45 uses the board's 4-pin "SPI peripheral" connector. That connector has no
power pins, so the firmware powers the sensor from two GPIOs:

| Connector pin | SHT45 |
|---|---|
| IO23 (driven high) | VIN |
| IO19 (driven low) | GND |
| IO18 | SCL |
| IO27 | SDA |

These pins are shared with the microSD slot, so leave the slot empty.

## Firmware

`firmware/bedside-clock.yaml` is the whole firmware. Local copies of the two
fonts are in `firmware/fonts/` (SIL Open Font Licence).

### Set up a clock (required)

1. **ESPHome:** in Home Assistant's ESPHome dashboard (ESPHome 2026.11 or later),
   create a new device and paste `firmware/bedside-clock.yaml` into it. At the top,
   set `name`, `friendly_name`, `timezone` and `use_fahrenheit`.
2. **Secrets:** the config reads these from ESPHome's `secrets.yaml` (ESPHome
   dashboard, top right, Secrets):
   - `wifi_ssid` and `wifi_password`;
   - `api_key`, an API encryption key (the dashboard generates one when you create
     a device);
   - `ota_password`, which can be any text.
3. **Flash** it: the first time over USB from the dashboard, after that wirelessly.
4. **Home Assistant:** add the clock when Home Assistant discovers it. Then, on the
   clock's ESPHome entry, choose *Configure* and tick **Allow the device to perform
   Home Assistant actions**. Without this, the room buttons can't switch anything.

That is all. The clock now shows the time, date, calendar, and its own temperature
and humidity.

### Calibrate the sensor

Every sensor and case reads a little differently. Leave the assembled clock beside
a thermometer you trust for a few hours. Then put the difference in the two
`offset` lines under `sht4x` in the firmware:
- temperature in °C: if the clock reads 1.1 °C low, enter `1.1`;
- humidity in %: if it reads 1.5 % high, enter `-1.5`.

### Optional features

| Feature | How to turn it on | Without it |
|---|---|---|
| **Room controls** (the lights and switches in the clock's room) | Assign the clock to an Area in Home Assistant (device page, Area). Nothing else is needed: the clock asks Home Assistant for that Area's lights and switches, and moving it to another Area changes the page within a few seconds. Tap a button to switch it. Lights that can dim or change colour have a chevron on the right, which opens their own page (brightness, white temperature, colours). | The page explains what is missing. |
| Hide something from the room page | Give that entity the Home Assistant **label** "Hide on clock" (create the label once under Settings > Areas, labels & zones > Labels). Hidden entities are also left out. | Every light and switch in the Area is shown (the first 7). |
| **Weather** (the Exterior half and the Weather page) | Works by itself with `weather.forecast_home`, the weather entity a new Home Assistant creates. To use another, set `weather_entity` to it. | Shows "No Data". |
| **Climate page** (thermostat, portable or window AC) | Nothing: it appears by itself when the clock's Area has a thermostat (the first by name; hide others with the label). It warns if the unit later drops out. The page has a button for each of the unit's modes (Off, Heat, Cool and so on). `climate_step` is an optional default. | No Climate button. |
| **Temperature sensor** | Wire it as above. | Interior shows `--`. |
| **Speaker** | Plug it in. Volume is the third slider on the Device page, and the *Speaker Volume* entity in Home Assistant. It starts at 20 %, and 0 % is silent. Letting go of the slider plays a short sample. Home Assistant can play tunes with the clock's *play_tune* action (RTTTL text). ESPHome downloads the speaker driver from GitHub when it builds, so the build needs internet access. | Silent; the amplifier stays off. |

![Weather pages](docs/images/screen-weather-mockup.png)

![Climate page when the thermostat drops out of Home Assistant, and when it comes back](docs/images/screen-animation.gif)

## Alarms

The clock has 4 alarms. They ring on the clock itself, so they work while Home
Assistant is down; the time then comes from the internet (`time_server`).

- **On the clock:** tap the bell chip at the top left of the clock face. The Alarms
  page lists them: solid means on. Tap a row to turn that alarm on or off, or its
  chevron to edit it. The edit page sets:
  - the hour and minute (minutes in steps of 5);
  - Repeat (Every day, Weekdays, Weekends, Once) and the days;
  - Skip Next.

  **Test** runs the whole sequence at the Speaker Volume, with short times: the
  escalation, snooze and wake-up check each come after 30 s.
- **In Home Assistant:** each alarm is its own device, **Alarm 1** to **Alarm 4**,
  shown as part of the clock. Each has On, Time, Repeat, Mon to Sun, Skip Next, How
  to Stop, Name, Tune and Next Ring, all on one page. The settings they share are on
  a fifth device, **Alarms**: Next Alarm, State, Ringing, Ringing Name, Events,
  Volume (40 to 100 %), Snooze Length, Wake-up Check Delay, Ring the Alarm, and Ring
  from HA: Snooze / Ramp. Last Alarm is under Diagnostic.
- **When it rings:** the volume rises over a minute. After 5 minutes it goes to
  full volume with an urgent tune and the screen flashes.

How you stop an alarm is set per alarm: **How to Stop** in Home Assistant, or
**To Stop** on the clock's edit page.

- **Tap 1 to 4 in order** (the default): pressing **Stop** shows four numbers, which
  you tap in order. Solve them and the alarm is off, apart from a "Still up?" check
  a few minutes later (tap anywhere). If you don't solve them within 30 s, that was
  the one snooze. After the snooze, an unsolved check brings the alarm straight back
  at full volume.
- **Snooze and Stop buttons** (shown on the clock as "Buttons"): the alarm rings
  with two big buttons. **Snooze** is the one snooze. **Stop** ends it straight
  away, with no "Still up?" check.

Home Assistant can't silence an alarm:
- It can pass the "Still up?" check with the action `esphome.<clock>_im_up`.
- It can stop an alarm that has gone on for 30 minutes with
  `esphome.<clock>_stop_alarm`, which is refused before that.
- It can start an alarm with `esphome.<clock>_ring_alarm` (with a `message`) or the
  Ring the Alarm button.

The first two are actions, not buttons, on purpose.

After a restart while an alarm is going, it rings again at once, at full volume.

### Example automations

Check the entity names in Home Assistant. It puts the clock's Area and device name
in front of the sub-device's, as in `sensor.bedroom_bedside_clock_alarms_state`.
The actions are named after the clock (`bedside_clock` here). Trigger on **Alarm
State** rather than only on events, so the automations still work if Home Assistant
was briefly disconnected.

```yaml
# Lights on when an alarm rings
- alias: Bedroom lights with the alarm
  triggers:
    - trigger: state
      entity_id: sensor.bedroom_bedside_clock_alarms_state
      to: ringing
  actions:
    - action: light.turn_on
      target: { entity_id: light.bedroom }
      data: { brightness_pct: 100 }

# A sunrise 10 minutes before the next alarm
- alias: Sunrise before the alarm
  triggers:
    - trigger: template
      value_template: >
        {{ states('sensor.bedroom_bedside_clock_next_alarm') not in ['unknown', 'unavailable', '']
           and now() >= as_datetime(states('sensor.bedroom_bedside_clock_next_alarm')) - timedelta(minutes=10) }}
  actions:
    - action: light.turn_on
      target: { entity_id: light.bedroom }
      data: { brightness_pct: 60, transition: 600 }

# Passing the "Still up?" check: the kitchen light switched on by hand
- alias: I'm up when the kitchen light goes on
  triggers:
    - trigger: state
      entity_id: light.kitchen
      to: "on"
  conditions:
    - condition: state
      entity_id: sensor.bedroom_bedside_clock_alarms_state
      state: [waiting for wake-up check, wake-up check]
  actions:
    - action: esphome.bedside_clock_im_up
```

## Debug output

The `DEBUG OUTPUT` block at the top of the config decides what goes to the log
(USB serial and the ESPHome dashboard's Logs).
- `debug: "true"` logs everything at DEBUG level.
- With `debug: "false"`, only the config version, warnings and errors are logged,
  plus any section switched on by itself:
  - `debug_touch`;
  - `debug_display`;
  - `debug_homeassistant`: commands sent, and changes Home Assistant reports;
  - `debug_history`;
  - `debug_system`: ESPHome internals.

**`debug_touch: "true"`** starts the clock on the touch calibration page and stays
there until a calibration is done. That way a badly calibrated screen never has to
hit a small button. (`debug: "true"` with `debug_touch: "false"` boots normally.)

**Calibrating the touch.** With either debug switch on, the clock draws a red
crosshair where the last touch landed and puts a **Calibrate** chip in the header.
The chip opens the touch calibration page, which asks for one point at a time: the
lit cross in each corner (1 to 4), then Done (5). The calibration is applied only if
every corner and Done land where they should with it; otherwise the page starts
again. It is saved on the clock, and the log prints the values to copy into the
config.

## If something does not work

- **The room page says "No Reply From Home Assistant":** step 4 of the setup (allow
  actions) is missing, or Home Assistant's log shows a template error from the
  ESPHome integration.
- **The room page says "No Area Assigned":** assign the clock to an Area.
- **The log** (ESPHome dashboard, Logs) starts with the config version and a dad
  joke. The version tells you which config the clock is really running.

## Status

v1 is shared as it is: it is the build in daily use, not a product. It needs ESPHome
2026.11 or later. The screen images are mock-ups drawn from the firmware's layout, so
details may differ slightly from a real clock.

## Licence

- Firmware and everything else, unless noted: GNU General Public License v3.0 or
  later (`LICENSE`).
- Case files (`case/`): Creative Commons Attribution-ShareAlike 4.0 (`case/LICENSE`).
- Fonts (`firmware/fonts/`): SIL Open Font License 1.1 (`firmware/fonts/OFL.txt`).
- The speaker driver that ESPHome downloads at build time,
  [esphome-esp32-dac-speaker](https://github.com/hartman8227/esphome-esp32-dac-speaker),
  is GPL-3.0-or-later.
