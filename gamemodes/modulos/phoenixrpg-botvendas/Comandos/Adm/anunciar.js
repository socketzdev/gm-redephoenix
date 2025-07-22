const { ModalBuilder, TextInputBuilder, TextInputStyle, ActionRowBuilder, EmbedBuilder, ApplicationCommandOptionType, PermissionFlagsBits, ChannelType } = require('discord.js');

module.exports = {
  name: 'anunciar',
  description: '[STG] Anuncie algo em uma embed com modal.',
  type: 1, // ChatInput
  options: [
    {
      name: 'título',
      description: 'Escreva o título do anúncio.',
      type: ApplicationCommandOptionType.String,
      required: true,
    },
    {
      name: 'chat',
      description: 'Mencione o canal onde o anúncio será enviado.',
      type: ApplicationCommandOptionType.Channel,
      required: true,
    },
    {
      name: 'imagem',
      description: 'URL da imagem a ser exibida na embed (opcional).',
      type: ApplicationCommandOptionType.String,
      required: false, // Não é obrigatório
    },
  ],

  run: async (client, interaction) => {
    if (!interaction.member.permissions.has(PermissionFlagsBits.ManageGuild)) {
      return interaction.reply({ content: 'Você não possui permissão para utilizar este comando.', ephemeral: true });
    }

    const titulo = interaction.options.getString('título');
    const chat = interaction.options.getChannel('chat');
    const imageUrl = interaction.options.getString('imagem'); // Obtém a URL da imagem, se fornecida

    // Verificar se o canal é de texto, anúncio ou tópico
    if (![ChannelType.GuildText, ChannelType.GuildAnnouncement, ChannelType.PublicThread, ChannelType.PrivateThread].includes(chat.type)) {
      return interaction.reply({ content: '❌ Este canal não é válido para enviar o anúncio.', ephemeral: true });
    }

    // Criar modal para pegar a descrição
    const modal = new ModalBuilder()
      .setCustomId(`descricao_modal_${interaction.id}`) // Usar um ID único para cada interação
      .setTitle('Descrição do Anúncio');

    const descricaoInput = new TextInputBuilder()
      .setCustomId('descricao_input')
      .setLabel('Escreva a descrição do anúncio:')
      .setStyle(TextInputStyle.Paragraph)
      .setRequired(true);

    const row = new ActionRowBuilder().addComponents(descricaoInput);
    modal.addComponents(row);

    // Armazenar dados temporários em client.interactions
    client.interactions = client.interactions || new Map();
    client.interactions.set(interaction.id, { titulo, chat, imageUrl }); // Adiciona a imagem

    await interaction.showModal(modal);
  },
};
