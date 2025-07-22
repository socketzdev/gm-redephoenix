import {
    ChatInputCommandInteraction,
    PermissionFlagsBits,
    SlashCommandBuilder, SlashCommandOptionsOnlyBuilder, TextChannel,
} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../index';

export default class _ implements Command {
    client: Client;
    options: SlashCommandBuilder | SlashCommandOptionsOnlyBuilder = new SlashCommandBuilder()
        .setName('clear')
        .setDescription('Administrator clear command')
        .setDefaultMemberPermissions(PermissionFlagsBits['Administrator'])
        .addNumberOption(option =>
            option
                .setRequired(true)
                .setName('amount')
                .setDescription('Amount of messages to clear')
        )
        .setDMPermission(false);

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: ChatInputCommandInteraction): Promise<any> {
        if (!interaction.options.getNumber('amount', true))
            return interaction.reply({
                content: '> Você não inseriu uma quantidade de mensagens para limpar!',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch()));

        await interaction.deferReply({
            ephemeral: true
        });

        let remaining = interaction.options.getNumber('amount', true);

        function deleteMessages(channel: TextChannel, remaining: number) {
            if (remaining <= 0) return;
            channel.bulkDelete(remaining > 100 ? 100 : remaining, true).then(() => {
                deleteMessages(channel, remaining - 100);
            });
        }

        deleteMessages(interaction.channel as TextChannel, remaining);

        await interaction.editReply({
            content: '> ' + interaction.options.getNumber('amount', true) + ' mensagens foram limpas com sucesso!',
        }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch()));
    }
}