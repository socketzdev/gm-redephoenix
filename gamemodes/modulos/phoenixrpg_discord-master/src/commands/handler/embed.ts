import {
    ActionRowBuilder,
    ChatInputCommandInteraction,
    ModalActionRowComponentBuilder,
    ModalBuilder,
    PermissionFlagsBits,
    SlashCommandBuilder, SlashCommandOptionsOnlyBuilder,
    TextInputBuilder,
    TextInputStyle
} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../index';

export default class _ implements Command {
    client: Client;
    options: SlashCommandBuilder | SlashCommandOptionsOnlyBuilder = new SlashCommandBuilder()
        .setName('embed')
        .setDescription('Administrator embed send command')
        .setDefaultMemberPermissions(PermissionFlagsBits['Administrator'])
        .addChannelOption(option =>
            option
                .setRequired(true)
                .setName('channel')
                .setDescription('Channel to send embed')
        )
        .setDMPermission(false);

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: ChatInputCommandInteraction): Promise<any> {
        const modal = new ModalBuilder()
            .setCustomId('embed')
            .setTitle('Embed Message');

        const channel = new TextInputBuilder()
            .setCustomId('channel')
            .setLabel('This is the channel to send the embed')
            .setStyle(TextInputStyle['Short'])
            .setValue(interaction.options.getChannel('channel', true).id.toString());

        const code = new TextInputBuilder()
            .setRequired(true)
            .setCustomId('code')
            .setLabel('Use the code to eval the embed: (\'embed\')')
            .setValue('embed\n' +
                '                .setThumbnail(thumbnail)\n' +
                '                .setDescription(\'This is description\')\n' +
                '                .setColor(\'#ED1515\');')
            .setStyle(TextInputStyle['Paragraph']);

        modal.addComponents(new ActionRowBuilder<ModalActionRowComponentBuilder>().addComponents(channel), new ActionRowBuilder<ModalActionRowComponentBuilder>().addComponents(code));

        await interaction.showModal(modal);
    }
}