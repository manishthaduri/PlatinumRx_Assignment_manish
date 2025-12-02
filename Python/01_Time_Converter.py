minutes = int(input("Enter minutes: "))
hours = minutes // 60
mins = minutes % 60
print(f"{hours} hrs {mins} minutes" if hours > 1 else f"{hours}hr {mins}minutes")
