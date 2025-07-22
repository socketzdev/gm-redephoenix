import {
    ActionRowBuilder,
    ChatInputCommandInteraction, ModalActionRowComponentBuilder,
    ModalBuilder,
    SlashCommandBuilder,
    TextInputBuilder,
    TextInputStyle
} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../index';

export default class _ implements Command {
    client: Client;
    options: SlashCommandBuilder = new SlashCommandBuilder()
        .setName('bug')
        .setDescription('Caso tenha encontrado algum bug, use este comando para reportar');

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: ChatInputCommandInteraction): Promise<any> {
        const modal = new ModalBuilder()
            .setCustomId('bug')
            .setTitle('Bug');

        const code = new TextInputBuilder()
            .setRequired(true)
            .setPlaceholder('Caso precise anexar uma imagens ou vídeos faça upload em algum site e cole o link aqui')
            .setCustomId('text')
            .setMaxLength(1800)
            .setLabel('Descreva o bug:')
            .setStyle(TextInputStyle['Paragraph']);

        modal.addComponents(new ActionRowBuilder<ModalActionRowComponentBuilder>().addComponents(code));

        await interaction.showModal(modal);
    }
}