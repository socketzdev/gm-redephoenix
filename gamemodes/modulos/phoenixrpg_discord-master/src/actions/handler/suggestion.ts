import {BaseInteraction, EmbedBuilder, TextChannel} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';

export default class _ implements Action {
    client: Client;
    delay: Map<string, number>;
    name: string =  'suggestion';

    constructor(client: Client) {
        this.client = client;
        this.delay = new Map();
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (!interaction.isModalSubmit())
            return;

        interaction.deferReply({
            ephemeral: true
        });

        if (this.delay.has(interaction.user.id))
            return await interaction.editReply({
                content: 'Você precisa esperar ' + ((this.delay.get(interaction.user.id) as number) - Date.now() > 60000 ? (Math.floor(((this.delay.get(interaction.user.id) as number) - Date.now()) / 60000) + ' minutos') : (((this.delay.get(interaction.user.id) as number) - Date.now()) / 1000 + ' segundos')) + ' para enviar outra sugestão',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        if (interaction.fields.getTextInputValue('text')?.toString() == '')
            return interaction.editReply({
                content: 'Você precisa enviar uma sugestão!',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});

        let embed = new EmbedBuilder()
            .setAuthor({
                name: 'Sugestão de ' + interaction.user.username,
                iconURL: interaction.user.avatarURL({ forceStatic: false, size: 2048 }) as string
            })
            .setThumbnail(interaction.guild?.iconURL({ extension: 'gif', forceStatic: false }) as string)
            .setColor('#ED1515')
            .setTimestamp()
            .setFooter({
                iconURL: interaction.guild?.iconURL({ extension: 'gif', forceStatic: false }) as string,
                text: 'Sugestão enviada '
            })
            .setDescription('```' + interaction.fields.getTextInputValue('text')?.toString() as string + '```')
            .addFields({
                name: 'Votos', value: '> <:Sim:1142616170017599529>  `0`  __**SIM**__\n> <:Nao:1142616168214040599>  `0`  __**NÃO**__',
            })

        await (this.client.channels.cache.get('1143898259631394868') as TextChannel).send({
            embeds: [
                embed
            ]
        }).then(m => {
            m.react('1142616170017599529');
            m.react('1142616168214040599');
        });

        this.delay.set(interaction.user.id, Date.now() +  5 * 60 * 1000);

        setTimeout(() => {
            this.delay.delete(interaction.user.id);
        }, 5 * 60 * 1000);

        await interaction.editReply({
            content: 'Sua sugestão foi enviada com sucesso!',
        }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
    }
}