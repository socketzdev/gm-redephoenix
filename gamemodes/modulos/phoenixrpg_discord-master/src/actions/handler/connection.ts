import {
    ActionRowBuilder,
    BaseInteraction,
    ModalActionRowComponentBuilder,
    ModalBuilder,
    TextChannel,
    TextInputBuilder,
    TextInputStyle
} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';
import fetch from 'node-fetch';

export default class _ implements Action {
    client: Client;
    already: string[];
    name: string =  'connection';

    constructor(client: Client) {
        this.client = client;
        this.already = [];
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (interaction.isButton()) {
            if (this.already.includes(interaction.user.id))
                return interaction.reply({
                    content: 'Você já reportou seu problema de conexão!',
                    ephemeral: true
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

            const modal = new ModalBuilder()
                .setCustomId('connection')
                .setTitle('Problema de Conexão');

            const ip = new TextInputBuilder()
                .setRequired(true)
                .setPlaceholder('255.255.255.255, Utilize o site https://myip.com/')
                .setCustomId('ip')
                .setMaxLength(16)
                .setMinLength(4)
                .setLabel('Seu IP:')
                .setStyle(TextInputStyle['Short']);

            modal.addComponents(new ActionRowBuilder<ModalActionRowComponentBuilder>().addComponents(ip));

            await interaction.showModal(modal);
        } else if (interaction.isModalSubmit()) {
            if (!interaction.fields.getTextInputValue('ip'))
                return interaction.reply({
                    content: 'Você precisa colocar um IP! Utilize o site https://myip.com/ para pegar seu IP.',
                    ephemeral: true
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

            if (interaction.fields.getTextInputValue('ip') === '255.255.255.255' || interaction.fields.getTextInputValue('ip') === '1.1.1.1') {
                return interaction.reply({
                    content: 'Você precisa colocar um IP válido! Utilize o site https://myip.com/ para pegar seu IP.',
                    ephemeral: true
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
            }

            if (!validateIP(interaction.fields.getTextInputValue('ip') as string))
                return interaction.reply({
                    content: 'Você precisa colocar um IP válido! Utilize o site https://myip.com/ para pegar seu IP.',
                    ephemeral: true
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

            if (this.already.includes(interaction.user.id))
                return interaction.reply({
                    content: 'Você já reportou seu problema de conexão!',
                    ephemeral: true
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

            let ip = interaction.fields.getTextInputValue('ip')?.toString();

            try {
                let body = await (await fetch('https://get.geojs.io/v1/ip/geo/' + ip + '.json', {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json',
                    }
                })).json();

                this.already.push(interaction.user.id);

                interaction.reply({
                    content: 'Seu problema de conexão foi reportado obrigado!',
                    ephemeral: true
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

                await (await this.client.channels.fetch('1158174970862637066') as TextChannel).send({
                    content: '<:Topico:1144385140856995990>  **  **  **PROBLEMA DE CONEXÃO**\n' +
                        '\n' +
                        (body['country'] ? '> `País: ' + body['country'] + '`\n' : '') +
                        '> `IP: ' + interaction.fields.getTextInputValue('ip')?.toString() + '` \n' +
                        '> `User: ' + interaction.user.username?.toString() + (interaction.user.discriminator != '0' ? '#' + interaction.user.discriminator?.toString() : '') + '`\n' +
                        '> `ASN: ' + body['organization'] + '`\n' +
                        '> `Time:` <t:' + Math.floor(Date.now() / 1000) + '>\n'
                });
            } catch {
                return interaction.reply({
                    content: 'Ocorreu um erro ao tentar verificar seu IP!',
                    ephemeral: true
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
            }
        }
    }
}

function validateIP(value: string) {
    let ip = value.split('.');

    if (ip.length != 4)
        return false;

    for (let i = 0; i < ip.length; i++) {
        try {
            if (parseInt(ip[i]) > 255)
                return false;
        } catch {
            return false;
        }
    }

    return true;
}