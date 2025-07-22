const Discord = require("discord.js")

module.exports = {
  name: "ban", // Coloque o nome do comando
  description: "[MOD] Banir um usuário.", // Coloque a descrição do comando
  type: Discord.ApplicationCommandType.ChatInput,
  options: [
    {
        name: "user",
        description: "Mencione um usuário para ser banido.",
        type: Discord.ApplicationCommandOptionType.User,
        required: true,
    },
    {
        name: "motivo",
        description: "Insira um motivo.",
        type: Discord.ApplicationCommandOptionType.String,
        required: false,
    }
],

  run: async (client, interaction) => {

    if (!interaction.member.permissions.has(Discord.PermissionFlagsBits.BanMembers)) {
        interaction.reply(`Você não possui poermissão para utilizar este comando.`);
    } else {
        let userr = interaction.options.getUser("user");
        let user = interaction.guild.members.cache.get(userr.id)
        let avatar_bot = client.user.displayAvatarURL({ dynamic: true });
        let tag = user.tag;
        let motivo = interaction.options.getString("motivo");
        if (!motivo) motivo = "Não definido.";

        let embed = new Discord.EmbedBuilder()
        .setTitle("✅ - Banimento com Sucesso")
        .setColor("Green")
        .setDescription(`Este usuário citado foi banido do servidor com sucesso!`)
        .setThumbnail("https://cdn.discordapp.com/attachments/1264975724998164530/1267943887457226773/LOGOSTG.png?ex=66aaa044&is=66a94ec4&hm=a3af8e7de5dc54dcf7c2fab883d5bd7b0f97d22714290d053d6adf9dd5e52e99&")
        .setTimestamp(new Date())
        .addFields(
            { name: '💠Usuário', value: `${user.tag}`, inline: true },
            { name: '🆔ID do Usuário', value: `${user.id}`, inline: true },
        )

        let erro = new Discord.EmbedBuilder()
        .setTitle("🚫 - Banimento com ERRO")
        .setColor("Red")
        .setDescription(`Não foi possível banir este usuário do servidor, talvez ele possua um cargo mais alto que o meu!`)
        .setThumbnail("https://cdn.discordapp.com/attachments/1264975724998164530/1267943887457226773/LOGOSTG.png?ex=66aaa044&is=66a94ec4&hm=a3af8e7de5dc54dcf7c2fab883d5bd7b0f97d22714290d053d6adf9dd5e52e99&")
        .setTimestamp(new Date())
        .addFields(
            { name: '🎇Usuário', value: `${user}`, inline: true },
            { name: '🆔ID do Usuário', value: `${user.id}`, inline: true },
        )

        user.ban({ reason: [motivo] }).then( () => {
            interaction.reply({ embeds: [embed] })
        }).catch(e => {
            interaction.reply({ embeds: [erro] })
        })
    }

  }
}