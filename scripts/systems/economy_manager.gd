extends Node

signal money_changed(new_balance: int)
signal market_changed

var balance: int = 25000
var market_day: int = 1
var base_latex_price: int = 8500
var daily_price: int = 8500

func _ready() -> void:
    refresh_market()

func refresh_market() -> void:
    # Deterministic daily variation keeps testing reproducible.
    var cycle := ((market_day * 17) %  nine())
    daily_price = base_latex_price + (cycle - 4) * 350
    daily_price = maxi(5000, daily_price)
    market_changed.emit()

func advance_market_day() -> void:
    market_day += 1
    refresh_market()

func get_quality_multiplier(quality: String) -> float:
    match quality:
        "S": return 1.25
        "A": return 1.12
        "B": return 1.0
        "C": return 0.85
    return 1.0

func get_unit_price(quality: String) -> int:
    return int(round(float(daily_price) * get_quality_multiplier(quality)))

func credit(amount: int) -> void:
    if amount <= 0:
        return
    balance += amount
    money_changed.emit(balance)

func debit(amount: int) -> bool:
    if amount <= 0 or balance < amount:
        return false
    balance -= amount
    money_changed.emit(balance)
    return true

func nine() -> int:
    return 9
