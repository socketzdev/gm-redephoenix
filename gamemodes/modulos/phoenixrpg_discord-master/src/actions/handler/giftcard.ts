import {BaseInteraction, GuildMember, TextChannel} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';

export default class _ implements Action {
    client: Client;
    already: string[];
    delay: Map<string, number>;
    name: string =  'giftcard';

    constructor(client: Client) {
        this.already = [];
        this.client = client;
        this.delay = new Map();
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (!interaction.isModalSubmit())
            return;

        await interaction.deferReply({
            ephemeral: true
        });

        if (this.delay.has(interaction.user.id))
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa esperar ' + ((this.delay.get(interaction.user.id) as number) - Date.now() > 60000 ? (Math.floor(((this.delay.get(interaction.user.id) as number) - Date.now()) / 60000) + ' minutos') : (((this.delay.get(interaction.user.id) as number) - Date.now()) / 1000 + ' segundos')) + ' para ativar outro **GIFTCARD**',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        if (interaction.fields.getTextInputValue('text')?.toString() == '')
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa colocar algum codigo de **GIFTCARD**.',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        let giftcard = interaction.fields.getTextInputValue('text')?.toString().replaceAll('-', '').replaceAll(' ', '');

        if (giftcard.length != 16)
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa colocar algum codigo de **GIFTCARD** válido com o modelo da **PlayStore**'
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        if (this.already.includes(giftcard))
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Este **GIFTCARD** já foi utilizado'
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        await ((await this.client.channels.fetch('1137653782700900414')) as TextChannel).send({
            content: '> <:Moeda:1144072105625911367>  **  **  **GIFTCARD**\n' +
                '\n' +
                '> <:Coroa:1144068844093182023>  **User:** \n>            <@' + interaction.user.id + '>\n' +
                '> <:Ban:1144065782406459542>  **Nickname:** \n>            `' + (interaction.member as GuildMember).displayName + '`\n' +
                '> <:Adicionar:1145201888439050330>  **GiftCard:** \n>            `' + giftcard + '`\n' +
                ' ** **\n||<@280456437493137419>||',
        });

        await interaction.editReply({
            content: '<:Aviso:1142719079229165578>   **  **  **AGUARDE**\n' +
                '> Seu **GIFTCARD** foi enviado para análise, aguarde alguns minutos para receber seus KM\'s'
        }).catch(() => {});

        this.already.push(giftcard);
        this.delay.set(interaction.user.id, Date.now() +  5 * 60 * 1000);

        setTimeout(() => {
            this.delay.delete(interaction.user.id);
        }, 5 * 60 * 1000);
    }
}