from datetime import datetime, timedelta

def get_current_week_dates():
    today = datetime.today().date()
    start_of_week = today - timedelta(days=today.weekday() + 1)  # Sunday of this week
    return [(start_of_week + timedelta(days=i)) for i in range(7)]  # List from Sunday to Saturday

# Example usage:
week_dates = get_current_week_dates()
print(week_dates)