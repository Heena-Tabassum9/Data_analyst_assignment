""" 1)Given number of minutes, convert it into human readable form.
Example :
130 becomes “2 hrs 10 minutes”
110 becomes “1hr 50minutes” """ 



# Function to convert minutes to hours and minutes
def convert_time(minutes):
    hours = minutes // 60
    remaining_minutes = minutes % 60

    
    if hours == 1:
        return f"{hours} hr {remaining_minutes} minutes"
    else:
        return f"{hours} hrs {remaining_minutes} minutes"


# Test cases
print(convert_time(130))  # Expected: 2 hrs 10 minutes
print(convert_time(110))  # Expected: 1 hr 50 minutes