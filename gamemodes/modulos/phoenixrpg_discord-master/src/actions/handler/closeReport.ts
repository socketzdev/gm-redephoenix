import {AttachmentBuilder, BaseInteraction, GuildMember, Message, TextChannel, ThreadChannel} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';

export default class _ implements Action {
    client: Client;
    name: string =  'closeReport';

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (!interaction.isButton())
            return;

        let member = (interaction.member as GuildMember);

        if (!member.roles.cache.has('1145208947607863387'))
            return interaction.reply({
                content: 'Você não possui permissão para fechar uma denuncia!',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        let thread = await interaction.message.channel.fetch() as ThreadChannel;

        await interaction.deferUpdate();

        thread.send({
            content: '** **\n> **<:Aviso:1142719079229165578>   Você tem certeza que deseja fechar essa thread?**\n** **',
        }).then(async m => {
            let members = thread.members.cache.filter(m => m.id != this.client.user?.id);
            await thread.setLocked(true);
            await m.react('1142616170017599529');
            await m.react('1142616168214040599');

            await m.awaitReactions({
                filter: m => m.users.cache.has(interaction.user.id),
                max: 1,
                time: 15000,
            }).then(async c => {
                if (c.first()?.emoji.id == '1142616170017599529') {
                    await m.delete();

                    await thread.send({
                        content: '** **\n> **<:Aviso:1142719079229165578>   O thread está sendo fechado...**\n** **'
                    });

                    let text = '';
                    let messages = await this.fetchAllMessages(thread);

                    if (messages.length > 0) {
                        for (let message of messages.reverse()) {
                            text += new Date(message.createdTimestamp).toLocaleString('pt-BR', {
                                timeZone: 'America/Sao_Paulo',
                            }) + '    ' + (message.author.discriminator != '0' ? message.author.username + '#' + message.author.discriminator : message.author.username) + ': ' + message.content + '\n';
                        }

                        let attachment = new AttachmentBuilder(Buffer.from(text), {
                            name: thread.name + '.' + Date.now() + '.txt',
                        });

                        await ((await this.client.channels.fetch('1159173093332361388')) as TextChannel).send({
                            content: '> <:Fechar:1145203575446851584>  **  **  **DENUNCIA FECHADO**\n' +
                                '\n' +
                                '> <:Coroa:1144068844093182023>  **Criado por:** \n>            `' + thread.name + '`\n' +
                                '> <:Ban:1144065782406459542>  **Fechado por:** \n>            `' + (interaction.user.discriminator != '0' ? interaction.user.username + '#' + interaction.user.discriminator : interaction.user.username) + '`\n' +
                                '> <:Adicionar:1145201888439050330>  **Participantes:** \n>            `' + members.map(m => m.user?.discriminator != '0' ? m.user?.username + '#' + m.user?.discriminator : m.user.username).join(', ') + '`\n' +
                                ' ** **',
                            files: [attachment]
                        });

                        await interaction.user.send({
                            content: '> <:Fechar:1145203575446851584>  **  **  **DENUNCIA FECHADO**\n' +
                                '\n' +
                                '> <:Coroa:1144068844093182023>  **Criado por:** \n>            `' + thread.name + '`\n' +
                                '> <:Ban:1144065782406459542>  **Fechado por:** \n>            `' + (interaction.user.discriminator != '0' ? interaction.user.username + '#' + interaction.user.discriminator : interaction.user.username) + '`\n' +
                                '> <:Adicionar:1145201888439050330>  **Participantes:** \n>            `' + members.map(m => m.user?.discriminator != '0' ? m.user?.username + '#' + m.user?.discriminator : m.user.username).join(', ') + '`\n' +
                                ' ** **',
                            files: [attachment]
                        }).catch(() => {});
                    }

                    await thread.delete();
                } else {
                    await thread.setLocked(false);
                    await m.delete();
                }
            }).catch(async () => {
                await thread.setLocked(false);
                await m.delete();
            });
        });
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