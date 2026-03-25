/// Prefix for virtual recurring rows in [JournalEntry.id] (not persisted).
const String kSyntheticRecurringEntryPrefix = 'vrec:';

bool isSyntheticRecurringEntryId(String id) =>
    id.startsWith(kSyntheticRecurringEntryPrefix);
