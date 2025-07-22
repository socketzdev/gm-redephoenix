import {SlashCommand} from './utils/slashcommand';
import {Client} from './structures/client';
import {Commands} from './commands';
import {Actions} from './actions';
import {Events} from './events';
import process from 'process';
import 'dotenv/config'

process.env.TZ = 'America/Sao_Paulo';
process.traceDeprecation = false;

process.on('uncaughtException', (err) => {
    console.error(err);
});

process.on('unhandledRejection', (err) => {
    console.error(err);
});

process.on('warning', (_) => {});

(async () => {
    const client = new Client();

    await client.await();

    let commands = new Commands();

    await commands.init(client);

    new SlashCommand(commands.getCommands());

    let actions = new Actions();

    await actions.init(client);

    let events = new Events();

    await events.init(client, commands.getCommands(), actions.getActions());
})();

