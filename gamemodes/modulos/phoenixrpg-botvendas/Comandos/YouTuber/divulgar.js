const Discord = require("discord.js");
const fs = require("fs");
const path = require("path");

const dataDir = path.join(__dirname, "../..", "data");
const dataPath = path.join(dataDir, "youtubers.json");

module.exports = {
  name: "divulgar", // Nome do comando
  description: "[YT] Divulgue seu vídeo/live novo.", // Descrição do comando
  type: Discord.ApplicationCommandType.ChatInput,
  options: [
    {
      name: "url",
      description: "Envie o link de seu vídeo/live",
      type: Discord.ApplicationCommandOptionType.String,
      required: true,
    },
  ],

  run: async (client, interaction) => {
    const youtubers = JSON.parse(fs.readFileSync(dataPath));
    const youtuberData = youtubers[interaction.user.id]; // Acessa o objeto de dados do youtuber

    if (!youtuberData) {
      return interaction.reply({
        content: "❌ Você não está registrado como youtuber.",
        ephemeral: true,
      });
    }

    const youtuberName = youtuberData.nick; // Agora acessa o 'nick' armazenado no objeto

    const emoji = "<:notificacao:1316951198640898048>";

    let videoURL = interaction.options.getString("url");
    let videoId = videoURL.split("v=")[1];
    let ampersandPosition = videoId.indexOf("&");
    if (ampersandPosition !== -1) {
      videoId = videoId.substring(0, ampersandPosition);
    }
    let thumbnailURL = `https://img.youtube.com/vi/${videoId}/maxresdefault.jpg`;
    let avatar_bot = client.user.displayAvatarURL({ dynamic: true });
    let chat = interaction.guild.channels.cache.get("1266574810603982993");
    if (Discord.ChannelType.GuildText !== chat.type)
      return interaction.reply(
        `❌ Este canal não é um canal de texto para enviar uma mensagem.`
      );

    let embed = new Discord.EmbedBuilder()
      .setTitle("Divulgação!")
      .setDescription(`O nosso parceiro **${youtuberName}** acabou de postar um novo vídeo
em seu canal! Você pode [Clicar Aqui](${videoURL}) para assistir!

> Você também pode divulgar seu vídeo, acesse: https://discord.com/channels/1256410268490141706/1295597446906384405`)
      .setColor("#FF0000")
      .setTimestamp(new Date())
      .setImage(thumbnailURL);

    chat
      .send({
        embeds: [embed],
        content: `<@&1260674760363212913>`,
      })
      .then((message) => {
        message.react(emoji); // Adiciona a reação após enviar a mensagem
        interaction.reply({ content: `✅ Vídeo Divulgado!`, ephemeral: true });
      })
      .catch((e) => {
        console.error(e);
        interaction.reply(`Algo deu errado.`);
      });
  },
};
