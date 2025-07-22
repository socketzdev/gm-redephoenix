import {Collection, Events} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../../commands';
import {Action} from '../../actions';
import {Event} from '../index';

export default class _ implements Event {
    client: Client;
    name: Events = Events.Error;
    actions: Collection<string, Action>;
    commands: Collection<string, Command>;

    constructor(client: Client, commands: Collection<string, Command>, actions: Collection<string, Action>) {
        this.client = client;
        this.actions = actions;
        this.commands = commands;
    }

    async run(args: any[]): Promise<void> {
        let [ error ]: [ Error ] = args as [ Error ];

        console.error(error);
    }
}