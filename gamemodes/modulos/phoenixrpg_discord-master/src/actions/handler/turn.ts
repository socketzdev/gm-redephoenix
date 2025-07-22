import {
    ActionRowBuilder,
    BaseInteraction,
    ButtonBuilder,
    ButtonStyle,
    ChannelType,
    GuildMember,
    TextChannel
} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';

export default class _ implements Action {
    client: Client;
    name: string =  'turn';

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (!interaction.isButton())
            return;

        await interaction.deferReply({
            ephemeral: true,
        });

        if (interaction.channel?.isThread()) {
            await (await this.client.channels.fetch('1141126854330302624') as TextChannel).send({
                content: '> <:Notify:1142719091375882281>  **  **  **TURNO FINALIZADO**\n' +
                    '\n' +
                    '> <:Coroa:1144068844093182023>  **Administrator:** \n>            `' + interaction.channel.name + '`\n' +
                    '> <:Etiqueta:1142719086904746014>  **Iniciado às:** \n>            <t:' + Math.floor(interaction.channel.createdTimestamp as number / 1000) + ':f>\n' +
                    '> <:Etiqueta:1142719086904746014>  **Fechado às:** \n>            <t:' + Math.floor(Date.now() / 1000) + ':f>\n' +
                    ' ** **',
            });

            await interaction.channel.delete();

            return;
        }

        let turn = '';
        let hours = new Date().getHours();
        let channel = (interaction.channel as TextChannel);
        let nick = (interaction.member as GuildMember).nickname;

        for (let thread of (interaction.channel as TextChannel).threads.cache.values()) {
            if (thread.name == nick)
                return interaction.editReply({
                    content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                        '> Você já possui um turno! <#' + thread.id + '>',
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
        }

        if (hours >= 8 && hours < 10)
            turn = '8 às 12'
        else if (hours >= 10 && hours < 14)
            turn = '12 às 16'
        else if (hours >= 14 && hours < 18)
            turn = '16 às 20'
        else if (hours >= 18 && hours < 24)
            turn = '20 às 24'

        if (turn == '')
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Não é possível iniciar um turno fora do horário de trabalho!',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        if ((interaction.member as GuildMember).voice.channel?.id != '1141126854330302624')
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa estar na call <#1141126854330302624> para iniciar um turno!',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        let thread = await channel.threads.create({
            name: nick ? nick : interaction.user.username,
            invitable: false,
            type: ChannelType['PrivateThread'],
        });

        const button = new ButtonBuilder()
            .setCustomId('turn')
            .setLabel('Finalizar Turno')
            .setStyle(ButtonStyle.Secondary);

        const row = new ActionRowBuilder<ButtonBuilder>()
            .addComponents(button);

        thread.send({
            components: [ row ],
            content: '<:Notify:1142719091375882281>  ** ** **TURNO**\n' +
                '\n' +
                '> <@' + interaction.user.id + '>, seu turno foi iniciado com horário das `' + turn + '`. Não esqueça de permanecer na chamada <#1141126854330302624>, garantindo assim que você esteja focado apenas no trabalho e não em atividades recreativas. Após a finalização do seu turno, não se esqueça de clicar no botão abaixo!\n ** **'
        });

        interaction.editReply({
            content: '<:Sim:1142616170017599529>  **  **  **SUCESSO**\n' +
                '> Seu turno foi iniciado com sucesso! <#' + thread.id + '>',
        });
    }
}