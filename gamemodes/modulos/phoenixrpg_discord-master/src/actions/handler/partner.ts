import {
    BaseInteraction,
    ChannelType,
    TextChannel
} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';
import process from 'process';
import fetch, {Response} from 'node-fetch';

export default class _ implements Action {
    client: Client;
    name: string =  'partner';

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (!interaction.isButton())
            return;

        let name = interaction.user.username.toString();

        if (interaction.user.discriminator != '0')
            name += '#' + interaction.user.discriminator.toString();

        await interaction.deferReply({
            ephemeral: true,
        });

        for (let thread of (interaction.channel as TextChannel).threads.cache.values()) {
            if (thread.name == name)
                return interaction.editReply({
                    content: 'Você já possui uma thread! <#' + thread.id + '>',
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch()));
        }

        let res = await fetch('https://api.spectrumrpg.com/connections?id=' + interaction.user.id, {
            method: 'GET',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer bN3Hv1I7eShuYCrDP7eMzV0cpZiVoNe05WAnlwjlFxi4OBHJgQ0jHx14ZKG7qUR7',
            },
        }).then(async (res) => {
            try {
                let data = await (res as Response).json();

                if (data.status != 'success') {
                    return null
                }

                return JSON.parse(data.connections)
            } catch {
                return null;
            }
        }).catch(async () => {
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Ocorreu um erro ao tentar validar sua conta do Spectrum!',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});
        });

        if (!res || res.length == 0 || !(res.constructor.toString().indexOf("Array") > -1))
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa vincular sua conta do **Discord** com a conta do **Spectrum** clicando no botão "`Validar Conta`"!',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});

        let connections = res.filter((c: any) => c.type == 'youtube' && c.visibility == 1);

        if (connections.length == 0)
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa adicionar sua conta do **Youtube** no **Discord** em `Configuração/Conexões` e deixar **Publico**!',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});

        let channel;

        for (let connectionTmp of connections) {
            try {
                let channelTmp = await fetch('https://www.googleapis.com/youtube/v3/channels?part=snippet,statistics&id=' + connectionTmp.id + '&key=' + process.env.YOUTUBE_API_KEY).then(async (res) => await res.json()).catch(() => {});

                if (channelTmp['pageInfo']['totalResults'] < 1)
                    continue;

                if (!channel) {
                    channel = channelTmp['items'][0];
                } else if (parseInt(channel['statistics']['subscriberCount']) < parseInt(channelTmp['items'][0]['statistics']['subscriberCount'])) {
                    channel = channelTmp['items'][0];
                }
            } catch { }
        }

        if (!channel)
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa adicionar sua conta do **Youtube** no **Discord** em `Configuração/Conexões` e deixar **Publico**!',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});

        let thread = await (interaction.channel as TextChannel).threads.create({
            name: name,
            reason: 'Partnership thread',
            type: ChannelType['PrivateThread'],
        });

        await thread.members.add(interaction.user.id).catch(() => {});

        await thread.send({
            content: '<:Topico:1144385140856995990>  **  **  **PARCEIROS**\n' +
                '\n' +
                '> Este thread foi criado com objetivo de esclarecer duvidas sobre os parceiros do Spectrum. Por favor, sinta-se à vontade para compartilhar sua pergunta, e um membro de nossa equipe <@&1152459386564915270> responderá prontamente para lhe fornecer a assistência necessária no menor tempo possível. Se desejar encerrar o tópico, por favor, utilize o botão indicado abaixo.\n' +
                '\n' +
                '> - https://youtube.com/channel/' + channel.id +'\n' +
                '>  - `' + channel['statistics']['viewCount'] + ' Views`\n' +
                '>  - `' + channel['statistics']['subscriberCount'] + ' Inscritos`\n** **',
        }).then(async m => {
            m.react('1145203575446851584').catch(() => {});
        }).catch(() => {});

        await interaction.editReply({
            content: 'Thread criada com sucesso! <#' + thread.id + '>',
        }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
    }
}