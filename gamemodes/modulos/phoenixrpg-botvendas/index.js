const Discord = require("discord.js")

const config = require("./config.json")

const logs = require("discord-logs");

const ActivityType = require("discord.js")
const path = require('path');
const { Events, ModalBuilder, TextInputBuilder, TextInputStyle, ActionRowBuilder, PermissionsBitField, ChannelType, ButtonBuilder, ButtonStyle, EmbedBuilder } = require('discord.js');


const client = new Discord.Client({
  intents: [1, 512, 32768, 2, 128,
    Discord.IntentsBitField.Flags.DirectMessages,
    Discord.IntentsBitField.Flags.GuildInvites,
    Discord.IntentsBitField.Flags.GuildMembers,
    Discord.IntentsBitField.Flags.GuildPresences,
    Discord.IntentsBitField.Flags.Guilds,
    Discord.IntentsBitField.Flags.MessageContent,
    Discord.IntentsBitField.Flags.Guilds,
    Discord.IntentsBitField.Flags.GuildMessageReactions,
    Discord.IntentsBitField.Flags.GuildEmojisAndStickers
  ],
  partials: [
    Discord.Partials.User,
    Discord.Partials.Message,
    Discord.Partials.Reaction,
    Discord.Partials.Channel,
    Discord.Partials.GuildMember
  ]
});

module.exports = client

client.commands = new Discord.Collection();

client.on('interactionCreate', (interaction) => {

  if (interaction.type === Discord.InteractionType.ApplicationCommand) {

    const cmd = client.slashCommands.get(interaction.commandName);

    if (!cmd) return interaction.reply(`Error`);

    interaction["member"] = interaction.guild.members.cache.get(interaction.user.id);

    cmd.run(client, interaction)

  }
})

/*client.on(`ready`, () => {
  console.log(`Estou on-line em ${client.user.username}!`)

  let membros = client.users.cache.size;
  client.user.setActivity({
    name: `${membros}`,
    name: `teste`,
    type: ActivityType.streaming,
    url: 'https://discord.gg/RqWcyruQX7',
  });
});*/
client.once('ready', () => {
  console.log(`Bot conectado como ${client.user.tag}`);

const presenceStatusPairs = [
  { activity: { name:  '@benu.p', type: 4 }, status: 'idle' },
  { activity: { name: 'Starling RPG', type: 1, url: 'https://www.twitch.tv/starlingrpg' }, status: 'online' } // STREAMING
];
/*Types \\ Status 
0 = Playing | online
1 = Streaming | idle
2 = LISTENING | dnd
3 = WATCHING | invisible*/

let index = 0;

// Função para alternar as presenças e status
const updatePresenceAndStatus = () => {
  const current = presenceStatusPairs[index];
  client.user.setPresence({
      activities: [current.activity],
      status: current.status
  });

  // Atualiza o índice para alternar para a próxima presença e status
  index = (index + 1) % presenceStatusPairs.length; // Reinicia o ciclo quando chega ao fim do array
};

// Define o intervalo de troca de presenças e status a cada 10 segundos (10000 milissegundos)
setInterval(updatePresenceAndStatus, 10000);

// Inicia a presença e status inicial
updatePresenceAndStatus();
});

client.slashCommands = new Discord.Collection()

require('./handler')(client)

client.login(config.token)

const fs = require('fs');

client.on('messageCreate', (message) => {
  require('./Events/antidivulgacao').execute(client, message);
});

const eventsPath = path.join(__dirname, 'Events');
const eventFiles = fs.readdirSync(eventsPath).filter(file => file.endsWith('.js'));

for (const file of eventFiles) {
    const event = require(`./Events/${file}`);
    if (event.once) {
        client.once(event.name, (...args) => event.execute(...args));
    } else {
        client.on(event.name, (...args) => event.execute(...args));
    }
}
const { joinVoiceChannel, VoiceConnectionStatus } = require('@discordjs/voice');

client.on("ready", () => {
  let canal = client.channels.cache.get("1326241105767039036");

  if (!canal) {
    return console.log("❌ | Não foi possível encontrar o canal.");
  }

  if (canal.type !== Discord.ChannelType.GuildVoice) {
    return console.log(`❌ | Este não é um canal de voz (${canal.name}).`);
  }

  try {
    const connection = joinVoiceChannel({
      channelId: canal.id,
      guildId: canal.guild.id,
      adapterCreator: canal.guild.voiceAdapterCreator,
    });

    // Espera a conexão ser bem-sucedida e adiciona um listener para o status
    connection.on(VoiceConnectionStatus.Ready, () => {
      console.log(`✅ | Conectado ao canal ${canal.name}!`);
      
      // Aqui você pode adicionar algum código que deve ser executado depois de se conectar
    });

    // Caso a conexão seja fechada
    connection.on(VoiceConnectionStatus.Disconnected, () => {
      console.log(`❌ | A conexão foi desconectada do canal ${canal.name}.`);
    });

    // Caso haja erro ao tentar conectar
    connection.on(VoiceConnectionStatus.Failed, () => {
      console.log(`❌ | Falha na conexão com o canal ${canal.name}.`);
    });

  } catch (e) {
    console.log(`❌ | Não foi possível entrar no canal (${canal.name}). Erro: ${e.message}`);
  }
});

// Função para limpar os arquivos antigos de transcript
function limparTranscriptsAntigos(pastaTranscripts, limiteArquivos) {
  // Lê o diretório de transcripts
  const arquivos = fs.readdirSync(pastaTranscripts).filter(arquivo => arquivo.endsWith('.html'));

  // Se o número de arquivos for maior que o limite, começa a deletar os mais antigos
  if (arquivos.length > limiteArquivos) {
      // Ordena os arquivos por data de criação (mais antigos primeiro)
      const arquivosOrdenados = arquivos.map(arquivo => ({
          nome: arquivo,
          tempoCriacao: fs.statSync(path.join(pastaTranscripts, arquivo)).birthtimeMs
      })).sort((a, b) => a.tempoCriacao - b.tempoCriacao);

      // Quantos arquivos precisam ser deletados
      const arquivosParaDeletar = arquivosOrdenados.slice(0, arquivos.length - limiteArquivos);

      // Deleta os arquivos antigos
      arquivosParaDeletar.forEach(arquivoAntigo => {
          const caminhoArquivo = path.join(pastaTranscripts, arquivoAntigo.nome);
          try {
              fs.unlinkSync(caminhoArquivo);
              console.log(`Deletando arquivo: ${arquivoAntigo.nome}`); // Log para confirmar a exclusão
          } catch (erro) {
              console.error(`Erro ao deletar o arquivo ${arquivoAntigo.nome}:`, erro);
          }
      });
  } else {
      console.log('Número de arquivos de transcript dentro do limite, nenhuma exclusão necessária.');
  }
}

// Função para criar o transcript em HTML
async function gerarTranscript(channel) {
  let transcriptHTML = `
  <!DOCTYPE html>
  <html lang="pt-BR">
  <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Transcript do Ticket</title>
      <style>
          @keyframes avatarHover {
              from { transform: scale(1); }
              to { transform: scale(1.05); }
          }
          body {
              font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
              background-color: #36393f;
              color: #dcddde;
              padding: 20px;
          }
          .container {
              width: 80%;
              margin: 0 auto;
              background-color: #2f3136;
              border-radius: 8px;
              padding: 20px;
              box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
          }
          .header {
              display: flex;
              justify-content: space-between;
              align-items: center;
              margin-bottom: 20px;
          }
          .header h2 {
              font-size: 24px;
              color: #fff;
          }
          .message {
              display: flex;
              margin-bottom: 20px;
              padding: 10px;
              background-color: #424549;
              border-radius: 5px;
              position: relative;
          }
          .message .avatar {
              margin-right: 10px;
          }
          .message .avatar img {
              border-radius: 50%;
              width: 40px;
              height: 40px;
              animation: avatarHover 0.3s ease-in-out;
          }
          .message .content {
              flex: 1;
          }
          .message .user {
              font-weight: bold;
              color: var(--user-color);
          }
          .message .time {
              font-size: 12px;
              color: #72767d;
              margin-left: 10px;
          }
          .embed {
              margin-top: 10px;
              padding: 10px;
              background-color: #2f3136;
              border-radius: 5px;
              box-shadow: 0 0 8px rgba(0, 0, 0, 0.3);
              border-left: 4px solid var(--embed-color);
          }
          .embed .title {
              font-weight: bold;
              margin-bottom: 5px;
              color: #fff;
              font-size: 16px;
          }
          .embed .description {
              margin-bottom: 5px;
              color: #dcddde;
              font-size: 14px;
          }
          .embed .footer {
              font-size: 12px;
              color: #72767d;
              text-align: right;
          }
          footer {
              text-align: center;
              color: #72767d;
              margin-top: 50px;
              font-size: 14px;
          }
      </style>
  </head>
  <body>
      <div class="container">
          <div class="header">
              <h2>Transcript do Ticket: #${channel.name}</h2>
          </div>
  `;

  const messages = await channel.messages.fetch({ limit: 100 });
  messages.reverse().forEach(msg => {
      const time = new Date(msg.createdTimestamp).toLocaleString();
      const content = msg.content || "(sem conteúdo)";
      const avatarURL = msg.author.displayAvatarURL({ dynamic: true });
      const roleColor = msg.member?.displayHexColor || '#fff';

      transcriptHTML += `
          <div class="message" style="--user-color: ${roleColor}">
              <div class="avatar">
                  <img src="${avatarURL}" alt="${msg.author.username}">
              </div>
              <div class="content">
                  <div class="user">${msg.author.username} <span class="time">${time}</span></div>
                  <div class="text">${content}</div>
      `;

      // Se a mensagem contém uma embed, simular uma embed no HTML
      if (msg.embeds.length > 0) {
          msg.embeds.forEach(embed => {
              const embedColor = embed.hexColor || '#00b0f4';
              transcriptHTML += `
                  <div class="embed" style="--embed-color: ${embedColor}">
                      <div class="title">${embed.title || "(sem título)"}</div>
                      <div class="description">${embed.description ? embed.description.replace(/(\*\*.*?\*\*)|(\*.*?\*)/g, (match) => {
                          return `<strong>${match.replace(/\*\*/g, '').replace(/\*/g, '')}</strong>`;
                      }) : "(sem descrição)"}</div>
                      <div class="footer">${embed.footer?.text || ""}</div>
                  </div>
              `;
          });
      }

      transcriptHTML += `
              </div>
          </div>
      `;
  });

  transcriptHTML += `
      <footer>
          Transcript gerado automaticamente por ${channel.guild.name} • ${new Date().toLocaleString()}
      </footer>
  </body>
  </html>
  `;

  const filePath = path.join(__dirname, `transcript-${channel.id}.html`);

  // Caminho da pasta onde os arquivos de transcript são salvos
  const pastaTranscripts = __dirname;

  // Limite de 10 arquivos
  const limiteArquivos = 3;

  // Limpa os arquivos antigos antes de salvar o novo transcript
  limparTranscriptsAntigos(pastaTranscripts, limiteArquivos);

  // Salva o novo transcript
  fs.writeFileSync(filePath, transcriptHTML, 'utf8');

  return filePath;
}
const dataDir = path.join(__dirname, 'data'); // Use 'data' diretamente sem o '..'
const counterFilePath = path.join(dataDir, 'ticketCounter.json');

// Função para carregar ou inicializar o contador de tickets
function loadOrCreateCounter() {
  try {
    // Verificar se o arquivo ticketCounter.json existe
    if (!fs.existsSync(counterFilePath)) {
      // Criar diretório e arquivo caso não existam
      if (!fs.existsSync(dataDir)) {
        fs.mkdirSync(dataDir, { recursive: true });
        console.log('Diretório "data" criado com sucesso.');
      }
      
      // Inicializa o arquivo ticketCounter.json com o valor inicial
      const initialData = { ticketCounter: 1 };
      fs.writeFileSync(counterFilePath, JSON.stringify(initialData, null, 2));
      console.log('Arquivo "ticketCounter.json" criado com sucesso com o valor inicial.');
      return initialData.ticketCounter;
    }

    // Carregar o contador do arquivo existente
    const data = fs.readFileSync(counterFilePath, 'utf-8');
    const parsedData = JSON.parse(data);
    
    if (typeof parsedData.ticketCounter === 'number') {
      console.log('Arquivo "ticketCounter.json" carregado com sucesso.');
      return parsedData.ticketCounter;
    }

    // Caso o arquivo esteja corrompido, reescreve o arquivo com valor inicial
    const resetData = { ticketCounter: 1 };
    fs.writeFileSync(counterFilePath, JSON.stringify(resetData, null, 2));
    console.warn('Arquivo "ticketCounter.json" corrompido. Recriando...');
    return resetData.ticketCounter;
  } catch (error) {
    console.error('Erro ao carregar o contador:', error);
    return 1; // Valor padrão em caso de falha
  }
}

// Função para salvar o contador de tickets
function saveCounter(counter) {
  try {
    const data = { ticketCounter: counter };
    fs.writeFileSync(counterFilePath, JSON.stringify(data, null, 2));
    console.log(`Contador de tickets atualizado para: ${counter}`);
  } catch (error) {
    console.error('Erro ao salvar o contador:', error);
  }
}

// Carregar o contador inicial
let ticketCounter = loadOrCreateCounter();

// Evento para interações
const canalFechamentoID = '1261467601712976015'; // Substitua pelo ID do canal específico

client.on('interactionCreate', async (interaction) => {
  if (interaction.isStringSelectMenu()) {
    if (interaction.customId === 'painel_ticket') {
      const selectedOption = interaction.values[0];

      const modal = new Discord.ModalBuilder()
        .setCustomId('ticket_modal')
        .setTitle('Detalhes do Ticket')
        .addComponents(
          new Discord.ActionRowBuilder().addComponents(
            new Discord.TextInputBuilder()
              .setCustomId('ticket_details')
              .setLabel('Detalhes:')
              .setStyle(Discord.TextInputStyle.Paragraph)
              .setRequired(true)
          )
        );
      await interaction.showModal(modal);

      interaction.user.ticketOption = selectedOption;
    }
  } else if (interaction.isModalSubmit()) {
    if (interaction.customId === 'ticket_modal') {
      const details = interaction.fields.getTextInputValue('ticket_details');
      const selectedOption = interaction.user.ticketOption;
      let categoryID, footerText, embedTitle, ticketName;

      switch (selectedOption) {
        case 'opc1':
          categoryID = '1260674791166316716'; // ID da categoria de Suporte Servidor
          footerText = 'Suporte Servidor';
          embedTitle = 'Novo Ticket - Suporte Servidor';
          ticketName = 'Ticket-Servidor';
          break;
        case 'opc2':
          categoryID = '1260674791166316716'; // ID da categoria de Suporte Financeiro
          footerText = 'Suporte Financeiro';
          embedTitle = 'Novo Ticket - Suporte Financeiro';
          ticketName = 'Ticket-Financeiro';
          break;
        case 'opc3':
          categoryID = '1260674791166316716'; // ID da categoria de Suporte Discord
          footerText = 'Suporte Discord';
          embedTitle = 'Novo Ticket - Suporte Discord';
          ticketName = 'Ticket-Discord';
          break;
        default:
          return interaction.reply({ content: 'Opção inválida!', ephemeral: true });
      }

      let categoryChannel = interaction.guild.channels.cache.get(categoryID);

      if (!categoryChannel) {
        categoryChannel = await interaction.guild.channels.create({
          name: footerText,
          type: Discord.ChannelType.GuildCategory,
        });
      }

      const ticketChannelName = `${ticketName}-${ticketCounter}`;
      ticketCounter++; // Incrementa o contador
      saveCounter(ticketCounter); // Salva o contador no arquivo

      const newChannel = await interaction.guild.channels.create({
        name: ticketChannelName,
        type: Discord.ChannelType.GuildText,
        parent: categoryChannel.id,
        permissionOverwrites: [
          {
            id: interaction.guild.id,
            deny: [Discord.PermissionsBitField.Flags.ViewChannel],
          },
          {
            id: interaction.user.id,
            allow: [
              Discord.PermissionsBitField.Flags.ViewChannel,
              Discord.PermissionsBitField.Flags.SendMessages,
              Discord.PermissionsBitField.Flags.AttachFiles,
              Discord.PermissionsBitField.Flags.EmbedLinks,
              Discord.PermissionsBitField.Flags.AddReactions,
            ],
          },
          {
            id: '1313843324087435317', // Equipe Staff
            allow: [
              Discord.PermissionsBitField.Flags.ViewChannel,
              Discord.PermissionsBitField.Flags.SendMessages,
            ],
          },
          {
            id: '1289962723731443837', // Equipe Discord
            allow: [
              Discord.PermissionsBitField.Flags.ViewChannel,
              Discord.PermissionsBitField.Flags.SendMessages,
            ],
          },
        ],
      });

      newChannel.ticketOwner = interaction.user;

      await interaction.reply({ content: `✅ Olá ${interaction.user}, seu ticket foi aberto em ${newChannel}!`, ephemeral: true });

      const embed = new Discord.EmbedBuilder()
        .setColor("8B0000")
        .setTitle(embedTitle)
        .setDescription(`Olá ${interaction.user}, você abriu um ticket com os seguintes detalhes:\n\n**Detalhes:** \`${details}\`\n\nAguarde até que um administrador superior veja seu ticket!\n**EVITE MARCAÇÕES!**`)
        .setFooter({ iconURL: client.user.displayAvatarURL(), text: footerText })
        .setTimestamp()
        .setThumbnail(client.user.displayAvatarURL());

      const botao = new Discord.ActionRowBuilder().addComponents(
        new Discord.ButtonBuilder()
          .setCustomId('fechar_ticket')
          .setLabel('Fechar Ticket')
          .setEmoji('🔒')
          .setStyle(Discord.ButtonStyle.Danger)
      );

      newChannel.send({ embeds: [embed], content: `<@&1313843324087435317> - <@&1289962723731443837>`, components: [botao] }).then(m => {
        m.pin();
      });
    }
  } else if (interaction.isButton()) {
    if (interaction.customId === 'fechar_ticket') {
      try {
        await interaction.deferUpdate(); // Mantém a interação válida enquanto gera o transcript
        const filePath = await gerarTranscript(interaction.channel);

        const ticketOwner = interaction.channel.ticketOwner;

        const embed = new Discord.EmbedBuilder()
          .setColor("#FF0000")
          .setTitle("Ticket Encerrado")
          .addFields(
            { name: "Usuário", value: `${ticketOwner}`, inline: true },
            { name: "ID", value: `${ticketOwner.id}`, inline: true },
            { name: "Encerrado por", value: `${interaction.user}`, inline: true },
            { name: "Ticket", value: `${interaction.channel.name}`, inline: true },
            { name: "Servidor", value: interaction.guild.name, inline: true },
            { name: "Departamento", value: "Suporte", inline: true }
          )
          .setFooter({ text: `${interaction.channel.name} • ${interaction.guild.name} • ${new Date().toLocaleString()}` })
          .setTimestamp();

        // Envia a embed e o transcript para o DM do usuário que abriu o ticket
        const dmChannel = await ticketOwner.createDM();
        await dmChannel.send({ embeds: [embed], files: [filePath] });

        // Envia a embed e o transcript para o canal específico no servidor
        const canalFechamento = interaction.guild.channels.cache.get(canalFechamentoID);
        if (canalFechamento) {
          await canalFechamento.send({ embeds: [embed], files: [filePath] });
        } else {
          console.error("Canal de fechamento não encontrado.");
        }

        await interaction.followUp({ content: `Olá ${interaction.user}, este ticket será excluído em 5 segundos...`, ephemeral: true });

        // Exclui o canal após 5 segundos
        setTimeout(() => {
          interaction.channel.delete().catch(e => console.error(e));
        }, 5000);
      } catch (error) {
        console.error(error);
        await interaction.followUp({ content: 'Ocorreu um erro ao fechar o ticket. Tente novamente.', ephemeral: true });
      }
    }
  }
});
const dataDirInscricao = path.join(__dirname, 'data/inscricaoData'); // Novo diretório para os dados de inscrição
const counterFilePathInscricao = path.join(dataDirInscricao, 'inscricaoCounter.json'); // Novo nome de arquivo

// Função para carregar ou criar o contador de inscrições
function loadOrCreateInscricaoCounter() {
  try {
    // Verificar se o arquivo de contador existe
    if (!fs.existsSync(counterFilePathInscricao)) {
      // Criar diretório e arquivo caso não existam
      if (!fs.existsSync(dataDirInscricao)) {
        fs.mkdirSync(dataDirInscricao, { recursive: true });
        console.log('Diretório "inscricaoData" criado com sucesso.');
      }

      // Inicializa o arquivo de contador de inscrição
      const initialData = { inscricaoCounter: 1 };
      fs.writeFileSync(counterFilePathInscricao, JSON.stringify(initialData, null, 2));
      console.log('Arquivo "inscricaoCounter.json" criado com sucesso com o valor inicial.');
      return initialData.inscricaoCounter;
    }

    // Carregar o contador do arquivo existente
    const data = fs.readFileSync(counterFilePathInscricao, 'utf-8');
    const parsedData = JSON.parse(data);

    if (typeof parsedData.inscricaoCounter === 'number') {
      console.log('Arquivo "inscricaoCounter.json" carregado com sucesso.');
      return parsedData.inscricaoCounter;
    }

    // Caso o arquivo esteja corrompido, reescreve o arquivo com valor inicial
    const resetData = { inscricaoCounter: 1 };
    fs.writeFileSync(counterFilePathInscricao, JSON.stringify(resetData, null, 2));
    console.warn('Arquivo "inscricaoCounter.json" corrompido. Recriando...');
    return resetData.inscricaoCounter;
  } catch (error) {
    console.error('Erro ao carregar o contador de inscrição:', error);
    return 1; // Valor padrão em caso de falha
  }
}

// Função para salvar o contador de inscrições
function saveInscricaoCounter(counter) {
  try {
    const data = { inscricaoCounter: counter };
    fs.writeFileSync(counterFilePathInscricao, JSON.stringify(data, null, 2));
    console.log(`Contador de inscrição atualizado para: ${counter}`);
  } catch (error) {
    console.error('Erro ao salvar o contador de inscrição:', error);
  }
}

// Carregar o contador inicial de inscrição
let inscricaoCounter = loadOrCreateInscricaoCounter();

// Evento para interações
client.on('interactionCreate', async (interaction) => {
  if (interaction.isButton()) {
    if (interaction.customId === 'fechar_inscricao_ticket') {
      const ticketOwner = interaction.channel.permissionOverwrites.cache.find(
        (perm) => perm.allow.has(Discord.PermissionsBitField.Flags.ViewChannel) && perm.id !== interaction.guild.id
      ).id;

      const user = await interaction.guild.members.fetch(ticketOwner);

      const embed = new Discord.EmbedBuilder()
        .setColor("#FF0000")
        .setTitle("Inscrição Encerrada")
        .addFields(
          { name: "Usuário", value: `${user}`, inline: true },
          { name: "ID", value: `${user.id}`, inline: true },
          { name: "Encerrado por", value: `${interaction.user}`, inline: true }
        )
        .setFooter({ text: `Inscrição - ${interaction.guild.name}` })
        .setTimestamp();

      // Envia o resumo no canal de inscrições
      const canalInscricao = interaction.guild.channels.cache.get(canalInscricaoID);
      if (canalInscricao) {
        await canalInscricao.send({ embeds: [embed] });
      }

      await interaction.reply({ content: `Este ticket será excluído em 5 segundos...`, ephemeral: true });
      setTimeout(() => interaction.channel.delete(), 5000);
    }
  }
});

// Evento customizado para criar o canal do ticket de inscrição
client.on('inscricaoCreate', async (interaction, { nick, link }) => {
  const categoryID = '1268737619790135440'; // ID da categoria de tickets de inscrição

  // Criar o canal do ticket de inscrição
  const newChannel = await interaction.guild.channels.create({
    name: `youtuber-${inscricaoCounter++}`,
    type: Discord.ChannelType.GuildText,
    parent: categoryID,
    permissionOverwrites: [
      {
        id: interaction.guild.id,
        deny: [Discord.PermissionsBitField.Flags.ViewChannel],
      },
      {
        id: interaction.user.id,
        allow: [
          Discord.PermissionsBitField.Flags.ViewChannel,
          Discord.PermissionsBitField.Flags.SendMessages,
          Discord.PermissionsBitField.Flags.AttachFiles,
          Discord.PermissionsBitField.Flags.EmbedLinks,
          Discord.PermissionsBitField.Flags.AddReactions,
        ],
      },
    ],
  });

  // Criar embed com as informações de inscrição
  const embed = new Discord.EmbedBuilder()
    .setColor("#CD5C5C")
    .setTitle("Inscrição Youtuber")
    .setDescription(`**Nick:** ${nick}\n**Link:** [Clique aqui](${link})`)
    .setFooter({ text: `Inscrição criada por ${interaction.user.tag}` })
    .setTimestamp();

  // Botão de fechar ticket
  const closeButton = new Discord.ActionRowBuilder().addComponents(
    new Discord.ButtonBuilder()
      .setCustomId('fechar_inscricao')
      .setLabel('Fechar Inscrição')
      .setEmoji('🔒')
      .setStyle(Discord.ButtonStyle.Danger)
  );

  // Enviar a embed e o botão no novo canal
  await newChannel.send({ embeds: [embed], components: [closeButton], content: `<@&1260674665177681951>` });

  // Salvar o contador de inscrição após a criação do ticket
  saveInscricaoCounter(inscricaoCounter);

  await interaction.followUp({
    content: `✅ Olá ${interaction.user}, seu ticket de inscrição foi criado em ${newChannel}!`,
    ephemeral: true,
  });
});