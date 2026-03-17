from datetime import datetime, timedelta

def get_current_week():
    today = datetime.today()
    start_of_week = today - timedelta(days=today.weekday())  # Get Monday of current week
    week_dates = [(start_of_week + timedelta(days=i)).strftime('%Y-%m-%d') for i in range(7)]
    return week_dates

# Example usage
current_week_days = get_current_week()
print("Current Week Days:", current_week_days)
