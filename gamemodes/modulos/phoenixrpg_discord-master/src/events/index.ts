import {error, fatal, info} from '../utils/logger';
import {Client} from '../structures/client';
import {Collection} from 'discord.js';
import {Command} from '../commands';
import {Action} from '../actions';
import * as path from 'path';
import * as fs from 'fs';

interface Event {
    name: string;
    client: Client;
    run: (args: any[]) => Promise<void>;
    actions: Collection<string, Action>;
    commands: Collection<string, Command>;
}

class Events {
    init(client: Client, commands: Collection<string, Command>, actions: Collection<string, Action>): Promise<void> {
        return new Promise<void>(async (resolve) => {
            let files: string[] = [];

            this.loadDir('./src/events/handler', files);

            if (files.length < 1)
                fatal(new Error('Not have events to load'));

            for (let file of files) {
                await import(file.replace('./src/events', '.'))
                    .then(event => new event.default(client, commands, actions))
                    .then((event: Event) => {
                        client.on(event.name, async (...data) => {
                            await event.run(data);
                        });
                    })
                    .catch(reason => {
                        error('ERROR to load event ' + file + ' with this: ' + reason.toString())
                    });
            }

            info('Events was loaded successfully');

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
}

export { Events, Event }