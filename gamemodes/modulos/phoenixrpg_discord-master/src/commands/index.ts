import {ChatInputCommandInteraction, Collection, SlashCommandBuilder, SlashCommandOptionsOnlyBuilder} from 'discord.js';
import {error, fatal, info} from '../utils/logger';
import {Client} from '../structures/client';
import * as path from 'path';
import * as fs from 'fs';

interface Command {
    client: Client;
    options: SlashCommandBuilder | SlashCommandOptionsOnlyBuilder;
    run: (interaction: ChatInputCommandInteraction) => Promise<any>;
}

class Commands {
    commands: Collection<string, Command> = new Collection<string, Command>();

    init(client: Client): Promise<void> {
        return new Promise<void>(async (resolve) => {
            let files: string[] = [];

            this.loadDir('./src/commands/handler', files);

            if (files.length < 1)
                fatal(new Error('Not have commands to load'));


            for (let file of files) {
                await import(file.replace('./src/commands', '.'))
                    .then(command => new command.default(client))
                    .then((command: Command) => {
                        this.commands.set(command.options.name, command);
                    })
                    .catch(reason => {
                        error('ERROR to load command ' + file + ' with this: ' + reason.toString())
                    });
            }

            info('Commands was loaded successfully');

            resolve();
        });
    }

    loadDir(thePath: string, files: string[]) {
        let temp = fs.readdirSync(path.join(thePath));

        if (temp.length < 1)
            return;

        for (let file of temp) {
            let stat = fs.statSync(path.join(thePath + '/' + file));

            if (stat.isFile() && file.includes('.ts')) {
                files.push(thePath + '/' + file);
            } else if (stat.isDirectory()) {
                this.loadDir(path.join(thePath + '/' + file), files);
            }
        }
    }

    getCommands() {
        return this.commands;
    }
}

export { Commands, Command }