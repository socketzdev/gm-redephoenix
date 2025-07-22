/*const Discord = require("discord.js")

module.exports = {
  name: "ausencialider", // Coloque o nome do comando
  description: "[LD] Peça sua ausência de Líder.", // Coloque a descrição do comando
  type: Discord.ApplicationCommandType.ChatInput,
  options: [
    {
        name: "Nick",
        description: "Escreva algo.",
        type: Discord.ApplicationCommandOptionType.String,
        required: true,
    },
    {
        name: "Data_ausencia",
        description: "Escreva algo.",
        type: Discord.ApplicationCommandOptionType.String,
        required: true,
    },
    {
        name: "Motivo",
        description: "Escreva algo.",
        type: Discord.ApplicationCommandOptionType.String,
        required: true,
    },
    {
        name: "Retorno",
        description: "A data que você retorna da ausência.",
        type: Discord.ApplicationCommandOptionType.String,
        required: true,
    },
    {
        name: "Administrador_Responsável",
        description: "Administrador",
        type: Discord.ApplicationCommandOptionType.String,
        required: false,
    }
],

  run: async (client, interaction) => {

    if (!interaction.member.permissions.has(Discord.PermissionFlagsBits.ManageGuild)) {
        interaction.reply({ content: `Você não possui permissão para utilizar este comando.`, ephemeral: true })
    } else {
        let Nick = interaction.options.getString("nick")
        let DataA = interaction.options.getString("Data_Ausencia")
        let mot = interaction.options.getString("motivo")
        let ret = interaction.options.getString("retorno")
        let Nickadm = interaction.options.getString("Administrador_Responsável")
        let avatar_bot = client.user.displayAvatarURL({ dynamic: true });
        let chat = interaction.options.getChannel("chat")
        if (Discord.ChannelType.GuildText !== chat.type) return interaction.reply(`❌ Este canal não é um canal de texto para enviar uma mensagem.`)

        let embed = new Discord.EmbedBuilder()
        .setTitle("Ausência Líder")
        .setDescription(`- O Líder: ${Nick} estará entrando em ausência hoje, [${DataA}].

- Motivo: [${mot}]

- Retorno: [${ret}]

- Responsável pela ausência: [${Nickadm}]

A organização estará em comando de seu Sub-Lider. Quaisquer problemas terão de ser resolvidos com ele`)
        .setColor("CD5C5C")
        .setFooter({
            iconURL: client.user.displayAvatarURL(),
            text: "Minezin | Anúncio."
        })
        .setThumbnail(avatar_bot)
        .setTimestamp(new Date());

        chat.send({ embeds: [embed] }).then( () => { 
            interaction.reply({ content: `Seu anúncio foi enviado em ${chat} com sucesso.`, ephemeral: true })
        }).catch( (e) => {
            interaction.reply(`Algo deu errado.`)
        })
    }

  }
}*/