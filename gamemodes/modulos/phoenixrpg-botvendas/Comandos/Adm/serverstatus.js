const Discord = require("discord.js")

module.exports = {
  name: "serverstatus", // Coloque o nome do comando
  description: "[MOD] Mande o status do servidor", // Coloque a descrição do comando
  type: Discord.ApplicationCommandType.ChatInput,
  options: [
    {
        name: "status",
        type: Discord.ApplicationCommandOptionType.String,
        description: "Selecione o status do servidor.",
        required: true,
        choices: [
          {
            name: "Online",
            value: "Online",
          },
          {
            name: "Offline",
            value: "Offline",
          },
          {
            name: "Atualizando",
            value: "Atualizando",
        },
        {
            name: "Manutenção",
            value: "Manutenção",
            },
        ],
    },
    {
      name: "ip_numerico",
      description: "Digite o IP numérico do servidor.",
      type: Discord.ApplicationCommandOptionType.String,
      required: true,
    },
    {
      name: "ip_personalizado",
      description: "Digite o IP personalizado do servidor.",
      type: Discord.ApplicationCommandOptionType.String,
      required: true,
    },
],
  run: async (client, interaction) => {

    if (!interaction.member.permissions.has(Discord.PermissionFlagsBits.ManageGuild)) {
        interaction.reply({ content: `Você não possui permissão para utilizar este comando.`, ephemeral: true })
    } else {
        let IP = interaction.options.getString("ip_personalizado")
        let IPNumerico = interaction.options.getString("ip_numerico")
        let status = interaction.options.getString("status");
        let avatar_bot = client.user.displayAvatarURL({ dynamic: true });
        let chat = interaction.guild.channels.cache.get("1260674890936094730")
        if (Discord.ChannelType.GuildText !== chat.type) return interaction.reply({ content: `❌ | Este canal não é um canal de texto para enviar uma mensagem.`, ephemeral: true })

        let embed = new Discord.EmbedBuilder()
        .setTitle(`Status: ${status}`)
        .setDescription(`- **IP Numérico:** ${IPNumerico}
- **IP Personalizado:** ${IP}`)
        .setColor("#CD5C5C")
        .setFooter({
            iconURL: client.user.displayAvatarURL(),
            text: "Starling RPG | Server status."
        })

        .setThumbnail(avatar_bot)
        .setTimestamp(new Date());

        chat.send({ embeds: [embed] }).then( () => { 
            interaction.reply({ content: `✅ Mensagem enviada!`, ephemeral: true })
        }).catch( (e) => {
            interaction.reply(`Algo deu errado.`)
        })
    }

  }
}