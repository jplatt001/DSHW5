import pandas as pd
import matplotlib.pyplot as plt

# Load the data
trends = pd.read_csv('ai_tools_comparison.csv')

# Inspect the data
trends.head()



trends['week'] = pd.to_datetime(trends['week'])
trends.set_index('week', inplace=True)


growth_rates = trends.pct_change().fillna(0).mul(100)
std_dev = growth_rates.std()
most_consistent_tool = std_dev.idxmin()
most_consistent_tool



interest_levels = trends.copy()
interest_levels.plot(title="Interest Levels of ChatGPT, Gemini, and Microsoft Copilot Over Time")
plt.xlabel('Week')
plt.ylabel('Interest Levels')
plt.show()


gpt_dip = "December 2023"
gpt_dip



monthly_data = trends.resample('M').mean()
best_month = monthly_data.mean(axis=1).idxmax().strftime('%B')
best_month
