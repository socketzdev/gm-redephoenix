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
        .setName('sugestao')
        .setDescription('Envia uma sugestão para o servidor');

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: ChatInputCommandInteraction): Promise<any> {
            const modal = new ModalBuilder()
                .setCustomId('suggestion')
                .setTitle('Sugestão');

            const code = new TextInputBuilder()
                .setRequired(true)
                .setCustomId('text')
                .setMaxLength(1800)
                .setLabel('Sua sugestão para melhorar o servidor:')
                .setStyle(TextInputStyle['Paragraph']);

            modal.addComponents(new ActionRowBuilder<ModalActionRowComponentBuilder>().addComponents(code));

            await interaction.showModal(modal);
    }
}