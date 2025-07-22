import {Collection, Events, VoiceState} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../../commands';
import {Action} from '../../actions';
import {Event} from '../index';

export default class _ implements Event {
    client: Client;
    name: Events = Events.VoiceStateUpdate;
    actions: Collection<string, Action>;
    commands: Collection<string, Command>;

    constructor(client: Client, commands: Collection<string, Command>, actions: Collection<string, Action>) {
        this.client = client;
        this.actions = actions;
        this.commands = commands;
    }

    async run(args: any[]): Promise<void> {
        let [ oldstate, _ ]: [ VoiceState, VoiceState ] = args as [ VoiceState, VoiceState ];

        let name = oldstate.member?.displayName.toString();

        if (oldstate.channel?.parentId == '1157588154233126932' && oldstate.channel?.name == name) {
            await oldstate.channel?.delete().catch(() => {});
        }
    }
}