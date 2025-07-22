const Discord = require("discord.js");

module.exports = {
  name: "sugerir", // Nome do comando
  description: "Faça uma sugestão para o servidor.", // Descrição do comando
  type: Discord.ApplicationCommandType.ChatInput,

  run: async (client, interaction) => {
    // Criação do modal
    const modal = new Discord.ModalBuilder()
      .setCustomId('sugestao_modal')
      .setTitle('Faça sua sugestão!')
      .addComponents(
        new Discord.ActionRowBuilder().addComponents(
          new Discord.TextInputBuilder()
            .setCustomId('titulo_input')
            .setLabel('Título da sugestão:')
            .setStyle(Discord.TextInputStyle.Short) // Define o estilo como curto
            .setRequired(true)
        ),
        new Discord.ActionRowBuilder().addComponents(
          new Discord.TextInputBuilder()
            .setCustomId('descricao_input')
            .setLabel('Descrição da sugestão:')
            .setStyle(Discord.TextInputStyle.Paragraph) // Define o estilo como parágrafo
            .setRequired(true)
        ),
        new Discord.ActionRowBuilder().addComponents(
          new Discord.TextInputBuilder()
            .setCustomId('imagem_input')
            .setLabel('Imagem ou vídeo (URL opcional):')
            .setStyle(Discord.TextInputStyle.Short) // Define o estilo como curto
            .setRequired(false)
        )
      );

    // Exibe o modal para o usuário
    await interaction.showModal(modal);
  },
};
