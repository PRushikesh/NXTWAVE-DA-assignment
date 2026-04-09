def convert_to_readable(total_minutes):
    # Calculate hours and remaining minutes
    hours = total_minutes // 60
    minutes = total_minutes % 60
    
    # Handle singular/plural formatting
    h_label = "hr" if hours == 1 else "hrs"
    m_label = "minute" if minutes == 1 else "minutes"
    
    # Combine and return the string
    if hours > 0:
        return f"{hours} {h_label} {minutes} {m_label}"
    else:
        return f"{minutes} {m_label}"

# Example Usage:
print(convert_to_readable(130))  # Output: 2 hrs 10 minutes
print(convert_to_readable(110))  # Output: 1 hr 50 minutes