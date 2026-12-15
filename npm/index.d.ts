declare module '@apiverve/sportsteams' {
  export interface sportsteamsOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface sportsteamsResponse {
    status: string;
    error: string | null;
    data: SportsTeamsData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface SportsTeamsData {
      query:    null | string;
      league:   null;
      count:    number | null;
      teams:    Team[];
      dataAsOf: Date | null;
  }
  
  interface Team {
      id:          null | string;
      name:        null | string;
      league:      null | string;
      leagueName:  null | string;
      sport:       null | string;
      city:        null | string;
      venue:       null | string;
      founded:     number | null;
      description: null | string;
      capacity:    number | null;
      website:     null | string;
      nicknames:   (null | string)[];
  }

  export default class sportsteamsWrapper {
    constructor(options: sportsteamsOptions);

    execute(callback: (error: any, data: sportsteamsResponse | null) => void): Promise<sportsteamsResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: sportsteamsResponse | null) => void): Promise<sportsteamsResponse>;
    execute(query?: Record<string, any>): Promise<sportsteamsResponse>;
  }
}
