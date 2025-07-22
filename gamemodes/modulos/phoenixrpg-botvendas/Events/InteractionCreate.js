const Discord = require("discord.js");
const client = require("../index");

client.on("interactionCreate", async (interaction) => {

  if (interaction.customId === 'fechar_inscricao') {
    try {
      // Verifica se o canal é um ticket válido
      if (interaction.channel.name.startsWith('youtuber-')) {
        // Fechar o canal (ou realizar ações necessárias)
        await interaction.channel.delete();
        
        await interaction.reply({
          content: '✅ O ticket foi fechado com sucesso!',
          ephemeral: true,
        });
      } else {
        await interaction.reply({
          content: '❌ Este canal não é um ticket válido.',
          ephemeral: true,
        });
      }
    } catch (error) {
      console.error('Erro ao fechar o ticket:', error);
      await interaction.reply({
        content: '❌ Ocorreu um erro ao tentar fechar o ticket.',
        ephemeral: true,
      });
    }
  }
});
client.on("interactionCreate", async (interaction) => {
  if (interaction.isModalSubmit()) {
    if (interaction.customId === "sugestao_modal") {
      const forumChannel = interaction.guild.channels.cache.get("1318362731224629298"); // Substituir pelo ID do canal de fórum
      if (!forumChannel || forumChannel.type !== Discord.ChannelType.GuildForum) {
        return interaction.reply({
          content: `Olá ${interaction.user}, o canal configurado não é um fórum válido.`,
          ephemeral: true,
        });
      }

      const titulo = interaction.fields.getTextInputValue("titulo_input");
      const descricao = interaction.fields.getTextInputValue("descricao_input");
      const imagem = interaction.fields.getTextInputValue("imagem_input");

      // Verificar se o link da imagem é válido
      const urlRegex = /^(https?:\/\/[^\s]+)$/;
      const isImageUrlValid = imagem && urlRegex.test(imagem);

      // Criar a mensagem que será enviada no fórum
      let mensagem = `**Nova Sugestão de:\n${interaction.user.username}(**${interaction.user}**)**\n\n` +
        `**Explique a sua sugestão:**\n${descricao}\n`;

      // Se o link da imagem for válido, formatar como hyperlink
      if (isImageUrlValid) {
        mensagem += `**Imagem/Vídeo Anexado:**\n[Anexado](${imagem})`;
      }

      // Criar o post no fórum
      forumChannel.threads
        .create({
          name: titulo,
          message: {
            content: mensagem,
          },
        })
        .then(() => {
          interaction.reply({
            content: `Sua sugestão foi publicada no fórum com sucesso!`,
            ephemeral: true,
          });
        })
        .catch((err) => {
          console.error(err);
          interaction.reply({
            content: `Houve um erro ao tentar publicar sua sugestão.`,
            ephemeral: true,
          });
        });
    }
  }
});
