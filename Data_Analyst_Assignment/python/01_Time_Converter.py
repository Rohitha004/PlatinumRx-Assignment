def convert_minutes(total_minutes):
    hours = total_minutes // 60
    minutes = total_minutes % 60
    if hours == 0:
        return f"{minutes} minutes"
    elif minutes == 0:
        return f"{hours} hrs"
    else:
        return f"{hours} hrs {minutes} minutes"

print(convert_minutes(130))
print(convert_minutes(110))
print(convert_minutes(60))
print(convert_minutes(45))

user_input = int(input("Enter minutes: "))
print(convert_minutes(user_input))