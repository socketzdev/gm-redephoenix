import {
    ActionRowBuilder,
    BaseInteraction,
    GuildMember, GuildMemberRoleManager, ModalActionRowComponentBuilder,
    ModalBuilder,
    TextInputBuilder,
    TextInputStyle
} from 'discord.js';
import {Client} from '../../structures/client';
import {Action } from '../index';
import fetch from 'node-fetch';

export default class _ implements Action {
    client: Client;
    delay: Map<string, number>;
    name: string =  'vinculate';

    constructor(client: Client) {
        this.client = client;
        this.delay = new Map();
    }

    async run(interaction: BaseInteraction): Promise<any> {
        if (interaction.isButton()) {
            try {
                let body = await (await fetch('https://api.spectrumrpg.com/player', {
                    method: 'POST',
                    body: JSON.stringify({
                        data: interaction.user.id,
                    }),
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer bN3Hv1I7eShuYCrDP7eMzV0cpZiVoNe05WAnlwjlFxi4OBHJgQ0jHx14ZKG7qUR7',
                    },
                })).json();

                if (body.status == 'success' && body['discord'] == interaction.user.id) {
                    (interaction.member as GuildMember).setNickname(body['nick']).catch(() => {});

                    (interaction.member?.roles as GuildMemberRoleManager).add('1137086560559448117').catch(() => {});

                    return interaction.reply({
                        content: 'Você já possui uma conta vinculada!',
                        ephemeral: true
                    }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
                }

                const modal = new ModalBuilder()
                    .setCustomId('vinculate')
                    .setTitle('Vincular');

                const code = new TextInputBuilder()
                    .setRequired(true)
                    .setCustomId('text')
                    .setMaxLength(6)
                    .setLabel('Codigo:')
                    .setStyle(TextInputStyle['Short']);

                modal.addComponents(new ActionRowBuilder<ModalActionRowComponentBuilder>().addComponents(code));

                await interaction.showModal(modal);
            } catch(e) {
                await interaction.reply({
                    content: 'Ocorreu um erro ao tentar verificar sua conta do Spectrum!',
                    ephemeral: true
                });
            }
        } else if (interaction.isModalSubmit()) {
            if (!interaction.fields.getTextInputValue('text')) {
                return interaction.reply({
                    content: 'Você precisa colocar um codigo!',
                    ephemeral: true
                }).then(async () => await new Promise((resolve) => setTimeout(resolve, 15000)).then(() => interaction.deleteReply().catch(() => {}))).catch(() => {});
            }

            await interaction.deferReply({
                ephemeral: true
            });

            try {
                let body = await fetch('https://api.spectrumrpg.com/check', {
                    method: 'POST',
                    body: JSON.stringify({
                        id: interaction.user.id,
                        code: interaction.fields.getTextInputValue('text')?.toString(),
                    }),
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer bN3Hv1I7eShuYCrDP7eMzV0cpZiVoNe05WAnlwjlFxi4OBHJgQ0jHx14ZKG7qUR7',
                    },
                });

                let n: any = await body.json();

                if (n.status == 'success') {
                    interaction.editReply({
                        content: 'Codigo vinculado com sucesso!',
                    });

                    (interaction.member as GuildMember).setNickname(n['nick']).catch(() => {});

                    (interaction.member?.roles as GuildMemberRoleManager).add('1137086560559448117').catch(() => {});
                } else {
                    interaction.editReply({
                        content: 'Este codigo não existe!',
                    })
                }
            } catch(e) {
                console.log(e);
                return interaction.editReply({
                    content: 'Ocorreu um erro ao verificar o codigo!',
                })
            }
        }
    }
}