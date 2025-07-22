const Discord = require("discord.js");

module.exports = {
  name: "ticket",
  description: "[STG]Abra o painel de tickets.",
  type: Discord.ApplicationCommandType.ChatInput,

  run: async (client, interaction) => {
    let avatar_bot = client.user.displayAvatarURL({ dynamic: true });

    if (!interaction.member.permissions.has(Discord.PermissionFlagsBits.ManageGuild)) {
      return interaction.reply({ content: `Você não possui permissão para utilizar este comando!`, ephemeral: true });
    }

    let embed = new Discord.EmbedBuilder()
      .setColor("#CD5C5C")
      .setTitle("Selecione a categoria de acordo com sua dúvida/suporte:")
      .setDescription(`<:emoji_68:1294832612065415252> **Suporte Servidor** Suporte direto com um Staff do servidor,
relacionado a contas, BUGs, recuperações de conta e demais assuntos.
  
**<:emoji_68:1294832612065415252> Suporte Financeiro**
Suporte com fundadores, referentes à
doações, taxa de desbanimento e demais assuntos financeiros.

<:emoji_68:1294832612065415252> **Suporte Discord** 
Se você tiver alguma dúvida ou problema relacionado ao Discord, como permissões, cargos ou configurações, sinta-se à vontade para abrir um ticket.`)
      .setFooter({
        text: "Starling RPG | Suporte"
      })
      .setThumbnail(avatar_bot);

    let painel = new Discord.ActionRowBuilder().addComponents(
      new Discord.SelectMenuBuilder()
        .setCustomId("painel_ticket")
        .setPlaceholder("Selecione algum suporte!")
        .addOptions(
          {
            label: "Suporte Servidor",
            description: "Suporte relacionado com o servidor.",
            emoji: "🎮",
            value: "opc1"
          },
          {
            label: "Suporte Financeiro",
            description: "Suporte relacionado assuntos financeiros e doações.",
            emoji: "💳",
            value: "opc2"
          },
          {
            label: "Suporte Discord",
            description: "Suporte relacionado com o discord.",
            emoji: "🧰",
            value: "opc3"
          },
        )
    );

    await interaction.reply({ content: `✅ Mensagem enviada!`, ephemeral: true });
    await interaction.channel.send({ embeds: [embed], components: [painel] });
  }
};

// Evento para interações
module.exports.handleInteraction = async (client, interaction) => {
  if (interaction.isStringSelectMenu() && interaction.customId === 'painel_ticket') {
    const selectedOption = interaction.values[0]; // Acessa a opção selecionada

    // Aqui você pode adicionar a lógica para abrir o ticket

    // Desabilita o menu de seleção
    const disabledMenu = new Discord.SelectMenuBuilder()
      .setCustomId("painel_ticket")
      .setPlaceholder("Selecione algum suporte!")
      .setDisabled(true) // Desabilita o menu
      .addOptions(
        {
          label: "Suporte Servidor",
          description: "Suporte relacionado com o servidor.",
          emoji: "🎮",
          value: "opc1"
        },
        {
          label: "Suporte Discord",
          description: "Suporte relacionado assuntos financeiros e doações.",
          emoji: "💳",
          value: "opc2"
        },
        {
          label: "Suporte Discord",
          description: "Suporte relacionado com o discord.",
          emoji: "🧰",
          value: "opc3"
        },
      );

    // Atualiza a mensagem com o menu desabilitado
    await interaction.update({
      components: [new Discord.ActionRowBuilder().addComponents(disabledMenu)]
    });
  }
};
