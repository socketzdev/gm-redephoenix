import {
    BaseInteraction, CategoryChannel,
    ChannelType, GuildMember, PermissionFlagsBits,
    VoiceChannel
} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';

export default class _ implements Action {
    client: Client;
    name: string =  'supportCall';

    constructor(client: Client) {
        this.client = client;
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (!interaction.isButton())
            return;

        await interaction.deferReply({
            ephemeral: true
        });

        if ((interaction.member as GuildMember).voice.channel?.id != '1146180964289093713')
            return interaction.editReply({
                content: 'Você precisa estar na call <#1157588995920908380> para solicitar suporte!',
            }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch()));

        let name = (interaction.member as GuildMember).displayName as string;

        for (let channel of (await interaction.guild?.channels.fetch('1157588154233126932')as CategoryChannel).children.cache.values()) {
            if (channel.type == ChannelType['GuildVoice'] && channel.name == name)
                return interaction.editReply({
                    content: 'Você já possui uma thread! <#' + channel.id + '>',
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch()));
        }

        let channel = await interaction.guild?.channels.create({
            type: ChannelType['GuildVoice'],
            name: name,
            parent: '1157588154233126932',
            reason: 'Support call',
            permissionOverwrites: [
                {
                    id: interaction.guild?.roles.everyone.id as string,
                    deny: [PermissionFlagsBits['ViewChannel']],
                },
                {
                    id: interaction.user.id,
                    allow: [PermissionFlagsBits['ViewChannel'], PermissionFlagsBits['Connect'], PermissionFlagsBits['Speak'], PermissionFlagsBits['Stream'], PermissionFlagsBits['UseVAD']],
                },
                {
                    id: '1145208957187665940',
                    allow: [PermissionFlagsBits['ViewChannel'], PermissionFlagsBits['Connect'], PermissionFlagsBits['Speak'], PermissionFlagsBits['Stream'], PermissionFlagsBits['UseVAD'], PermissionFlagsBits['MoveMembers'], PermissionFlagsBits['MuteMembers'], PermissionFlagsBits['DeafenMembers'], PermissionFlagsBits['PrioritySpeaker']],
                },
            ],
        }) as VoiceChannel;

        await (interaction.member as GuildMember).voice.setChannel(channel).catch(() => {});

        await interaction.editReply({
            content: 'Call criado e você foi movido para lá! <#' + channel.id + '>',
        }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch()));
    }
}