import {Collection, REST, Routes} from 'discord.js';
import {Command} from '../commands';
import * as process from 'process';
import {info} from './logger';

class SlashCommand {
    rest: REST = new REST().setToken(process.env.TOKEN as string);

    constructor(commands: Collection<string, Command>) {
        let data = [];

        for (let command of commands.values()) {
            data.push(command.options.toJSON())
        }

        (async () => {
            await this.rest.put(
                Routes.applicationGuildCommands(process.env.CLIENT_ID as string, process.env.GUILD_ID as string),
                { body: data },
            );

            info('Commands was updated successfully');
        })()

    }
}

export {
    SlashCommand
}