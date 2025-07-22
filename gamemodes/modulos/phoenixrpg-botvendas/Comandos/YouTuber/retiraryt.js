const Discord = require("discord.js");
const fs = require("fs");
const path = require("path");

// Caminho correto para a pasta data
const dataDir = path.join(__dirname, "../..", "data");
const dataPath = path.join(dataDir, "youtubers.json");

module.exports = {
  name: "retiraryt", // Nome do comando
  description: "Remova um membro registrado como youtuber.", // Descrição do comando
  type: Discord.ApplicationCommandType.ChatInput,
  options: [
    {
      name: "discord",
      description: "Marque o discord que será removido como youtuber.",
      type: Discord.ApplicationCommandOptionType.User,
      required: true,
    },
  ],

  run: async (client, interaction) => {
    const usuario = interaction.options.getUser("discord");

    // Verificar se o membro tem permissão
    if (!interaction.member.permissions.has(Discord.PermissionFlagsBits.ManageRoles)) {
      return interaction.reply({
        content: "❌ Você não tem permissão para usar este comando.",
        ephemeral: true,
      });
    }

    // Verificar se o usuário tem um cargo específico ou superior
    const allowedRoles = ["1260674628188242012", "1260674665177681951"]; // IDs dos cargos permitidos
    const hasPermission = interaction.member.roles.cache.some(role => allowedRoles.includes(role.id));
    if (!hasPermission) {
      return interaction.reply({
        content: "❌ Você não tem permissão para remover um youtuber.",
        ephemeral: true,
      });
    }

    // Ler o arquivo youtubers.json
    const youtubers = JSON.parse(fs.readFileSync(dataPath));

    // Verificar se o usuário está registrado como youtuber
    if (!youtubers[usuario.id]) {
      return interaction.reply({
        content: `❌ ${usuario} não está registrado como youtuber.`,
        ephemeral: true,
      });
    }

    // Remover o youtuber do arquivo JSON
    delete youtubers[usuario.id];
    fs.writeFileSync(dataPath, JSON.stringify(youtubers, null, 2));

    // Retirar o cargo de youtuber do membro
    const role = interaction.guild.roles.cache.get("1260674673767874675"); // ID do cargo "youtuber"
    if (role) {
      const member = interaction.guild.members.cache.get(usuario.id);
      if (member && member.roles.cache.has(role.id)) {
        await member.roles.remove(role);
      }
    }

    interaction.reply({
      content: `✅ ${usuario} foi removido como youtuber.`,
      ephemeral: true,
    });
  },
};
