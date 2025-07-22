import {
    ChatInputCommandInteraction,
    PermissionFlagsBits,
    SlashCommandBuilder, SlashCommandOptionsOnlyBuilder, User
} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../index';

export default class _ implements Command {
    client: Client;
    options: SlashCommandBuilder | SlashCommandOptionsOnlyBuilder = new SlashCommandBuilder()
        .setName('sortear')
        .setDescription('Administrator giveaway send command')
        .setDefaultMemberPermissions(PermissionFlagsBits['Administrator'])
        .addStringOption(option =>
            option
                .setRequired(true)
                .setName('message')
                .setDescription('Message to giveaway')
                .setMaxLength(26)
        )
        .setDMPermission(false);

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: ChatInputCommandInteraction): Promise<any> {
        if (!interaction.options.getString('message', true))
            return interaction.reply({
                content: '> Você não inseriu uma mensagem para o sorteio!',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch()));

        let message = await interaction.channel?.messages.fetch(interaction.options.getString('message', true));

        if (!message)
            return interaction.reply({
                content: '> Mensagem não encontrada!',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch()));

        await interaction.deferReply({
            ephemeral: true
        })

        let users_to_giveaway: string[] = []


        await message.reactions.cache.get('1142719082173571092')?.fetch().then(async (reaction) => {
            let last_id = null;

            for (;;) {
                let users = await reaction.users.fetch({
                    limit: 100,
                    after: last_id ? last_id : undefined
                });


                users.forEach((user: User) => {
                    if (user.bot)
                        return;

                    users_to_giveaway.push(user.id);
                });

                if (users.size < 100)
                    break;

                last_id = users.last()?.id;
            }
        });

        interaction.channel?.send({
            content: '<:Confete:1142719082173571092>     **  **  **SORTEIO**\n' +
                '\n' +
                '> Parabéns, <@' + users_to_giveaway[Math.floor(Math.random() * users_to_giveaway.length)].toString() + '>! Você foi o sorteado vencedor do sorteio entre os **' + users_to_giveaway.length + '** participantes.\n** **',
        }).then(async m => {
            await m.react('1142719082173571092').catch();
        });

        await interaction.deleteReply().catch();
    }

}