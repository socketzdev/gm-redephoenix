const Discord = require("discord.js");

module.exports = {
  name: "iniciarturno",
  description: "[MOD] Inicie seu turno administrativo.",
  type: Discord.ApplicationCommandType.ChatInput,

  run: async (client, interaction) => {

    // IDs dos cargos permitidos
    const role1Id = "1313843324087435317"; // #Staff
    const role2Id = "1289962723731443837"; // #Discord

    // IDs de cargos adicionais permitidos
    const allowedRoles = [
      // Substitua por IDs dos cargos que devem ter acesso
      "1260674628188242012", // Fundador
      "1260674629341548546", //Dono
      "1260674631669383178", //Diretor
      "1313843324087435317", //#Staff
      // Adicione mais IDs conforme necessário
    ];

    const memberRoles = interaction.member.roles.cache.map(role => role.id);
    
    // Verifica se o usuário possui o cargo 1, cargo 2 ou algum dos cargos adicionais
    const hasRole1 = memberRoles.includes(role1Id);
    const hasRole2 = memberRoles.includes(role2Id);
    const hasAllowedRole = allowedRoles.some(roleId => memberRoles.includes(roleId));

    // Canais específicos para cada cargo
    const channelRole1Id = "1311808158561472522"; // Substitua pelo ID do canal específico para hasRole1
    const channelRole2Id = "1289970754967961720"; // Substitua pelo ID do canal específico para hasRole2

    // Se o usuário não tiver os cargos permitidos, não pode usar o comando
    if (!hasRole1 && !hasRole2 && !hasAllowedRole) {
      return interaction.reply({ content: "Este comando só pode ser usado por cargos específicos.", ephemeral: true });
    }

    // Definir as opções de cargo
    let options = [];
    if (hasRole1) {
      options = [
        { label: "Gerente", value: "Gerente" },
        { label: "Master+", value: "Master+" },
        { label: "Master", value: "Master" },
        { label: "Auxiliar", value: "Auxiliar" },
        { label: "Helper", value: "Helper" },
        { label: "Helper Temporário", value: "Helper Temporário" },
      ];
    }
    if (hasRole2 + hasAllowedRole) {
      options = options.concat([
        { label: "Moderador Discord", value: "Moderador Discord" },
      ]);
    }
    /*if (hasAllowedRole) {
      options.push(
        { label: "Cargo Permitido 1", value: "Cargo Permitido 1" }, // Adicione opções específicas para os cargos permitidos
        { label: "Cargo Permitido 2", value: "Cargo Permitido 2" }
      );
    }*/

    // Cria o menu suspenso (select menu) para o cargo
    const row = new Discord.ActionRowBuilder()
      .addComponents(
        new Discord.StringSelectMenuBuilder()
          .setCustomId('select-cargo')
          .setPlaceholder('Selecione o cargo')
          .addOptions(options)
      );

    await interaction.reply({
      content: 'Selecione o cargo apropriado para iniciar o turno:',
      components: [row],
      ephemeral: true,
    });

    // Colete a interação de seleção do cargo
    const filter = (i) => i.customId === 'select-cargo' && i.user.id === interaction.user.id;
    interaction.channel.awaitMessageComponent({ filter, time: 60000 })
      .then(async (i) => {
        const selectedCargo = i.values[0]; // O cargo escolhido pelo usuário

        // Após a escolha do cargo, criar um menu para seleção do turno
        const turnos = [
          { label: "08:00 às 12:00", value: "08:00 às 12:00" },
          { label: "12:00 às 15:00", value: "12:00 às 15:00" },
          { label: "15:00 às 16:00", value: "15:00 às 18:00" },
          { label: "18:00 às 21:00", value: "18:00 às 21:00" },
          { label: "21:00 às 00:00", value: "21:00 às 00:00" },
        ];

        const turnoRow = new Discord.ActionRowBuilder()
          .addComponents(
            new Discord.StringSelectMenuBuilder()
              .setCustomId('select-turno')
              .setPlaceholder('Selecione o turno')
              .addOptions(turnos)
          );

        // Atualiza a mensagem para pedir o turno
        await i.update({
          content: `Você selecionou o cargo **${selectedCargo}**. Agora, selecione o turno:`,
          components: [turnoRow],
          ephemeral: true,
        });

        // Colete a interação de seleção do turno
        const turnoFilter = (i) => i.customId === 'select-turno' && i.user.id === interaction.user.id;
        interaction.channel.awaitMessageComponent({ filter: turnoFilter, time: 60000 })
          .then(async (i) => {
            const selectedTurno = i.values[0]; // O turno escolhido pelo usuário

            // Determinar o canal baseado no cargo
            let channel;
            if (hasRole1) {
              channel = interaction.guild.channels.cache.get(channelRole1Id);
            } else if (hasRole2) {
              channel = interaction.guild.channels.cache.get(channelRole2Id);
            } else if (hasAllowedRole) {
              // Você pode definir um canal específico para os cargos permitidos aqui
              channel = interaction.guild.channels.cache.get("CANAL_DE_CARGOS_PERMITIDOS"); // Substitua pelo ID do canal
            }

            // Embed de turno iniciado com o nick do servidor, cargo e turno selecionados
            let embedDescription = `- **Administrador:** ${interaction.member.displayName}\n- **Discord:** ${interaction.member}\n- **Turno:** ${selectedTurno}\n- **Cargo:** ${selectedCargo}`;
            const avatar_bot = client.user.displayAvatarURL({ dynamic: true });

            const embed = new Discord.EmbedBuilder()
              .setTitle("TURNO INICIADO!")
              .setDescription(embedDescription)
              .setColor("CD5C5C")
              .setFooter({
                iconURL: avatar_bot,
                text: "Starling RPG | Turno.",
              })
              .setThumbnail(avatar_bot)
              .setTimestamp(new Date());

            channel.send({ embeds: [embed] })
              .then(() => {
                i.update({ content: `TURNO INICIADO com o cargo **${selectedCargo}** e turno **${selectedTurno}**!`, components: [], ephemeral: true });
              })
              .catch(() => {
                i.update({ content: `Algo deu errado ao tentar iniciar o turno.`, components: [], ephemeral: true });
              });
          })
          .catch(() => {
            i.update({ content: 'Tempo esgotado para a seleção do turno. Por favor, tente novamente.', components: [] });
          });
      })
      .catch(() => {
        interaction.editReply({ content: 'Tempo esgotado para a seleção do cargo. Por favor, tente novamente.', components: [] });
      });
  },
};
