const { EmbedBuilder } = require('discord.js'); // Adicionar o EmbedBuilder

const client = require('../index');

client.on('interactionCreate', async (interaction) => {
  if (interaction.isCommand()) {
    // Verifica se o client.commands está definido
    if (!client.commands) {
      console.error('Erro: client.commands não está definido.');
      return;
    }

    const command = client.commands.get(interaction.commandName);
    if (command) {
      try {
        await command.run(client, interaction);
      } catch (error) {
        console.error(`Erro ao executar o comando ${interaction.commandName}:`, error);
      }
    }
  }

  if (interaction.isModalSubmit()) {
    const modalId = interaction.customId.split('_')[2]; // Extrai o ID único
    const modalData = client.interactions?.get(modalId); // Recupera os dados da interação original

    if (modalData) {
      const { titulo, chat, imageUrl } = modalData;
      const descricao = interaction.fields.getTextInputValue('descricao_input');

      const embed = new EmbedBuilder()
        .setTitle(titulo)
        .setDescription(descricao)
        .setColor('#CD5C5C')
        .setFooter({ text: 'Starling RPG | Anúncio.', iconURL: client.user.displayAvatarURL() })
        .setThumbnail(client.user.displayAvatarURL())
        .setTimestamp();

      // Se a URL da imagem foi fornecida, adiciona a imagem
      if (imageUrl) {
        embed.setImage(imageUrl);
      }

      try {
        await chat.send({ embeds: [embed] });
        await interaction.reply({ content: `Anúncio enviado em ${chat} com sucesso.`, ephemeral: true });
      } catch (error) {
        console.error('Erro ao enviar anúncio:', error);
        await interaction.reply({ content: 'Ocorreu um erro ao tentar enviar o anúncio. Por favor, tente novamente.', ephemeral: true });
      } finally {
        client.interactions.delete(modalId); // Remove os dados da interação
      }
    }
  }
});
