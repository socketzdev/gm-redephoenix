import {BaseInteraction, EmbedBuilder, TextChannel} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';

export default class _ implements Action {
    client: Client;
    name: string =  'embed';

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (!interaction.isModalSubmit())
            return;

        if (!this.client.channels.cache.has(interaction.fields.getTextInputValue('channel')))
            return interaction.reply({
                content: 'Invalid channel provided to send the embed!',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        let channel = this.client.channels.cache.get(interaction.fields.getTextInputValue('channel')) as TextChannel;
        let embed = new EmbedBuilder();

        try {
            eval(interaction.fields.getTextInputValue('code'));
        } catch (error) {
            return interaction.reply({
                content: 'Invalid code provided to eval the embed!\n\n**Error:**\n```' + error + '```',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
        }

        await channel.send({
            embeds: [embed]
        });

        await interaction.reply({
            content: 'Embed sent successfully! <#' + channel.id + '>',
            ephemeral: true,
        }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
    }
}