const { GatewayIntentBits, AttachmentBuilder, EmbedBuilder, ActionRowBuilder, ButtonBuilder, ButtonStyle } = require('discord.js');
const Canvas = require('canvas');
const { registerFont } = require('canvas');
const path = require('path');
const client = require('../index');

// Registra a fonte Montserrat
registerFont('./montserrat.bold.ttf', { family: 'Montserrat' });

client.on('guildMemberAdd', async (member) => {
  try {
    // Verifica as permissões do bot
    const requiredPermissions = ['ManageRoles', 'SendMessages', 'ReadMessageHistory'];
    const botMember = member.guild.members.cache.get(client.user.id);
    const missingPermissions = requiredPermissions.filter(permission => !botMember.permissions.has(permission));

    if (missingPermissions.length > 0) {
      console.error(`Permissões faltando: ${missingPermissions.join(', ')}`);
      return;
    }

    // Configura o Canvas
    const canvas = Canvas.createCanvas(800, 300);
    const context = canvas.getContext('2d');

    // Define a imagem de fundo (card.png no local raiz)
    const cardPath = path.resolve(__dirname, '../card.png');
    const background = await Canvas.loadImage(cardPath);
    context.drawImage(background, 0, 0, canvas.width, canvas.height);

    // Adiciona o nome do usuário com a cor CD5C5C
    context.font = '40px Montserrat';
    context.fillStyle = '#CD5C5C';
    context.textAlign = 'left';
    context.fillText(member.user.username, 250, 180);

    // Adiciona mensagem de boas-vindas
    context.font = '30px Montserrat';
    context.fillStyle = '#FFFFFF';
    context.fillText('Bem-vindo(a)!', 250, 130);

    const baseText = 'Você é o membro ';
    const memberCount = `#${member.guild.memberCount}`;

    // Texto padrão
    context.font = '20px Montserrat';
    context.fillStyle = '#FFFFFF'; // Cor padrão
    context.fillText(baseText, 250, 230);

    // Número em verde
    const baseTextWidth = context.measureText(baseText).width; // Largura do texto base
    context.fillStyle = '#43b581'; // Cor verde
    context.fillText(memberCount, 250 + baseTextWidth, 230);

    // Desenha o avatar do usuário com borda branca
    const avatar = await Canvas.loadImage(member.user.displayAvatarURL({ extension: 'png', size: 512 }));
    context.beginPath();
    context.arc(125, 125, 75, 0, Math.PI * 2, true); // Círculo do avatar
    context.closePath();
    context.save();
    context.clip();

    // Desenha o avatar
    context.drawImage(avatar, 50, 50, 150, 150);
    context.restore();

    // Adiciona a borda branca ao redor do avatar
    context.beginPath();
    context.arc(125, 125, 77, 0, Math.PI * 2, true); // Borda ligeiramente maior
    context.strokeStyle = '#FFFFFF';
    context.lineWidth = 4;
    context.stroke();

    // Adiciona um círculo com o status do usuário
    const statusColor = {
      online: '#43b581',
      idle: '#faa61a',
      dnd: '#f04747',
      offline: '#747f8d',
    }[member.presence?.status || 'offline'];

    context.beginPath();
    context.arc(180, 180, 20, 0, Math.PI * 2, true);
    context.fillStyle = statusColor;
    context.fill();

    // Gera a imagem final e cria o anexo
    const attachment = new AttachmentBuilder(canvas.toBuffer(), { name: 'card.png' });

    // Cria o embed de boas-vindas
    const welcomeEmbed = new EmbedBuilder()
      .setColor('#CD5C5C')
      .setTitle('Bem-vindo(a)!')
      .setDescription(`Seja bem-vindo(a), ${member.user}! Você acaba de entrar no Discord do Starling RPG, onde pode interagir com outros jogadores e muito mais!`)
      .setTimestamp(new Date())
      .setFooter({
        text: 'Starling RPG • © Todos os direitos reservados.',
      })
      .setImage('attachment://card.png') // Adiciona apenas a imagem do card gerado
      .addFields(
        { name: 'Usuário', value: `${member.user.tag}`, inline: true },
        { name: 'ID do Usuário', value: `${member.id}`, inline: true },
        { name: 'Guia', value: 'https://discord.com/channels/1256410268490141706/1315429611269521458', inline: true },
      );

    // Cria os botões
    const buttons = new ActionRowBuilder().addComponents(
      new ButtonBuilder()
        .setLabel('Instagram')
        .setURL('https://www.instagram.com/starlingrpg')
        .setEmoji('<:Instagramstg:1267945371179417825>')
        .setStyle(ButtonStyle.Link),
      new ButtonBuilder()
        .setLabel('YouTube')
        .setURL('https://www.youtube.com/@starlingrpg')
        .setEmoji('<:yt:1267599721019473961>')
        .setStyle(ButtonStyle.Link)
    );

    // Envia a mensagem no canal de boas-vindas
    const welcomeChannelId = '1267952327961219256'; // Substitua pelo ID do canal
    const channel = member.guild.channels.cache.get(welcomeChannelId);

    if (channel) {
      await channel.send({ embeds: [welcomeEmbed], files: [attachment], components: [buttons] });
    } else {
      console.error('Canal não encontrado.');
    }

    // Atribui o cargo ao novo membro
    const roleId = '1296842576938139708'; // Substitua pelo ID do cargo
    const role = member.guild.roles.cache.get(roleId);

    if (role) {
      await member.roles.add(role);
      console.log(`Cargo (${role.name}) adicionado ao usuário (${member.user.tag})`);
    } else {
      console.error('Cargo não encontrado.');
    }
  } catch (error) {
    console.error('Erro ao processar o evento guildMemberAdd:', error);
  }
});
