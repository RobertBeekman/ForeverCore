/*
 * ForeverBot Creator - Created by Tempritscher (OxideGer)
 * Records made for one account's client only (the Creator's exact preview): CMSG_DB_QUERY_BULK answers them before the
 * stores do. Data in hotfix row form (as DB2StorageBase::WriteRecord writes it).
 */
#ifndef TRINITYCORE_PRIVATE_DB_RECORDS_H
#define TRINITYCORE_PRIVATE_DB_RECORDS_H

#include "Define.h"
#include <optional>
#include <vector>

namespace PrivateDbRecords
{
    TC_GAME_API void Set(uint32 accountId, uint32 tableHash, uint32 recordId, std::vector<uint8> data);
    TC_GAME_API std::optional<std::vector<uint8>> Get(uint32 accountId, uint32 tableHash, uint32 recordId);
    TC_GAME_API void Clear(uint32 accountId);
}

#endif
