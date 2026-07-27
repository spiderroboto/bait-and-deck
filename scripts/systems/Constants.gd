extends Node

# ============ GAME BALANCE CONSTANTS ============

# Starting values
const STARTING_POINTS: int = 0
const STARTING_MONEY: int = 0

# Hook/Line settings
const HOOK_SPEED: float = 230.0
const HOOK_ROTATION_SPEED: float = 3.0
const LINE_ATTACH_OFFSET: Vector2 = Vector2(6.5, -12.6)
const LINE_COLLISION_CHECK_DISTANCE: float = 12.0
const LINE_COLLISION_MIN_POINTS: int = 6

# Fish settings
const FISH_MIN_SPEED: float = 50.0
const FISH_MAX_SPEED: float = 120.0
const FISH_CATCH_DISTANCE: float = 35.0
const BASE_FISH_PAYOUT: int = 1

# Screen boundaries
const SCREEN_BOUNDARY_PADDING: float = 16.0

# ============ UPGRADE COSTS (base, doubles each purchase) ============
const CARD_BASE_COST: int = 3
