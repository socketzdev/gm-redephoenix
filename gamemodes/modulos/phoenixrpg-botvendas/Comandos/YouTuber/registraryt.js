const Discord = require("discord.js");
const fs = require("fs");
const path = require("path");

// Caminho correto para a pasta data
const dataDir = path.join(__dirname, "../..", "data");
const dataPath = path.join(dataDir, "youtubers.json");

module.exports = {
  name: "registraryt", // Nome do comando
  description: "Adicione um membro como youtuber.", // Descrição do comando
  type: Discord.ApplicationCommandType.ChatInput,
  options: [
    {
      name: "discord",
      description: "Marque o discord do youtuber.",
      type: Discord.ApplicationCommandOptionType.User,
      required: true,
    },
    {
      name: "nick",
      description: "Digite o nick do youtuber no servidor.",
      type: Discord.ApplicationCommandOptionType.String,
      required: true,
    },
  ],

  run: async (client, interaction) => {
    const usuario = interaction.options.getUser("discord");
    const nome = interaction.options.getString("nick");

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
        content: "❌ Você não tem permissão para registrar um youtuber.",
        ephemeral: true,
      });
    }

    // Verificar se o arquivo JSON existe, se não, criar o arquivo com conteúdo inicial
    if (!fs.existsSync(dataPath)) {
      fs.writeFileSync(dataPath, JSON.stringify({}, null, 2));
    }

    // Ler o arquivo youtubers.json
    const youtubers = JSON.parse(fs.readFileSync(dataPath));

    // Verificar se o usuário já está registrado como youtuber
    if (youtubers[usuario.id]) {
      return interaction.reply({
        content: `❌ ${usuario} já está registrado como youtuber com o nome "${youtubers[usuario.id].nick}".`,
        ephemeral: true,
      });
    }

    // Adicionar o youtuber ao arquivo JSON (salvando o nome e ID do usuário)
    youtubers[usuario.id] = { nick: nome, user: usuario.username };
    fs.writeFileSync(dataPath, JSON.stringify(youtubers, null, 2));

    // Procurar o cargo de youtuber no servidor
    const role = interaction.guild.roles.cache.get("1260674673767874675"); // ID do cargo "youtuber"
    if (role) {
      const member = interaction.guild.members.cache.get(usuario.id);
      if (member && !member.roles.cache.has(role.id)) {
        await member.roles.add(role);
      }
    }

    // Enviar a mensagem de confirmação em embed para um canal específico
    const channel = interaction.guild.channels.cache.get("1266574810603982993"); // ID do canal de registro
    if (channel) {
      const embed = new Discord.EmbedBuilder()
        .setTitle("Novo Youtuber Registrado")
        .setDescription(`**Youtuber Registrado:** ${usuario.username} (${nome})\n**Registrado por:** ${interaction.user.username}`)
        .setColor("#FF0000")
        .setTimestamp();
      channel.send({ embeds: [embed] });
    }

    interaction.reply({
      content: `✅ ${usuario} foi registrado como youtuber com o nome "${nome}".`,
      ephemeral: true,
    });
  },
};
