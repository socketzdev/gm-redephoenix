import Discord, {
    ActivityType,
    GatewayIntentBits, GuildMember,
    Options,
    Partials,
    TextChannel,
    ThreadChannel
} from 'discord.js';
import {fatal, info} from '../utils/logger';
import { exit } from 'process';
import fetch from 'node-fetch';

class Client extends Discord.Client {
    presences: any[] = [
        {
            activities: [
                {
                    name: '@mahax',
                    type: ActivityType['Custom'],
                    state: '@mahax',
                }
            ],
            status: 'idle'
        },
        {
            activities: [
                {
                    name: 'Rede Phoenix',
                    type: ActivityType['Custom'],
                    state: 'Rede Phoenix in Development.',
                }
            ],
            status: 'dnd'
        },
        {
            activities: [
                {
                    name: 'Rede Phoenix.',
                    type: ActivityType['Streaming'],
                    url: 'https://youtube.com/@RedePhoenix'
                }
            ],
            status: 'online'
        }
    ]

    constructor() {
        super({
            intents: [
                GatewayIntentBits['Guilds'],
                GatewayIntentBits['GuildMessages'],
                GatewayIntentBits['MessageContent'],
                GatewayIntentBits['GuildMembers'],
                GatewayIntentBits['GuildMessageReactions'],
                GatewayIntentBits['GuildVoiceStates'],
                GatewayIntentBits['GuildPresences'],
            ],
            partials: [
                Partials.Message,
                Partials.Channel,
                Partials.Reaction,
            ],
            makeCache: Options.cacheWithLimits({
                ...Options.DefaultMakeCacheSettings,
            }),
        });

        info('Starting the bot');

        this.login(process.env['TOKEN']).then(async () => {
            info('The bot was started successfully');

            this.guilds.fetch('1371356677885919252').then(guild => {
                if (guild?.available)
                    guild.members.fetch().then(() => {})

                for (let channel of guild?.channels.cache.values()) {
                    if (channel.isTextBased())
                        (channel as TextChannel).messages.fetch().then(() => {})

                    if (channel.isThread())
                        (channel as ThreadChannel).messages.fetch().then(() => {})
                }
            });

            setInterval(async () => {
                try {
                    let data = await(await fetch('https://api.redephoenixrpg.online/players', {
                        method: 'GET',
                        headers: {
                            'Content-Type': 'application/json',
                            'Authorization': 'Bearer bN3Hv1I7eShuYCrDP7eMzV0cpZiVoNe05WAnlwjlFxi4OBHJgQ0jHx14ZKG7qUR7',
                        },
                    })).json();

                    if (data.status != 'success')
                        return console.error(new Error('Failed to fetch players'));

                    let players = data['players'].filter((c: any) => c['discord']);
                    let guild = this.guilds.cache.get('1371356677885919252');

                    for (let player of players) {
                        try {
                            let member = await guild?.members.fetch(player['discord']) as GuildMember;

                            if (member.nickname != player['nick'])
                                await member.setNickname(player['nick']).catch(() => {});

                            if (!member.roles.cache.has('1137086560559448117'))
                                await member.roles.add('1137086560559448117').catch(() => {
                                });

                            if (member.roles.cache.has('1137086560576213085') && player['vip'] != 1) {
                                await member.roles.remove('1137086560576213085').catch(() => {
                                });
                            } else if (!member.roles.cache.has('1137086560576213085') && player['vip'] == 1) {
                                await member.roles.add('1137086560576213085').catch(() => {
                                });
                            }

                            if (member.roles.cache.has('1137086560576213087') && player['vip'] != 2) {
                                await member.roles.remove('1137086560576213087').catch(() => {
                                });
                            } else if (!member.roles.cache.has('1137086560576213087') && player['vip'] == 2) {
                                await member.roles.add('1137086560576213087').catch(() => {
                                });
                            }

                            if (member.roles.cache.has('1137086560576213089') && player['socio'] != 1) {
                                await member.roles.remove('1137086560576213089').catch(() => {
                                });
                            } else if (!member.roles.cache.has('1137086560576213089') && player['socio'] == 1) {
                                await member.roles.add('1137086560576213089').catch(() => {
                                });
                            }

                            if (member.roles.cache.has('1137086560576213091') && player['socio'] != 2) {
                                await member.roles.remove('1137086560576213091').catch(() => {
                                });
                            } else if (!member.roles.cache.has('1137086560576213091') && player['socio'] == 2) {
                                await member.roles.add('1137086560576213091').catch(() => {});
                            }

                            if (member.roles.cache.has('1137086560592994354') && player['socio'] != 3) {
                                await member.roles.remove('1137086560592994354').catch(() => {});
                            } else if (!member.roles.cache.has('1137086560592994354') && player['socio'] == 3) {
                                await member.roles.add('1137086560592994354').catch((e) => {
                                    console.log(e);
                                });
                            }
                        } catch { }
                    }
                } catch (e) {
                    console.error(e);
                    console.error(new Error('Failed to fetch players'));
                }
            }, 900000);

            if (this.presences.length > 0) {
                let next = 0;

                this.user?.setPresence(this.presences[next]);

                next++;

                setInterval(() => {
                    if (next >= this.presences.length)
                        next = 0;

                    this.user?.setPresence(this.presences[next]);

                    next++;
                }, 16000);
            }
        }).catch((e) => {
            console.log(e)
            fatal(new Error('Failed to login'));
            exit(0)
        });
    }

    async await() {
        return new Promise<void>((resolve) => {
            this.once('ready', () => {
                resolve();
            })
        })
    }
}

export { Client };