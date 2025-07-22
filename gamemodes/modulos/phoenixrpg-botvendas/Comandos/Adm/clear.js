const Discord = require("discord.js");

module.exports = {
  name: "clear", // Nome do comando
  description: "[MOD] Limpar mensagens em um canal.", // Descrição do comando
  type: Discord.ApplicationCommandType.ChatInput,
  options: [
    {
      name: "quantidade",
      description: "Número de mensagens para limpar (1-300).",
      type: Discord.ApplicationCommandOptionType.Integer,
      required: true,
    },
  ],

  run: async (client, interaction) => {
    // IDs dos cargos que têm permissão para usar o comando
    const allowedRoles = ["1289962723731443837", "1313843324087435317"]; // Substitua pelos IDs dos cargos permitidos

    // Verifica se o usuário tem algum dos cargos permitidos ou um superior
    const memberRoles = interaction.member.roles.cache;
    const hasPermission = memberRoles.some(
      (role) =>
        allowedRoles.includes(role.id) ||
        interaction.guild.roles.cache.get(role.id).comparePositionTo(interaction.guild.roles.cache.get(allowedRoles[0])) > 0
    );

    if (!hasPermission) {
      return interaction.reply({
        content: "🚫 Você não possui permissão para usar este comando.",
        ephemeral: true,
      });
    }

    const quantidade = interaction.options.getInteger("quantidade");

    if (quantidade < 1 || quantidade > 300) {
      return interaction.reply({
        content: "❌ Por favor, insira um número entre 1 e 300.",
        ephemeral: true,
      });
    }

    try {
      // Fetching messages
      const fetchedMessages = await interaction.channel.messages.fetch({ limit: quantidade });

      // Deleting messages
      await interaction.channel.bulkDelete(fetchedMessages, true);

      const successEmbed = new Discord.EmbedBuilder()
        .setTitle("✅ - Limpeza Concluída")
        .setColor("Green")
        .setDescription(`Foram apagadas com sucesso **${fetchedMessages.size} mensagens** deste canal.`)
        .setTimestamp();

      interaction.reply({ embeds: [successEmbed] });
    } catch (error) {
      const errorEmbed = new Discord.EmbedBuilder()
        .setTitle("🚫 - Erro na Limpeza")
        .setColor("Red")
        .setDescription(
          "Houve um erro ao tentar limpar as mensagens. Isso pode ocorrer se as mensagens forem muito antigas ou se o bot não tiver permissão suficiente."
        )
        .setTimestamp();

      interaction.reply({ embeds: [errorEmbed], ephemeral: true });
    }
  },
};
