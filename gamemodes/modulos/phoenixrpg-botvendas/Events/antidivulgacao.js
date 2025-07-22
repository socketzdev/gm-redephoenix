const client = require('../index');
const { EmbedBuilder, Colors } = require('discord.js');

// Expressão regular para detectar links
//const regexLinks = /(https?:\/\/[^\s]+)/g;

module.exports = {
    name: 'messageCreate',
    async execute(message) {
        try {
            if (!message.guild || message.author.bot || !message.content) return;

            const palavrasProibidas = ['paradox', 'redeparadox', 'rede paradox', 'shox'];
            const mensagemMinuscula = message.content.toLowerCase();
            const encontrouPalavraProibida = palavrasProibidas.some((palavra) =>
                mensagemMinuscula.includes(palavra)
            );

            // Verificação de links
            //const linksEncontrados = message.content.match(regexLinks);
            //const encontrouLink = linksEncontrados && linksEncontrados.length > 0;

            if (encontrouPalavraProibida) {
                // Deletar a mensagem enviada pelo usuário
                await message.delete();

                let avatar_bot = client.user.displayAvatarURL({ dynamic: true });
                const canalLogs = message.guild.channels.cache.get('1270441920866422845');
                if (canalLogs) {
                    // Criar embed
                    const embed = new EmbedBuilder()
                        .setTitle('🚨 Mensagem Proibida Deletada')
                        .setColor(Colors.Red) // Usando a constante de cor
                        .setThumbnail(avatar_bot)
                        .addFields(
                            { name: 'Usuário', value: `${message.author.tag} (<@${message.author.id}>)`, inline: true },
                            { name: 'ID Usuário', value: `**${message.author.id}**`, inline: true },
                            { name: 'Canal', value: `<#${message.channel.id}>`, inline: true }, // Canal clicável
                            { name: 'Mensagem', value: message.content || '*Mensagem vazia*', inline: false }
                        )
                        .setTimestamp();

                    // Se encontrar link, adicionar à embed
                    /*if (encontrouLink) {
                        embed.addFields({
                            name: 'Link Detectado',
                            value: linksEncontrados.join('\n'),
                            inline: false,
                        });
                    }*/

                    // Enviar o embed para o canal de logs
                    await canalLogs.send({ embeds: [embed] });
                }

                // Enviar mensagem privada ao autor da mensagem deletada
                try {
                    await message.author.send(
                        `Sua mensagem foi deletada no servidor **${message.guild.name}** por conter conteúdo proibido.`
                    );
                } catch (err) {
                    console.error('Erro ao enviar DM para o usuário:', err);
                }
            }
        } catch (error) {
            console.error('Erro no evento messageCreate:', error);
        }
    },
};
