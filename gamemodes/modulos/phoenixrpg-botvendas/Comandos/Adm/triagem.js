const Discord = require("discord.js");

module.exports = {
  name: 'triagem', // Nome do comando
  description: 'Selecione um membro e mova-o para outro canal', // Descrição do comando
  type: Discord.ApplicationCommandType.ChatInput,
  options: [
    {
      name: 'membro',
      description: 'O membro a ser movido',
      type: Discord.ApplicationCommandOptionType.User, // Tipo de opção para selecionar um usuário
      required: true,
    },
    {
      name: 'canal',
      description: 'O canal para onde mover o membro',
      type: Discord.ApplicationCommandOptionType.Channel, // Tipo de opção para selecionar um canal
      required: true,
    },
    {
      name: 'motivo',
      description: 'O motivo para a triagem',
      type: Discord.ApplicationCommandOptionType.String, // Tipo de opção para o motivo
      required: true,
    },
  ],

  run: async (client, interaction) => {
    // Obter as opções
    const membro = interaction.options.getMember('membro');
    const canal = interaction.options.getChannel('canal');
    const motivo = interaction.options.getString('motivo');

    // Defina o ID do cargo específico que pode usar o comando
    const cargoPermitidoId = '1289962723731443837'; // Substitua pelo ID do cargo desejado

    // Verifique se o membro que invocou o comando tem o cargo permitido ou um cargo superior
    const cargoPermitido = interaction.guild.roles.cache.get(cargoPermitidoId);
    const temCargoPermitido = interaction.member.roles.cache.has(cargoPermitidoId) || interaction.member.roles.highest.comparePositionTo(cargoPermitido) > 0;

    // Verifique se o membro que está sendo movido tem um cargo superior ao do usuário que invoca o comando
    if (membro.roles.highest.comparePositionTo(interaction.member.roles.highest) > 0) {
      return interaction.reply({ content: 'Você não pode mover membros com cargos superiores a você.', ephemeral: true });
    }

    // Verifique se o usuário tem permissão para usar o comando
    if (!temCargoPermitido) {
      return interaction.reply({ content: 'Você não tem permissão para usar este comando.', ephemeral: true });
    }

    // Verificar se o canal é um canal de voz
    if (canal.type !== Discord.ChannelType.GuildVoice) {
      return interaction.reply({ content: 'Você deve selecionar um canal de voz!', ephemeral: true });
    }

    // Verificar se o membro está em um canal de voz
    if (!membro.voice.channel) {
      return interaction.reply({ content: 'Este membro não está em um canal de voz.', ephemeral: true });
    }

    // Mover o membro para o canal selecionado
    try {
      await membro.voice.setChannel(canal);

      // Enviar confirmação para o usuário
      await interaction.reply({ content: `${membro} foi movido para ${canal}.`, ephemeral: true });

      // Canal específico para a embed
      const logChannelId = '1266574810603982993'; // Substitua pelo ID do canal onde a embed será enviada
      const logChannel = interaction.guild.channels.cache.get(logChannelId);

      if (!logChannel || logChannel.type !== Discord.ChannelType.GuildText) {
        return console.error('Canal de log não encontrado ou não é um canal de texto.');
      }

      // Criar a embed
      const embed = new Discord.EmbedBuilder()
        .setTitle('Suporte')
        .setColor('Green')
        .addFields(
          { name: 'Membro', value: `${membro} (${membro.id})`, inline: true },
          { name: 'Movido por', value: `${interaction.user} (${interaction.user.id})`, inline: true },
          { name: 'Motivo', value: motivo, inline: true },
          { name: 'Canal de Destino', value: `${canal}`, inline: true },
          { name: 'Canal de Origem', value: `${membro.voice.channel}`, inline: true },
        )
        .setTimestamp();

      // Enviar a embed no canal de log
      await logChannel.send({ embeds: [embed] });
    } catch (error) {
      console.error(error);
      interaction.reply({ content: 'Ocorreu um erro ao tentar mover o membro.', ephemeral: true });
    }
  },
};
