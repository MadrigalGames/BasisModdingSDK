// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::navmesh_runtime;
import basis;
import basis::bindings;

constset NavMeshQueryResult : int
{
	OK = 0,
	OK_IGNORING_SOFT_OBSTACLES = 1,
	IN_PROGRESS = 2,
	COULD_NOT_FIND_POLYGON = 3,
	COULD_NOT_FIND_PATH = 4,
	ERROR = 5,
	INVALID_NAV_MESH = 6,
}

constset NavMeshID : uint
{
	MAIN = 0,
	AUX1 = 1,
	AUX2 = 2,
	AUX3 = 3,
	AUX4 = 4,
}

constset NavMeshAreaType : uint
{
	NULL = 0, // Must match RC_NULL_AREA in Recast.h
	GROUND = 1,
	WATER = 2,
	ROAD = 3,
	DOOR = 4,
	GRASS = 5,
	JUMP = 6,
	ROAD_MINOR = 7,
	// Areas of this type force nav mesh into places where the agent radius erosion removed it.
	// This is an authoring type only, the forced nav mesh itself ends up as Walkable.
	FORCED = 62,
	WALKABLE = 63, // Must match RC_WALKABLE_AREA in Recast.h. This is the maximum allowed area ID.
}

const sz MAX_NAV_MESH_COUNT = NavMeshID::values.len;

alias NavMeshObstacleID = uint;
const NavMeshObstacleID INVALID_NAV_MESH_OBSTACLE_ID = 0xFFFFFFFF;

constset NavMeshObstacleType : uint
{
	HARD = 0, // An obstacle which cannot be ignored, such as a door, blocking the way.
	SOFT = 1, // An obstacle which can be ignored, if it is the only way to find a path.
}

//----------------------------------------------------

const sz MAX_AREA_COUNT = 64; // Must be the same as DT_MAX_AREAS in DetourNavMesh.h

struct NavMeshQueryFilter
{
	float[MAX_AREA_COUNT] areaCost; // Cost per area type.
	ushort includeFlags; // Flags for polygons that can be visited.
	ushort excludeFlags; // Flags for polygons that should not be visited.
}

fn void NavMeshQueryFilter.init(&self)
{
	self.areaCost[..] = 1.0f;
	self.includeFlags = 0xFFFF;
	self.excludeFlags = 0;
}

fn void NavMeshQueryFilter.toInterop(&self, InteropNavMeshQueryFilter* interopFilter)
{
	for (sz i = 0; i < MAX_AREA_COUNT; ++i)
	{
		interopFilter.areaCost[i] = self.areaCost[i];
	}
	interopFilter.includeFlags = self.includeFlags;
	interopFilter.excludeFlags = self.excludeFlags;
}

//----------------------------------------------------

// The path array size used by checkPath(), which discards the path itself.
const uint CHECK_PATH_ARRAY_SIZE @local = 128;

//----------------------------------------------------

// Queries.

fn bool hasNavMesh(NavMeshID navMeshID)
{
	return api::navMeshRuntime_hasNavMesh((uint)navMeshID);
}

// Finds a path from the start point to the end point, using the given parameters, and stores the result in pathArray.
fn NavMeshQueryResult findPath(NavMeshID navMeshID, Vec3 startPoint, Vec3 endPoint, Vec3[] pathArray, uint* pathLength, float searchBoxSize)
{
	NavMeshQueryFilter filter;
	filter.init();
	return findPathWithFilter(navMeshID, startPoint, endPoint, filter, pathArray, pathLength, searchBoxSize, {});
}

// Finds a path from the start point to the end point, using the given parameters, and stores the result in pathArray.
fn NavMeshQueryResult findPathWithFilter(
	NavMeshID navMeshID,
	Vec3 startPoint,
	Vec3 endPoint,
	NavMeshQueryFilter filter,
	Vec3[] pathArray,
	uint* pathLength,
	float searchBoxSize,
	NavMeshObstacleID[] ignoredSoftObstacles)
{
	if (!hasNavMesh(navMeshID))
	{
		return NavMeshQueryResult.INVALID_NAV_MESH;
	}

	InteropNavMeshQueryFilter interopFilter;
	filter.toInterop(&interopFilter);

	return (NavMeshQueryResult)api::navMeshRuntime_findPath(
		(uint)navMeshID,
		&startPoint,
		&endPoint,
		&interopFilter,
		pathArray.ptr,
		(uint)pathArray.len,
		pathLength,
		searchBoxSize,
		ignoredSoftObstacles.len > 0 ? ignoredSoftObstacles.ptr : null,
		(uint)ignoredSoftObstacles.len);
}

// Same as findPath() but only checks if a path exists and returns its length.
fn NavMeshQueryResult checkPath(NavMeshID navMeshID, Vec3 startPoint, Vec3 endPoint, uint* pathLength, float searchBoxSize)
{
	NavMeshQueryFilter filter;
	filter.init();
	return checkPathWithFilter(navMeshID, startPoint, endPoint, filter, pathLength, searchBoxSize, {});
}

// Same as findPathWithFilter() but only checks if a path exists and returns its length.
fn NavMeshQueryResult checkPathWithFilter(
	NavMeshID navMeshID,
	Vec3 startPoint,
	Vec3 endPoint,
	NavMeshQueryFilter filter,
	uint* pathLength,
	float searchBoxSize,
	NavMeshObstacleID[] ignoredSoftObstacles)
{
	Vec3[CHECK_PATH_ARRAY_SIZE] pathArray;
	return findPathWithFilter(navMeshID, startPoint, endPoint, filter, pathArray[..], pathLength, searchBoxSize, ignoredSoftObstacles);
}

fn NavMeshQueryResult findClosestPointOnNavMesh(NavMeshID navMeshID, Vec3 center, Vec3* result, float searchBoxSize)
{
	if (!hasNavMesh(navMeshID))
	{
		return NavMeshQueryResult.INVALID_NAV_MESH;
	}

	Vec3 found;
	NavMeshQueryResult queryResult = (NavMeshQueryResult)api::navMeshRuntime_findClosestPointOnNavMesh((uint)navMeshID, &center, &found, searchBoxSize);

	if (queryResult == NavMeshQueryResult.OK || queryResult == NavMeshQueryResult.OK_IGNORING_SOFT_OBSTACLES)
	{
		*result = found;
	}

	return queryResult;
}

fn NavMeshQueryResult findRandomPointAroundCircle(NavMeshID navMeshID, Vec3 center, float maxRadius, Vec3* result, float searchBoxSize)
{
	if (!hasNavMesh(navMeshID))
	{
		return NavMeshQueryResult.INVALID_NAV_MESH;
	}

	Vec3 found;
	NavMeshQueryResult queryResult = (NavMeshQueryResult)api::navMeshRuntime_findRandomPointAroundCircle((uint)navMeshID, &center, maxRadius, &found, searchBoxSize);

	if (queryResult == NavMeshQueryResult.OK || queryResult == NavMeshQueryResult.OK_IGNORING_SOFT_OBSTACLES)
	{
		*result = found;
	}

	return queryResult;
}

fn bool overlapsNavMesh(NavMeshID navMeshID, Vec3 center, Vec3 searchBoxSize)
{
	NavMeshQueryFilter filter;
	filter.init();
	return overlapsNavMeshWithFilter(navMeshID, center, filter, searchBoxSize);
}

fn bool overlapsNavMeshWithFilter(NavMeshID navMeshID, Vec3 center, NavMeshQueryFilter filter, Vec3 searchBoxSize)
{
	if (!hasNavMesh(navMeshID))
	{
		return false;
	}

	InteropNavMeshQueryFilter interopFilter;
	filter.toInterop(&interopFilter);

	return api::navMeshRuntime_overlapsNavMesh((uint)navMeshID, &center, &interopFilter, &searchBoxSize) == 1;
}

//----------------------------------------------------

// Obstacles.

fn NavMeshObstacleID addObstacle(NavMeshID navMeshID, float radius, NavMeshObstacleType obstacleType, Vec3 initialPosition, Vec3 initialLinearVelocity)
{
	return api::navMeshRuntime_addObstacle((uint)navMeshID, radius, (uint)obstacleType, &initialPosition, &initialLinearVelocity);
}

fn void updateObstacle(NavMeshID navMeshID, NavMeshObstacleID obstacleID, Vec3 position, Vec3 linearVelocity)
{
	api::navMeshRuntime_updateObstacle((uint)navMeshID, obstacleID, &position, &linearVelocity);
}

fn void removeObstacle(NavMeshID navMeshID, NavMeshObstacleID obstacleID)
{
	api::navMeshRuntime_removeObstacle((uint)navMeshID, obstacleID);
}
