# xivwidget

A Discord profile widget application for FFXIV.
Displays various FFXIV stats on your Discord profile:
<img width="453" height="312" alt="image" src="https://github.com/user-attachments/assets/cf1c1c34-00c6-4257-8cf0-9f164a4a0e7b" />

## Use (basic overview)
1. Clone this repo.
2. Rename .env.sample to .env.
3. Add your discord bot token and application ID (this 2 is a requirement).
4. Optionally add your FFLOGS client ID and secret (this is not required).
5. Do `docker compose up -d`
 - This will build the image and start the container.
6. In discord, in any channel or messages, do `/widget setup` and follow the instructions.

For setting up the bot itself to get the bot token and such, I'd recommend you follow the instructions over at https://chloecinders.com/blog/discord-widgets as this gives you indepth information for setting up the bot for getting the widget going. Your JSON file you'll need should look similar to this by the time you're done and you published it:

```json
{
  "data": {
    "dynamic": [
      {
        "type": 1,
        "name": "full_name",
        "value": "Character Name"
      },
      {
        "type": 1,
        "name": "character_title",
        "value": "Character Title"
      },
      {
        "type": 1,
        "name": "world",
        "value": "@World"
      },
      {
        "type": 3,
        "name": "character_icon",
        "value": {
          "url": "<URL to character_icon.png>"
        }
      },
      {
        "type": 1,
        "name": "ach_points",
        "value": "4310 Points"
      },
      {
        "type": 2,
        "name": "minions",
        "value": 62
      },
      {
        "type": 2,
        "name": "mounts",
        "value": 28
      },
      {
        "type": 1,
        "name": "fc",
        "value": "Nhaama's Chosen"
      },
      {
        "type": 1,
        "name": "job",
        "value": "Ninja"
      },
      {
        "type": 1,
        "name": "raids",
        "value": "3/6"
      },
      {
        "type": 1,
        "name": "raid_label",
        "value": "Newb"
      }
    ]
  }
}
```