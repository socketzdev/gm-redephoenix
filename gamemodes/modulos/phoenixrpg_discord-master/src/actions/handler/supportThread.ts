import {
    BaseInteraction,
    ChannelType, GuildMember,
    TextChannel
} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';

export default class _ implements Action {
    client: Client;
    name: string =  'supportThread';

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (!interaction.isButton())
            return;

        await interaction.deferReply({
            ephemeral: true
        });

        let name = (interaction.member as GuildMember).nickname as string;

        for (let thread of (interaction.channel as TextChannel).threads.cache.values()) {
            if (thread.name == name)
                return interaction.editReply({
                    content: 'Você já possui uma thread! <#' + thread.id + '>',
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
        }

        let thread = await (interaction.channel as TextChannel).threads.create({
            name: name,
            reason: 'Partnership thread',
            type: ChannelType['PrivateThread'],
        });

        await thread.members.add(interaction.user.id).catch(() => {});

        await thread.send({
            content: '<:Topico:1144385140856995990>  **  **  **THREAD**\n' +
                '\n' +
                '> Este thread foi criado com o propósito de auxiliá-lo a esclarecer qualquer dúvida que possa ter. Por favor, sinta-se à vontade para compartilhar sua pergunta, e um membro de nossa equipe <@&1145208957187665940> responderá prontamente para lhe fornecer a assistência necessária no menor tempo possível. É importante ressaltar que todas as interações neste tópico serão registradas e comunicadas a todos os participantes relevantes. Se desejar encerrar o tópico, por favor, utilize o botão indicado abaixo.\n ** **',
        }).then(async m => {
            m.react('1145203575446851584').catch(() => {});
        }).catch(() => {});

        await interaction.editReply({
            content: 'Thread criada com sucesso! <#' + thread.id + '>',
        }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
    }
}