WACO RESTAURANT RECOMMENDER SYSTEM
=====================================================

This project develops a personalized restaurant recommendation system for the city of Waco, Texas, and its surrounding areas. The goal is to suggest dining options based on a user’s cuisine, price, and distance preferences, aligning the results with the client’s specific requirements.

[Google Colab link]
https://colab.research.google.com/drive/1K0eDEkfkLkqnaLFLFmPJardH2MbcVGlg?usp=sharing


OVERVIEW
-----------------------------------------------------
The Waco Restaurant Recommender is a Python-based system that generates restaurant suggestions tailored to user preferences. It integrates client feedback and manual data collection like Google reviews, and a weighted scoring algorithm to rank restaurants by relevance.

Recommendations are based on:
- Cuisine type preference
- Price level per meal
- Average review score
- Distance from Baylor University

The recommender is designed for flexibility, allowing users to explore restaurants that best fit their tastes and budgets.


OBJECTIVES
-----------------------------------------------------
1. Build a functional recommendation system for restaurants in Waco.
2. Compile restaurant data in the Waco-Baylor area.
3. Allow dynamic input of user preferences (cuisine, price, distance).
4. Develop a practical and interpretable tool for non-technical users.


CLIENT REQUIREMENTS
-----------------------------------------------------
Initial meeting notes with client:
- Focus exclusively on restaurants, not bars.
- Define “restaurant” broadly as any food-selling establishment.
- Include cuisine type, average review, price range, and distance metrics.
- Ensure usability for any user inputting preferences.

Follow-up refinements:
- Measure distances from Baylor University.
- Preference order: Mexican > Asian > Italian > American, but open to other cuisines being included.
- Exclude high-cost restaurants (over $20 per meal).
- Include restaurants within a 10-mile radius of Waco.
- Distance given minimal weight for ranking.


METHODOLOGY
-----------------------------------------------------
Dataset:
- Waco Restaurants Dataset.csv: custom restaurants dataset
(since no suitable dataset was publicly available, a custom dataset was compiled using the Waco Official Tourism Site, Google reviews, and Yelp)
Each restaurant entry includes:
- Name, cuisine, and average rating
- Price range and meal cost estimate
- Number of ratings
- Derived distance from Baylor University
All values were standardized for consistent comparison across attributes.

Pipeline:
1. Data Collection – Manually gathered restaurant information.
2. Preprocessing – Cleaned and standardized textual and numerical fields.
3. Integration – Combined tourism listings with Google Review ratings.
4. Exploratory Analysis – Reviewed distributions of cuisine, pricing, and review ratings.
5. Recommendation Output – Filtered restaurants based on client-defined criteria and presented results.


KEY FEATURES
-----------------------------------------------------
- Flexible framework easily adaptable for other cities or user preferences.
- Combination of manually curated data and verified public sources.
- Streamlined dataset integrating cuisine, price, rating, and location details.
- Practical implementation demonstrating applied data collection and cleaning.


DEPENDENCIES
-----------------------------------------------------
Python 3.x
Required libraries:
  - pandas
  - numpy
  - geopy
  - scikit-learn
  - matplotlib (optional for visualization)


HOW TO RUN
-----------------------------------------------------
1. Open waco_restaurant_recommender.ipynb in Google Colab.
2. Install required dependencies if not already available.
3. Mount Google Drive and load datasets:
       from google.colab import drive
       drive.mount('/content/drive')
       restaurants = pd.read_csv("/content/drive/My Drive/Colab Notebooks/Data/Waco Restaurants 
                                 Dataset.csv", encoding='latin-1')
4. Run cells sequentially to reproduce all analyses and plots.
5. Modify preference weights to explore different recommendation outcomes.


REFERENCES
-----------------------------------------------------
- Waco Data: https://destinationwaco.org/dining/
- Reviews: https://www.yelp.com/
