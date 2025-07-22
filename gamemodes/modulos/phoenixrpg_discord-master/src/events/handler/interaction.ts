import {
    BaseInteraction,
    ButtonInteraction,
    ChatInputCommandInteraction,
    Collection,
    Events,
    ModalSubmitInteraction
} from 'discord.js';
import {Client} from '../../structures/client';
import {Command} from '../../commands';
import {Action} from '../../actions';
import {Event} from '../index';

export default class _ implements Event {
    client: Client;
    actions: Collection<string, Action>;
    commands: Collection<string, Command>;
    name: Events = Events.InteractionCreate;

    constructor(client: Client, commands: Collection<string, Command>, actions: Collection<string, Action>) {
        this.client = client;
        this.actions = actions;
        this.commands = commands;
    }

    async run(args: any[]): Promise<void> {
        let [ base ]: [ BaseInteraction ] = args as [ BaseInteraction ];

        try {
            if (base.isChatInputCommand()) {
                let interaction = base as ChatInputCommandInteraction;

                if (!this.commands.has(interaction.commandName))
                    return;

                this.commands.get(interaction.commandName)?.run(interaction);
            } else if (base.isButton()) {
                let button = base as ButtonInteraction;

                if (!this.actions.has(button.customId))
                    return;

                this.actions.get(button.customId)?.run(button);
            } else if (base.isModalSubmit()) {
                let button = base as ModalSubmitInteraction;

                if (!this.actions.has(button.customId))
                    return;

                this.actions.get(button.customId)?.run(button);
            }
        } catch (e) {
            console.error(e);
        }
    }
}