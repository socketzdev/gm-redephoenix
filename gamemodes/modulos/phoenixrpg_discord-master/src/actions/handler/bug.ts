import {BaseInteraction, EmbedBuilder, TextChannel} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';

export default class _ implements Action {
    client: Client;
    name: string =  'bug';

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (!interaction.isModalSubmit())
            return;

        let embed = new EmbedBuilder()
            .setFooter({
                text: 'Bug de ' + interaction.user.username,
                iconURL: interaction.user.avatarURL({ forceStatic: false, size: 2048 }) as string
            })
            .setColor('#ED1515')
            .setTimestamp()
            .setDescription('```' + interaction.fields.getTextInputValue('text')?.toString() as string + '```\n** **')

        await (await this.client.channels.fetch('1137426143465713707') as TextChannel).send({
            embeds: [
                embed
            ]
        }).catch(() => {});

        await interaction.reply({
            content: 'Seu bug foi reportado obrigado!',
            ephemeral: true
        }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
    }
}