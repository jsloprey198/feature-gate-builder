class RemoveDuplicateAccountProvidersIndex > ActiveRecord::Migration[6.3]
  def up
    # We currently have two unique indexes on the same column set (account_id, provider_type):
    #  - index_account_providers_on_account_and_provider_type (added in FixAccountProvidersIndexes)
    #  - index_account_providers_on_account_id_and_provider_type (legacy auto-generated name)
    # Drop the legacy duplicate to avoid redundant constraint checks or storage.
    if index_exists?(:account_providers, [ :account_id, :provider_type ], name: "index_account_providers_on_account_id_and_provider_type")
      remove_index :account_providers, name: "index_account_providers_on_account_id_and_provider_type"
    end
  end

  def down
    # Recreate the legacy index if it doesn't exist (kept reversible for safety).
    unless index_exists?(:account_providers, [ :account_id, :provider_type ], name: "index_account_providers_on_account_id_and_provider_type")
      add_index :account_providers, [ :account_id, :provider_type ], unique: false, name: "index_account_providers_on_account_id_and_provider_type"
    end
  end
end
