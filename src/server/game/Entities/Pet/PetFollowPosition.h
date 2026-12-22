/* This file is part of TrinityCore; licensed under GPL version 2 or later. */
#ifndef TRINITY_PET_FOLLOW_POSITION_H
#define TRINITY_PET_FOLLOW_POSITION_H

#include "Common.h"
#include "PetDefines.h"

namespace PetFollowPosition
{
// Player pets (hunter pets and warlock demons alike) follow at the owner's left flank, 90 degrees from
// the facing, as on live. The guardian default PET_FOLLOW_ANGLE (straight behind) left warlock demons
// trailing directly behind the player and blocking the camera (Karrz1/ForeverCore#539). A summoned pet
// whose angle was set on purpose (not the default) keeps it.
inline float FollowAngle(PetType type, float inheritedAngle)
{
    if (type == HUNTER_PET || (type == SUMMON_PET && inheritedAngle == PET_FOLLOW_ANGLE))
        return PET_FOLLOW_ANGLE * 0.5f;
    return inheritedAngle;
}

struct Offset { float Distance; float Angle; };

inline Offset RecallOffset(PetType type, float followAngle)
{
    return type == HUNTER_PET ? Offset{ PET_FOLLOW_DIST, followAngle } : Offset{ 0.0f, 0.0f };
}
}

#endif
