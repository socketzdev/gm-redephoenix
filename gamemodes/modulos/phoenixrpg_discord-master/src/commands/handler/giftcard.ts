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
        .setName('giftcard')
        .setDescription('Comprar km\'s apartir de GIFTCARD\'s da PlayStore');

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: ChatInputCommandInteraction): Promise<any> {
        const modal = new ModalBuilder()
            .setCustomId('giftcard')
            .setTitle('Ativação por GiftCard');

        const code = new TextInputBuilder()
            .setRequired(true)
            .setCustomId('text')
            .setMaxLength(24)
            .setMinLength(16)
            .setLabel('GIFTCARD da PlayStore: ')
            .setStyle(TextInputStyle['Short']);

        modal.addComponents(new ActionRowBuilder<ModalActionRowComponentBuilder>().addComponents(code));

        await interaction.showModal(modal);
    }
}