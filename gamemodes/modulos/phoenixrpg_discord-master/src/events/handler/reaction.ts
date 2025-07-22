import {
    AttachmentBuilder,
    Collection,
    EmbedBuilder,
    Events, Message,
    MessageReaction,
    TextChannel,
    ThreadChannel,
    User
} from 'discord.js';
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
    name: Events = Events.MessageReactionAdd;

    constructor(client: Client, commands: Collection<string, Command>, actions: Collection<string, Action>) {
        this.client = client;
        this.actions = actions;
        this.commands = commands;
    }

    async run(args: any[]): Promise<void> {
        let [reaction, user]: [MessageReaction, User] = args as [MessageReaction, User];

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

        if (reaction.message.channelId == '1137090704284332113' || reaction.message.channelId == '1143898259631394868') {
            reaction.message.reactions.cache.filter(r => r.emoji.id != reaction.emoji.id).forEach(r => {
                r.users.remove(user.id);
            });
        }

        if (reaction.message.channel.isThread() && reaction.emoji.id == '1145203575446851584') {
            let thread = await reaction.message.channel.fetch();

            thread.send({
                content: '** **\n> **<:Aviso:1142719079229165578>   Você tem certeza que deseja fechar essa thread?**\n** **',
            }).then(async m => {
                let members = thread.members.cache.filter(m => m.id != this.client.user?.id);
                await thread.setLocked(true);
                await m.react('1142616170017599529');
                await m.react('1142616168214040599');

                await m.awaitReactions({
                    filter: m => m.users.cache.has(user.id),
                    max: 1,
                    time: 15000,
                }).then(async c => {
                    if (c.first()?.emoji.id == '1142616170017599529') {
                        await m.delete();
                        await reaction.remove()

                        await thread.send({
                            content: '** **\n> **<:Aviso:1142719079229165578>   O thread está sendo fechado...**\n** **'
                        });

                        let text = '';
                        let messages = (await this.fetchAllMessages(thread)).filter(m => m.author.id != this.client.user?.id);

                        if (messages.length > 0) {
                            for (let message of messages.reverse()) {
                                text += new Date(message.createdTimestamp).toLocaleString('pt-BR', {
                                    timeZone: 'America/Sao_Paulo',
                                }) + '    ' + (message.author.discriminator != '0' ? message.author.username + '#' + message.author.discriminator : message.author.username) + ': ' + message.content + '\n';
                            }

                            let attachment = new AttachmentBuilder(Buffer.from(text), {
                                name: thread.name + '.' + Date.now() + '.txt',
                            });

                            await ((await this.client.channels.fetch('1137425260258529393')) as TextChannel).send({
                                content: '> <:Fechar:1145203575446851584>  **  **  **THREAD FECHADO**\n' +
                                    '\n' +
                                    '> <:Coroa:1144068844093182023>  **Criado por:** \n>            `' + thread.name + '`\n' +
                                    '> <:Ban:1144065782406459542>  **Fechado por:** \n>            `' + (user.discriminator != '0' ? user.username + '#' + user.discriminator : user.username) + '`\n' +
                                    '> <:Adicionar:1145201888439050330>  **Participantes:** \n>            `' + members.map(m => m.user?.discriminator != '0' ? m.user?.username + '#' + m.user?.discriminator : m.user.username).join(', ') + '`\n' +
                                    ' ** **',
                                files: [attachment]
                            });

                            await user.send({
                                content: '> <:Fechar:1145203575446851584>  **  **  **THREAD FECHADO**\n' +
                                    '\n' +
                                    '> <:Coroa:1144068844093182023>  **Criado por:** \n>            `' + thread.name + '`\n' +
                                    '> <:Ban:1144065782406459542>  **Fechado por:** \n>            `' + (user.discriminator != '0' ? user.username + '#' + user.discriminator : user.username) + '`\n' +
                                    '> <:Adicionar:1145201888439050330>  **Participantes:** \n>            `' + members.map(m => m.user?.discriminator != '0' ? m.user?.username + '#' + m.user?.discriminator : m.user.username).join(', ') + '`\n' +
                                    ' ** **',
                                files: [attachment]
                            }).catch(() => {});
                        }

                        await thread.delete();
                    } else {
                        await thread.setLocked(false);
                        await reaction.users.remove(user.id);
                        await m.delete();
                    }
                }).catch(async () => {
                    await thread.setLocked(false);
                    await reaction.users.remove(user.id);
                    await m.delete();
                });
            });
        }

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
                });
            } else if (reaction.emoji.id == '1144065782406459542') {
                let embed = EmbedBuilder.from(reaction.message.embeds[0]);

                embed.setFields({
                    name: 'Votos', value: '> **<:Ban:1144065782406459542> ** **  ** **A sugestão foi cancelada pela staff.**\n** **',
                });

                await reaction.message.edit({
                    embeds: [embed]
                });

                await reaction.message.reactions.removeAll();
            } else if (reaction.emoji.id == '1142719082173571092') {
                let embed = EmbedBuilder.from(reaction.message.embeds[0]);

                embed.setFields({
                    name: 'Votos', value: '> **<:Confete:1142719082173571092> ** **  ** **A sugestão foi aceita!**\n** **',
                });

                await reaction.message.edit({
                    embeds: [embed]
                });

                await reaction.message.reactions.removeAll();
            } else {
                await reaction.remove();
            }
        }
    }

    async fetchAllMessages(channel: TextChannel | ThreadChannel) {
        let messages: Message[] = [];

        let message = await channel.messages
            .fetch({limit: 1})
            .then(messagePage => (messagePage.size === 1 ? messagePage.at(0) : null));

        while (message) {
            await channel.messages
                .fetch({limit: 100, before: message.id})
                .then(messagePage => {
                    messagePage.forEach(msg => messages.push(msg));

                    message = 0 < messagePage.size ? messagePage.at(messagePage.size - 1) : null;
                });
        }

        return messages;
    }
}