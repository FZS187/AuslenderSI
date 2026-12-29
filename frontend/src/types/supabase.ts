export type Json = string | number | boolean | null | { [key: string]: Json | undefined } | Json[]

export type Database = {
  public: {
    Tables: {
      baza_znanja_rag: {
        Row: {
          embedding: string | null
          id: string
          jezik: string
          naslov: string
          posodobljeno: string
          postopek_id: string | null
          vir_url: string
          vsebina: string
        }
        ComputedFields: never
        Insert: {
          embedding?: string | null
          id?: string
          jezik: string
          naslov: string
          posodobljeno?: string
          postopek_id?: string | null
          vir_url: string
          vsebina: string
        }
        Update: {
          embedding?: string | null
          id?: string
          jezik?: string
          naslov?: string
          posodobljeno?: string
          postopek_id?: string | null
          vir_url?: string
          vsebina?: string
        }
        Relationships: [
          {
            foreignKeyName: 'baza_znanja_rag_postopek_id_fkey'
            columns: ['postopek_id']
            isOneToOne: false
            referencedRelation: 'postopki'
            referencedColumns: ['id']
          },
        ]
      }
      dokumenti: {
        Row: {
          id: string
          kratek_opis: NonNullable<Json>
          naziv: NonNullable<Json>
          obrazec_url: string | null
          podroben_opis: NonNullable<Json>
          pristojna_ustanova: NonNullable<Json>
          zakljuci_korak_id: string | null
        }
        ComputedFields: never
        Insert: {
          id?: string
          kratek_opis: NonNullable<Json>
          naziv: NonNullable<Json>
          obrazec_url?: string | null
          podroben_opis: NonNullable<Json>
          pristojna_ustanova: NonNullable<Json>
          zakljuci_korak_id?: string | null
        }
        Update: {
          id?: string
          kratek_opis?: NonNullable<Json>
          naziv?: NonNullable<Json>
          obrazec_url?: string | null
          podroben_opis?: NonNullable<Json>
          pristojna_ustanova?: NonNullable<Json>
          zakljuci_korak_id?: string | null
        }
        Relationships: [
          {
            foreignKeyName: 'dokumenti_zakljuci_korak_fkey'
            columns: ['zakljuci_korak_id']
            isOneToOne: true
            referencedRelation: 'koraki'
            referencedColumns: ['id']
          },
        ]
      }
      drzave: {
        Row: {
          clanica_eu: boolean
          koda: string
        }
        ComputedFields: never
        Insert: {
          clanica_eu: boolean
          koda: string
        }
        Update: {
          clanica_eu?: boolean
          koda?: string
        }
        Relationships: []
      }
      korak_dokumenti: {
        Row: {
          dokument_id: string
          korak_id: string
          obvezen: boolean
          postopek_id: string
          vloga: string
        }
        ComputedFields: never
        Insert: {
          dokument_id: string
          korak_id: string
          obvezen?: boolean
          postopek_id: string
          vloga: string
        }
        Update: {
          dokument_id?: string
          korak_id?: string
          obvezen?: boolean
          postopek_id?: string
          vloga?: string
        }
        Relationships: [
          {
            foreignKeyName: 'korak_dokumenti_postopek_id_dokument_id_fkey'
            columns: ['postopek_id', 'dokument_id']
            isOneToOne: false
            referencedRelation: 'postopek_dokumenti'
            referencedColumns: ['postopek_id', 'dokument_id']
          },
          {
            foreignKeyName: 'korak_dokumenti_postopek_id_korak_id_fkey'
            columns: ['postopek_id', 'korak_id']
            isOneToOne: false
            referencedRelation: 'koraki'
            referencedColumns: ['postopek_id', 'id']
          },
        ]
      }
      koraki: {
        Row: {
          ciljna_skupina: string
          id: string
          naziv: NonNullable<Json>
          opis: NonNullable<Json>
          podroben_opis: NonNullable<Json>
          postopek_id: string
          ustanova_id: string | null
          vrstni_red: number
        }
        ComputedFields: never
        Insert: {
          ciljna_skupina?: string
          id?: string
          naziv: NonNullable<Json>
          opis: NonNullable<Json>
          podroben_opis?: NonNullable<Json>
          postopek_id: string
          ustanova_id?: string | null
          vrstni_red: number
        }
        Update: {
          ciljna_skupina?: string
          id?: string
          naziv?: NonNullable<Json>
          opis?: NonNullable<Json>
          podroben_opis?: NonNullable<Json>
          postopek_id?: string
          ustanova_id?: string | null
          vrstni_red?: number
        }
        Relationships: [
          {
            foreignKeyName: 'koraki_postopek_id_fkey'
            columns: ['postopek_id']
            isOneToOne: false
            referencedRelation: 'postopki'
            referencedColumns: ['id']
          },
          {
            foreignKeyName: 'koraki_ustanova_id_fkey'
            columns: ['ustanova_id']
            isOneToOne: false
            referencedRelation: 'ustanove'
            referencedColumns: ['id']
          },
        ]
      }
      opomniki: {
        Row: {
          dokument_id: string | null
          id: string
          kanal: string
          korak_id: string | null
          naslov: string
          opomba: string | null
          poslano: boolean
          postopek_id: string
          rok_ob: string
          rok_oddaje_ob: string | null
          uporabnik_id: string
        }
        ComputedFields: never
        Insert: {
          dokument_id?: string | null
          id?: string
          kanal: string
          korak_id?: string | null
          naslov: string
          opomba?: string | null
          poslano?: boolean
          postopek_id: string
          rok_ob: string
          rok_oddaje_ob?: string | null
          uporabnik_id?: string
        }
        Update: {
          dokument_id?: string | null
          id?: string
          kanal?: string
          korak_id?: string | null
          naslov?: string
          opomba?: string | null
          poslano?: boolean
          postopek_id?: string
          rok_ob?: string
          rok_oddaje_ob?: string | null
          uporabnik_id?: string
        }
        Relationships: [
          {
            foreignKeyName: 'opomniki_postopek_dokument_fkey'
            columns: ['postopek_id', 'dokument_id']
            isOneToOne: false
            referencedRelation: 'postopek_dokumenti'
            referencedColumns: ['postopek_id', 'dokument_id']
          },
          {
            foreignKeyName: 'opomniki_postopek_id_fkey'
            columns: ['postopek_id']
            isOneToOne: false
            referencedRelation: 'postopki'
            referencedColumns: ['id']
          },
          {
            foreignKeyName: 'opomniki_postopek_id_korak_id_fkey'
            columns: ['postopek_id', 'korak_id']
            isOneToOne: false
            referencedRelation: 'koraki'
            referencedColumns: ['postopek_id', 'id']
          },
          {
            foreignKeyName: 'opomniki_uporabnik_id_fkey'
            columns: ['uporabnik_id']
            isOneToOne: false
            referencedRelation: 'uporabniki'
            referencedColumns: ['id']
          },
        ]
      }
      postopek_dokumenti: {
        Row: {
          dokument_id: string
          polozaj_na_seznamu: number | null
          postopek_id: string
        }
        ComputedFields: never
        Insert: {
          dokument_id: string
          polozaj_na_seznamu?: number | null
          postopek_id: string
        }
        Update: {
          dokument_id?: string
          polozaj_na_seznamu?: number | null
          postopek_id?: string
        }
        Relationships: [
          {
            foreignKeyName: 'postopek_dokumenti_dokument_id_fkey'
            columns: ['dokument_id']
            isOneToOne: false
            referencedRelation: 'dokumenti'
            referencedColumns: ['id']
          },
          {
            foreignKeyName: 'postopek_dokumenti_postopek_id_fkey'
            columns: ['postopek_id']
            isOneToOne: false
            referencedRelation: 'postopki'
            referencedColumns: ['id']
          },
        ]
      }
      postopek_ustanove: {
        Row: {
          postopek_id: string
          ustanova_id: string
          vrstni_red: number
        }
        ComputedFields: never
        Insert: {
          postopek_id: string
          ustanova_id: string
          vrstni_red?: number
        }
        Update: {
          postopek_id?: string
          ustanova_id?: string
          vrstni_red?: number
        }
        Relationships: [
          {
            foreignKeyName: 'postopek_ustanove_postopek_id_fkey'
            columns: ['postopek_id']
            isOneToOne: false
            referencedRelation: 'postopki'
            referencedColumns: ['id']
          },
          {
            foreignKeyName: 'postopek_ustanove_ustanova_id_fkey'
            columns: ['ustanova_id']
            isOneToOne: false
            referencedRelation: 'ustanove'
            referencedColumns: ['id']
          },
        ]
      }
      postopki: {
        Row: {
          aktiven: boolean
          ciljna_skupina: string
          drzava_koda: string | null
          id: string
          ikona: string | null
          koda: string
          naziv: NonNullable<Json>
          opis: NonNullable<Json>
          vrstni_red: number
        }
        ComputedFields: never
        Insert: {
          aktiven?: boolean
          ciljna_skupina?: string
          drzava_koda?: string | null
          id?: string
          ikona?: string | null
          koda: string
          naziv: NonNullable<Json>
          opis: NonNullable<Json>
          vrstni_red: number
        }
        Update: {
          aktiven?: boolean
          ciljna_skupina?: string
          drzava_koda?: string | null
          id?: string
          ikona?: string | null
          koda?: string
          naziv?: NonNullable<Json>
          opis?: NonNullable<Json>
          vrstni_red?: number
        }
        Relationships: [
          {
            foreignKeyName: 'postopki_drzava_koda_fkey'
            columns: ['drzava_koda']
            isOneToOne: false
            referencedRelation: 'drzave'
            referencedColumns: ['koda']
          },
        ]
      }
      uporabnik_dokumenti: {
        Row: {
          dokument_id: string
          id: string
          pripravljeno: boolean
          pripravljeno_ob: string | null
          uporabnik_id: string
          vazi_do: string | null
        }
        ComputedFields: never
        Insert: {
          dokument_id: string
          id?: string
          pripravljeno?: boolean
          pripravljeno_ob?: string | null
          uporabnik_id?: string
          vazi_do?: string | null
        }
        Update: {
          dokument_id?: string
          id?: string
          pripravljeno?: boolean
          pripravljeno_ob?: string | null
          uporabnik_id?: string
          vazi_do?: string | null
        }
        Relationships: [
          {
            foreignKeyName: 'uporabnik_dokumenti_dokument_id_fkey'
            columns: ['dokument_id']
            isOneToOne: false
            referencedRelation: 'dokumenti'
            referencedColumns: ['id']
          },
          {
            foreignKeyName: 'uporabnik_dokumenti_uporabnik_id_fkey'
            columns: ['uporabnik_id']
            isOneToOne: false
            referencedRelation: 'uporabniki'
            referencedColumns: ['id']
          },
        ]
      }
      uporabnik_koraki: {
        Row: {
          id: string
          korak_id: string
          opravljeno: boolean
          opravljeno_ob: string | null
          uporabnik_id: string
        }
        ComputedFields: never
        Insert: {
          id?: string
          korak_id: string
          opravljeno?: boolean
          opravljeno_ob?: string | null
          uporabnik_id?: string
        }
        Update: {
          id?: string
          korak_id?: string
          opravljeno?: boolean
          opravljeno_ob?: string | null
          uporabnik_id?: string
        }
        Relationships: [
          {
            foreignKeyName: 'uporabnik_koraki_korak_id_fkey'
            columns: ['korak_id']
            isOneToOne: false
            referencedRelation: 'koraki'
            referencedColumns: ['id']
          },
          {
            foreignKeyName: 'uporabnik_koraki_uporabnik_id_fkey'
            columns: ['uporabnik_id']
            isOneToOne: false
            referencedRelation: 'uporabniki'
            referencedColumns: ['id']
          },
        ]
      }
      uporabnik_postopki: {
        Row: {
          postopek_id: string
          uporabnik_id: string
        }
        ComputedFields: never
        Insert: {
          postopek_id: string
          uporabnik_id?: string
        }
        Update: {
          postopek_id?: string
          uporabnik_id?: string
        }
        Relationships: [
          {
            foreignKeyName: 'uporabnik_postopki_postopek_id_fkey'
            columns: ['postopek_id']
            isOneToOne: false
            referencedRelation: 'postopki'
            referencedColumns: ['id']
          },
          {
            foreignKeyName: 'uporabnik_postopki_uporabnik_id_fkey'
            columns: ['uporabnik_id']
            isOneToOne: false
            referencedRelation: 'uporabniki'
            referencedColumns: ['id']
          },
        ]
      }
      uporabniki: {
        Row: {
          drzavljanstvo: string | null
          drzavljanstvo_tip: string | null
          email: string | null
          id: string
          jezik: string
          puno_ime: string | null
          push_token: string | null
          ustvarjeno: string
        }
        ComputedFields: never
        Insert: {
          drzavljanstvo?: string | null
          drzavljanstvo_tip?: string | null
          email?: string | null
          id?: string
          jezik?: string
          puno_ime?: string | null
          push_token?: string | null
          ustvarjeno?: string
        }
        Update: {
          drzavljanstvo?: string | null
          drzavljanstvo_tip?: string | null
          email?: string | null
          id?: string
          jezik?: string
          puno_ime?: string | null
          push_token?: string | null
          ustvarjeno?: string
        }
        Relationships: [
          {
            foreignKeyName: 'uporabniki_drzavljanstvo_fkey'
            columns: ['drzavljanstvo']
            isOneToOne: false
            referencedRelation: 'drzave'
            referencedColumns: ['koda']
          },
        ]
      }
      ustanove: {
        Row: {
          id: string
          ikona: string | null
          koda: string
          naziv: NonNullable<Json>
          opis: NonNullable<Json>
          vrstni_red: number
        }
        ComputedFields: never
        Insert: {
          id?: string
          ikona?: string | null
          koda: string
          naziv: NonNullable<Json>
          opis?: NonNullable<Json>
          vrstni_red?: number
        }
        Update: {
          id?: string
          ikona?: string | null
          koda?: string
          naziv?: NonNullable<Json>
          opis?: NonNullable<Json>
          vrstni_red?: number
        }
        Relationships: []
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      get_process_step_detail: {
        Args: {
          procedure_id: string
          requested_language?: string
          step_id: string
          target_group?: string
        }
        Returns: {
          dokumenti: Json
          id: string
          jezik: string
          podroben_opis: string
          sekcije: Json
          viri: Json
        }[]
      }
      get_process_step_overview: {
        Args: {
          procedure_id: string
          requested_language?: string
          target_group?: string
        }
        Returns: {
          id: string
          jezik: string
          naziv: string
          obvezen: boolean | null
          povzetek: string
          slug: string
          vrstni_red: number
        }[]
      }
      katalog_postopkov: {
        Args: { drzavljanstvo?: string; skupina?: string; ustanova?: string }
        Returns: {
          aktiven: boolean
          ciljna_skupina: string
          drzava_koda: string | null
          id: string
          ikona: string | null
          koda: string
          naziv: NonNullable<Json>
          opis: NonNullable<Json>
          vrstni_red: number
        }[]
        SetofOptions: {
          from: '*'
          to: 'postopki'
          isOneToOne: false
          isSetofReturn: true
        }
      }
      uskladi_profil_auth: {
        Args: { auth_email: string; metadata: Json; user_id: string }
        Returns: undefined
      }
    }
    Enums: {
      [_ in never]: never
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, '__InternalSupabase'>

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, 'public'>]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    keyof (DefaultSchema['Tables'] & DefaultSchema['Views']) | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions['schema']]['Tables'] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions['schema']]['Views'])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions['schema']]['Tables'] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions['schema']]['Views'])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema['Tables'] & DefaultSchema['Views'])
    ? (DefaultSchema['Tables'] & DefaultSchema['Views'])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    keyof DefaultSchema['Tables'] | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions['schema']]['Tables']
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions['schema']]['Tables'][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema['Tables']
    ? DefaultSchema['Tables'][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    keyof DefaultSchema['Tables'] | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions['schema']]['Tables']
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions['schema']]['Tables'][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema['Tables']
    ? DefaultSchema['Tables'][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    keyof DefaultSchema['Enums'] | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions['schema']]['Enums']
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions['schema']]['Enums'][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema['Enums']
    ? DefaultSchema['Enums'][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    keyof DefaultSchema['CompositeTypes'] | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions['schema']]['CompositeTypes']
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions['schema']]['CompositeTypes'][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema['CompositeTypes']
    ? DefaultSchema['CompositeTypes'][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {},
  },
} as const
