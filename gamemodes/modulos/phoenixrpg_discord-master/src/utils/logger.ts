import {Logger} from 'tslog';

const log = new Logger();

const bindLogFunction = (logFunction: (...args: any[]) => void) =>
    logFunction.bind(log) as (...args: any[]) => void;

export const info = bindLogFunction(log.info);
export const fatal = bindLogFunction(log.fatal);
export const error = bindLogFunction(log.error);