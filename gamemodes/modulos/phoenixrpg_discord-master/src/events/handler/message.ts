import {Collection, Events, Message} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../../commands';
import {Action} from '../../actions';
import * as process from 'process';
import {Event} from '../index';

export default class _ implements Event {
    client: Client;
    name: Events = Events.MessageCreate;
    actions: Collection<string, Action>;
    commands: Collection<string, Command>;

    constructor(client: Client, commands: Collection<string, Command>, actions: Collection<string, Action>) {
        this.client = client;
        this.actions = actions;
        this.commands = commands;
    }

    async run(args: any[]): Promise<void> {
        let [ message ]: [ Message ] = args as [ Message ];

        if (message.guildId != process.env.GUILD_ID)
            return;

        if (message.channelId == '1142664796899119114')
            message.delete().catch(() => {});

        if (message.channelId == '1137090704284332113') {
            await message.react('1142616170017599529');
            await message.react('1142616168214040599');
        }
    }
}