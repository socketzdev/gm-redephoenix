import {ChatInputCommandInteraction, SlashCommandBuilder} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../index';

export default class _ implements Command {
    client: Client;
    options: SlashCommandBuilder = new SlashCommandBuilder()
        .setName('ping')
        .setDescription('This is a ping');

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: ChatInputCommandInteraction): Promise<any> {
        await interaction.reply({
            content: 'Pong   \\🏓.',
            ephemeral: true,
        });
        
        await new Promise(resolve => {
            setTimeout(resolve, 5000)
        });
        
        await interaction.deleteReply();
    }

}