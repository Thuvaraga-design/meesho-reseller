import matplotlib.pyplot as plt

# Verified Ethnic Wear revenue data from monthly_category_revenue.csv
months = ["April", "May", "June"]
revenue = [104520.77, 185107.61, 76371.53]

plt.figure(figsize=(8, 5))
plt.ylim(0, 220000)

plt.plot(months, revenue, marker="o", linewidth=2)

plt.title("Ethnic Wear Revenue Trend (April–June)")
plt.xlabel("Month")
plt.ylabel("Revenue (₹)")
plt.grid(True)

# Display revenue values on the chart
for month, value in zip(months, revenue):
    plt.annotate(
        f"₹{value:,.0f}",
        (month, value),
        textcoords="offset points",
        xytext=(0, 10),
        ha="center"
    )

plt.tight_layout()

plt.savefig("ethnic_wear_trend.png", dpi=300)
plt.show()

# Regional contribution to Ethnic Wear revenue growth
regions = ["West", "Other Regions"]
contribution = [31.93, 68.07]

plt.figure(figsize=(8, 5))

plt.bar(regions, contribution)

plt.title("West Contribution to Ethnic Wear Revenue Growth")
plt.ylabel("Contribution (%)")

for region, value in zip(regions, contribution):
    plt.text(region, value + 1, f"{value:.2f}%", ha="center")

plt.tight_layout()

plt.savefig("west_growth_contribution.png", dpi=300)
plt.show()

# Reseller contribution to West Ethnic Wear revenue growth
resellers = ["RS019 & RS022", "Other Resellers"]
contribution = [58.65, 41.35]

plt.figure(figsize=(8, 5))

plt.bar(resellers, contribution)

plt.title("Reseller Contribution to West Ethnic Wear Revenue Growth")
plt.ylabel("Contribution (%)")

for reseller, value in zip(resellers, contribution):
    plt.text(reseller, value + 1, f"{value:.2f}%", ha="center")

plt.tight_layout()

plt.savefig("reseller_contribution.png", dpi=300)
plt.show()