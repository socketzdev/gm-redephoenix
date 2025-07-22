import {
    ActionRowBuilder, ButtonBuilder, ButtonStyle,
    ChatInputCommandInteraction, GuildMemberRoleManager,
    SlashCommandBuilder, SlashCommandOptionsOnlyBuilder, TextChannel,
} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../index';
import fetch, {Response} from "node-fetch";
import process from "process";

export default class _ implements Command {
    client: Client;
    already: string[];
    delay: Map<string, number>;
    options: SlashCommandBuilder | SlashCommandOptionsOnlyBuilder = new SlashCommandBuilder()
        .setName('anunciar')
        .setDescription('Caso seja um de nossos parceiros, use este comando para anunciar')
        .addStringOption(option =>
            option
                .setRequired(true)
                .setName('link')
                .setDescription('Link do anúncio pelo youtube')
        )
        .setDMPermission(false);


    constructor(client: Client) {
        this.already = [];
        this.client = client;
        this.delay = new Map();
    }

    async run(interaction: ChatInputCommandInteraction): Promise<any> {
        let input = interaction.options.getString('link', true);

        if (!input)
            return interaction.reply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa inserir um link válido do YouTube para realizar o anúncio.\n** **',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});

        if (!(interaction.member?.roles as GuildMemberRoleManager).cache.has('1146307320905748500'))
            return interaction.reply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Apenas os YouTubers podem enviar anúncios em nosso servidor. Se você tiver interesse, por favor, vá até <#1137091238466699315>.\n** **',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});

        if (this.delay.has(interaction.user.id) && this.delay.get(interaction.user.id) as number > Date.now())
            return interaction.reply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você acabou de enviar um anúncio; por favor, aguarde 5 minutos antes de enviar outro.\n** **',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});
        else if (this.delay.has(interaction.user.id))
            this.delay.delete(interaction.user.id);

        let link = input.match(/(?:youtu\.be\/|youtube\.com(?:\/embed\/|\/v\/|\/watch\?v=|\/user\/\S+|\/ytscreeningroom\?v=))([\w\-]{10,12})\b/);

        if (!link || link.length < 1)
            return interaction.reply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa inserir um link válido do YouTube para realizar o anúncio.\n** **',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});

        if (this.already.includes(link[1]))
            return interaction.reply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você já realizou o anúncio deste vídeo, portanto, ele não pode ser repetidamente enviado.\n** **',
                ephemeral: true
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});

        await interaction.deferReply({
            ephemeral: true
        });

        try {
            let video = await fetch('https://www.googleapis.com/youtube/v3/videos?part=snippet,statistics&id=' + link[1] + '&key=' + process.env.YOUTUBE_API_KEY).then(res => res.json())

            if (!video['items'] || video['items'].length < 1)
                return interaction.editReply({
                    content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                        '> Você precisa inserir um link válido do YouTube para realizar o anúncio.\n** **',
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});

            let data = video['items'][0];

            if (data['snippet']['liveBroadcastContent'] != 'live' && (Date.now() - new Date(data['snippet']['publishedAt']).getTime()) > 24 * 60 * 60 * 1000)
                return interaction.editReply({
                    content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                        '> Este vídeo foi publicado há mais de 24 horas, tornando-o demasiado antigo para ser anunciado.\n** **',
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});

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
                        '> Houve um erro interno em nossos servidores. Por favor, entre em contato com um administrador para solucionar o problema.\n** **',
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});
            });

            const verificar = new ButtonBuilder()
                .setURL('https://discord.com/api/oauth2/authorize?client_id=1137659245492453416&redirect_uri=https%3A%2F%2Fapi.spectrumrpg.com%2Fsync&response_type=code&scope=identify%20email%20connections')
                .setLabel('Validar conta')
                .setStyle(ButtonStyle['Link']);

            const row = new ActionRowBuilder<ButtonBuilder>()
                .addComponents(verificar);

            if (!res || res.length == 0 || !(res.constructor.toString().indexOf("Array") > -1))
                return interaction.editReply({
                    components: [ row ],
                    content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                        '> Você precisa vincular sua conta do **Discord** com a conta do **Spectrum** clicando no botão "`Validar Conta`"!\n** **',
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 30000)).then(() => interaction.deleteReply().catch())).catch(() => {});

            if (res.filter((c: any) => c['type'] == 'youtube' && c['name'] == data['snippet']['channelTitle']).length < 1)
                return interaction.editReply({
                    components: [ row ],
                    content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                        '> Você apenas pode anunciar apenas um video de um canal vinculado ao seu **Discord**! Caso o canal seja seu vincule ao seu **Discord** e clique no botão "`Validar Conta`" abaixo.\n** **',
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 30000)).then(() => interaction.deleteReply().catch())).catch(() => {});

            if (data['snippet']['liveBroadcastContent'] == 'live') {
                await (await this.client.channels.fetch('1147257278513287259') as TextChannel).send({
                    content: '<:Confete:1142719082173571092>  **  **  **EM LIVE**\n' +
                        '\n' +
                        '> Atualmente, o nosso querido youtuber, o talentoso `' + data['snippet']['channelTitle'] + '`, encontra-se em uma emocionante transmissão ao vivo no **YouTube**. Que tal nos juntarmos a essa experiência única e prestigiarmos o seu incrível trabalho?\n' +
                        '\n' +
                        '<:Link:1142685686042984480>   **  **  **INFORMAÇÕES**\n' +
                        '\n' +
                        '> `IP:` ip.spectrumrpg.com\n' +
                        '> `Link:` [' + data['snippet']['title'].replaceAll(/\p{Emoji}/gu, '') + '](https://youtu.be/' + data['id'] + ')\n** **',
                    embeds: [ ]
                }).then(m => {
                  m.suppressEmbeds(true).catch(() => {});

                  if (m.crosspostable)
                      m.crosspost().catch(() => {});
                }).catch(() => {});
            } else {
                await (await this.client.channels.fetch('1147257278513287259') as TextChannel).send({
                    content: '<:YouTube:1142719096094457866>   **  **  **NOVO VIDEO**\n' +
                        '\n' +
                        '> Fique atento, pois um dos nossos talentosos YouTubers, o `' + data['snippet']['channelTitle'] + '`, acaba de lançar um vídeo novinho em folha em nosso servidor. Que tal dar uma passadinha por lá e demonstrar seu apoio com um curtida? Sua interação é valiosa para nós e para o `' + data['snippet']['channelTitle'] + '`, contribuindo para o sucesso contínuo de nosso servidor!\n' +
                        '\n' +
                        '<:Link:1142685686042984480>   **  **  **INFORMAÇÕES**\n' +
                        '\n' +
                        '> `IP:` ip.spectrumrpg.com\n' +
                        '> `Link:` [' + data['snippet']['title'] + '](https://youtu.be/' + data['id'] + ')\n** **',
                    embeds: [ ]
                }).then(m => {
                    m.suppressEmbeds(true).catch(() => {});

                    if (m.crosspostable)
                        m.crosspost().catch(() => {});
                }).catch(() => {});
            }

            await (await this.client.channels.fetch('1147257278513287259') as TextChannel).send({
                content: '<@&1137086560370692198>',
            }).then(async m => {
                setTimeout(() => {
                    m.delete().catch(() => {});
                }, 500);
            }).catch(() => {});

            this.already.push(link[1]);
            this.delay.set(interaction.user.id, Date.now() +  5 * 60 * 1000);

            await interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **SUCESSO**\n' +
                    '> O comando foi executado com total êxito!\n** **',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});
        } catch {
            return interaction.editReply({
                content: '<:Aviso:1142719079229165578>   **  **  **ERRO**\n' +
                    '> Você precisa inserir um link válido do YouTube para realizar o anúncio.\n** **',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch())).catch(() => {});
        }
    }
}