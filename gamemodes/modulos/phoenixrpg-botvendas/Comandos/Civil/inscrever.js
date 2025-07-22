const Discord = require("discord.js");

module.exports = {
  name: "inscrever",
  description: "Inscrição para youtuber do servidor.",
  type: Discord.ApplicationCommandType.ChatInput,
  options: [
    {
      name: "nick",
      description: "Qual o seu nick no jogo?",
      type: Discord.ApplicationCommandOptionType.String,
      required: true,
    },
    {
      name: "link",
      description: "Link do seu canal.",
      type: Discord.ApplicationCommandOptionType.String,
      required: true,
    },
  ],

  run: async (client, interaction) => {
    const nick = interaction.options.getString('nick');
    const link = interaction.options.getString('link');

    // A resposta inicial, confirmando que o ticket será criado
    await interaction.reply({
      content: `✅ Suas informações foram recebidas! Criando seu ticket de inscrição...`,
      ephemeral: true,
    });

    // Emitir um evento customizado com as informações necessárias
    client.emit("inscricaoCreate", interaction, { nick, link });
  },
};
