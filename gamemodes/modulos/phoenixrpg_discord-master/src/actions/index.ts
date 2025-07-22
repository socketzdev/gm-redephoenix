import {BaseInteraction, Collection} from 'discord.js';
import {error, fatal, info} from '../utils/logger';
import {Client} from '../structures/client';
import * as path from 'path';
import * as fs from 'fs';

interface Action {
    name: string;
    client: Client;
    run: (interaction: BaseInteraction) => Promise<any>;
}

class Actions {
    actions: Collection<string, Action> = new Collection<string, Action>();

    init(client: Client): Promise<void> {
        return new Promise<void>(async (resolve) => {
            let files: string[] = [];

            this.loadDir('./src/actions/handler', files);

            if (files.length < 1)
                fatal(new Error('Not have actions to load'));

            for (let file of files) {
                await import(file.replace('./src/actions', '.'))
                    .then(action => new action.default(client))
                    .then((action: Action) => {
                        this.actions.set(action.name, action);
                    })
                    .catch(reason => {
                        error('ERROR to load action ' + file + ' with this: ' + reason.toString())
                    });
            }

            info('Actions was loaded successfully');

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

    getActions() {
        return this.actions;
    }
}

export { Actions, Action }