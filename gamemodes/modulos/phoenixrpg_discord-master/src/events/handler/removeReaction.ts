import {Collection, EmbedBuilder, Events, MessageReaction, User} from 'discord.js';
import {Client} from '../../structures/client';
import {fatal} from '../../utils/logger';
import {Command} from '../../commands';
import {Action} from '../../actions';
import {Event} from '../index';
import process from 'process';

export default class _ implements Event {
    client: Client;
    actions: Collection<string, Action>;
    commands: Collection<string, Command>;
    name: Events = Events.MessageReactionRemove;

    constructor(client: Client, commands: Collection<string, Command>, actions: Collection<string, Action>) {
        this.client = client;
        this.actions = actions;
        this.commands = commands;
    }

    async run(args: any[]): Promise<void> {
        let [ reaction, user ]: [ MessageReaction, User ] = args as [ MessageReaction, User ];

        if (reaction.partial)
            try {
                await reaction.fetch();
            } catch {
                fatal('Not found message reaction');
                return;
            }

        if (reaction.message.guildId != process.env.GUILD_ID)
            return;

        if (user.id == this.client.user?.id)
            return;


        if (reaction.message.channelId == '1143898259631394868' && reaction.message.embeds.length > 0) {
            if (reaction.emoji.id == '1142616170017599529' || reaction.emoji.id == '1142616168214040599') {
                let embed = EmbedBuilder.from(reaction.message.embeds[0]);

                embed.setFields({
                    name: 'Votos', value: '> <:Sim:1142616170017599529>  `' +
                        ((await reaction.message.reactions.cache.get('1142616170017599529')?.fetch())?.count as number - 1) +
                        '`  __**SIM**__\n> <:Nao:1142616168214040599>  `' +
                        ((await reaction.message.reactions.cache.get('1142616168214040599')?.fetch())?.count as number - 1) +
                        '`  __**NÃO**__',
                });

                await reaction.message.edit({
                    embeds: [embed]
                }).catch(() => {});
            }
        }
    }
}