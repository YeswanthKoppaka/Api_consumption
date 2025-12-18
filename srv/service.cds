using {CUSTOMERRETURN as CR} from './external/CUSTOMERRETURN';

service BusinessService {
    entity CustomerReturn as Projection on CR.CustomerReturn;
}