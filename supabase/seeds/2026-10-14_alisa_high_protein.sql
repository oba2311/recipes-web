-- Recipes from Alisa | That Tastes Delish — "High Protein Recipes that Broke the Internet" (Oct 2026)
-- Paste into Supabase SQL Editor and run. Skips any recipe whose source_url already exists.
insert into recipes (title, servings, prep_time, cook_time, total_time, source_url, ingredients, instructions, notes)
select r.title, r.servings, r.prep_time, r.cook_time, r.total_time, r.source_url, r.ingredients, r.instructions, r.notes
from jsonb_populate_recordset(null::recipes, $json$[
 {
  "title": "Viral Protein Chocolate Chip Cookies (Kylie Jenner)",
  "servings": "12 cookies",
  "prep_time": null,
  "cook_time": "12–13 min",
  "total_time": null,
  "source_url": "https://banksalisa.substack.com/p/viral-kylie-jenner-protein-chocolate",
  "ingredients": [
   {
    "amount": "1/2",
    "unit": "cup",
    "item": "butter",
    "notes": "1 stick, softened"
   },
   {
    "amount": "3/4",
    "unit": "cup",
    "item": "brown sugar",
    "notes": null
   },
   {
    "amount": "1/4",
    "unit": "cup",
    "item": "monkfruit sugar",
    "notes": null
   },
   {
    "amount": "1",
    "unit": null,
    "item": "egg",
    "notes": null
   },
   {
    "amount": "2",
    "unit": "tsp",
    "item": "vanilla extract",
    "notes": null
   },
   {
    "amount": "1 1/2",
    "unit": "cups",
    "item": "protein flour",
    "notes": "e.g. FitFlour, or 1 cup flour + 1/2 cup collagen powder"
   },
   {
    "amount": "1/2",
    "unit": "tsp",
    "item": "kosher salt",
    "notes": null
   },
   {
    "amount": "1/2",
    "unit": "tsp",
    "item": "baking soda",
    "notes": null
   },
   {
    "amount": "3/4",
    "unit": "tsp",
    "item": "baking powder",
    "notes": null
   },
   {
    "amount": "1/4",
    "unit": "cup",
    "item": "semi-sweet chocolate chips",
    "notes": null
   },
   {
    "amount": "1/4",
    "unit": "cup",
    "item": "milk chocolate chips",
    "notes": null
   },
   {
    "amount": null,
    "unit": null,
    "item": "flaky sea salt",
    "notes": "for topping"
   }
  ],
  "notes": [
   "Per cookie: 210 kcal · 10g protein · 25.5g carbs · 11.5g fat",
   "Dough needs ≥1 hr chill before baking.",
   "Protein powder instead of collagen may make them sweeter."
  ],
  "instructions": [
   {
    "step": 1,
    "text": "Preheat oven to 350°F (175°C)."
   },
   {
    "step": 2,
    "text": "Cream butter with both sugars ~2 min until light and fluffy."
   },
   {
    "step": 3,
    "text": "Beat in egg and vanilla ~1 min."
   },
   {
    "step": 4,
    "text": "Add salt, baking soda, baking powder and flour; mix ~30 sec until just combined."
   },
   {
    "step": 5,
    "text": "Stir in both chocolate chips."
   },
   {
    "step": 6,
    "text": "Chill dough at least 1 hour."
   },
   {
    "step": 7,
    "text": "Scoop 2-tbsp balls onto a lined sheet; sprinkle with flaky salt."
   },
   {
    "step": 8,
    "text": "Bake 10 min, tap the sheet on the counter a few times, then bake 2–3 min more until edges are golden."
   },
   {
    "step": 9,
    "text": "Rest 2 min on the sheet, move to a rack, and add a little more flaky salt."
   }
  ]
 },
 {
  "title": "Healthy Homemade Snickers Bars",
  "servings": "12 squares",
  "prep_time": null,
  "cook_time": null,
  "total_time": null,
  "source_url": "https://banksalisa.substack.com/p/healthy-homemade-snickers-bars",
  "ingredients": [
   {
    "amount": "1/4",
    "unit": "cup",
    "item": "flour",
    "notes": "base — AP or 1:1 GF (source omits the unit; cup assumed)"
   },
   {
    "amount": "1",
    "unit": "scoop",
    "item": "vanilla protein powder",
    "notes": "base — ~1/4 cup"
   },
   {
    "amount": "1 1/2",
    "unit": "tbsp",
    "item": "monkfruit maple syrup",
    "notes": "base — or real maple syrup"
   },
   {
    "amount": "1",
    "unit": "tbsp",
    "item": "melted butter",
    "notes": "base"
   },
   {
    "amount": null,
    "unit": null,
    "item": "sea salt",
    "notes": "base — pinch"
   },
   {
    "amount": "1/4",
    "unit": "cup",
    "item": "salted butter",
    "notes": "caramel"
   },
   {
    "amount": "1/2",
    "unit": "cup",
    "item": "granulated allulose monkfruit sweetener",
    "notes": "caramel — not erythritol"
   },
   {
    "amount": "1/4",
    "unit": "cup",
    "item": "heavy cream or coconut cream",
    "notes": "caramel"
   },
   {
    "amount": "1/2",
    "unit": "tsp",
    "item": "vanilla extract",
    "notes": "caramel"
   },
   {
    "amount": "1/4",
    "unit": "tsp",
    "item": "kosher salt",
    "notes": "caramel"
   },
   {
    "amount": "1/3",
    "unit": "cup",
    "item": "roasted peanuts",
    "notes": null
   },
   {
    "amount": "1/2",
    "unit": "cup",
    "item": "semi-sweet chocolate chips",
    "notes": "e.g. Hu or Lily's"
   },
   {
    "amount": "1/2",
    "unit": "tbsp",
    "item": "coconut oil",
    "notes": null
   }
  ],
  "notes": [
   "Per square: 137 kcal · 3g protein · 17g carbs · 11g fat",
   "Author suggests doubling the batch.",
   "Low protein for this list — more of a treat than a protein snack."
  ],
  "instructions": [
   {
    "step": 1,
    "text": "Mix base ingredients into a dough that holds together; add syrup by the teaspoon if dry."
   },
   {
    "step": 2,
    "text": "Press evenly into a parchment-lined 8x8 pan."
   },
   {
    "step": 3,
    "text": "Caramel: melt butter in a saucepan over medium heat, add sweetener and stir ~5 min until dissolved and syrupy."
   },
   {
    "step": 4,
    "text": "Slowly whisk in the cream (it will bubble)."
   },
   {
    "step": 5,
    "text": "Lower heat and stir a few more minutes until slightly thicker than syrup (~290°F / 143°C)."
   },
   {
    "step": 6,
    "text": "Off heat, stir in vanilla and salt."
   },
   {
    "step": 7,
    "text": "Cool caramel ~15 min, then spread over the base."
   },
   {
    "step": 8,
    "text": "Press peanuts into the caramel (chop first if you like)."
   },
   {
    "step": 9,
    "text": "Refrigerate while you melt chocolate with coconut oil."
   },
   {
    "step": 10,
    "text": "Pour chocolate over the slab and cut, or cut first and dip/drizzle."
   },
   {
    "step": 11,
    "text": "Sprinkle with flaky salt; chill or freeze until firm and eat cold."
   }
  ]
 },
 {
  "title": "Healthy Pumpkin Cinnamon Roll Bars",
  "servings": "9 bars",
  "prep_time": null,
  "cook_time": "22–24 min",
  "total_time": null,
  "source_url": "https://banksalisa.substack.com/p/healthy-pumpkin-cinnamon-roll-bars",
  "ingredients": [
   {
    "amount": "190",
    "unit": "g",
    "item": "old-fashioned oats or oat flour",
    "notes": "1 1/2 cups"
   },
   {
    "amount": "120",
    "unit": "g",
    "item": "applesauce",
    "notes": "1/2 cup"
   },
   {
    "amount": "1",
    "unit": "cup",
    "item": "pumpkin puree",
    "notes": "~half a 15 oz can"
   },
   {
    "amount": "2",
    "unit": null,
    "item": "eggs",
    "notes": null
   },
   {
    "amount": "46",
    "unit": "g",
    "item": "egg whites",
    "notes": "3 tbsp"
   },
   {
    "amount": "75",
    "unit": "g",
    "item": "monkfruit maple syrup",
    "notes": "5 tbsp, or maple syrup"
   },
   {
    "amount": "2",
    "unit": "tsp",
    "item": "monkfruit sweetener",
    "notes": null
   },
   {
    "amount": "45",
    "unit": "g",
    "item": "protein powder",
    "notes": "optional, ~1 1/2 scoops"
   },
   {
    "amount": "1",
    "unit": "tsp",
    "item": "vanilla extract",
    "notes": null
   },
   {
    "amount": "1/2",
    "unit": "tsp",
    "item": "kosher salt",
    "notes": null
   },
   {
    "amount": "1/2",
    "unit": "tsp",
    "item": "pumpkin pie spice",
    "notes": null
   },
   {
    "amount": "1/2",
    "unit": "tsp",
    "item": "ground cinnamon",
    "notes": null
   },
   {
    "amount": "3/4",
    "unit": "tsp",
    "item": "baking soda",
    "notes": null
   },
   {
    "amount": "100",
    "unit": "g",
    "item": "pitted dates",
    "notes": "~6, softened in hot water — swirl"
   },
   {
    "amount": "1/2",
    "unit": "tsp",
    "item": "cinnamon",
    "notes": "swirl"
   },
   {
    "amount": null,
    "unit": null,
    "item": "salt",
    "notes": "swirl — pinch"
   },
   {
    "amount": "2",
    "unit": "oz",
    "item": "cream cheese",
    "notes": "frosting"
   },
   {
    "amount": "1.5",
    "unit": "oz",
    "item": "butter",
    "notes": "frosting — optional"
   },
   {
    "amount": "1/4",
    "unit": "tsp",
    "item": "vanilla extract",
    "notes": "frosting"
   },
   {
    "amount": "1/2",
    "unit": "cup",
    "item": "powdered monkfruit sweetener",
    "notes": "frosting — or powdered sugar"
   },
   {
    "amount": null,
    "unit": null,
    "item": "salt",
    "notes": "frosting — pinch"
   }
  ],
  "notes": [
   "Per bar: 192 kcal · 6g protein · 29g carbs · 8g fat · 3g fiber",
   "Source doesn't say whether macros include the optional protein powder.",
   "Source doesn't specify how to mix the frosting."
  ],
  "instructions": [
   {
    "step": 1,
    "text": "Soften dates in hot water."
   },
   {
    "step": 2,
    "text": "Blend all bar ingredients and pour into a prepared 8x8 pan."
   },
   {
    "step": 3,
    "text": "Blend softened dates with cinnamon and salt until smooth; swirl into the batter."
   },
   {
    "step": 4,
    "text": "Bake at 350°F (175°C) for 22–24 min."
   },
   {
    "step": 5,
    "text": "Combine frosting ingredients, put in a bag, snip a corner and drizzle over the cooled bars."
   },
   {
    "step": 6,
    "text": "Slice and serve."
   }
  ]
 }
]$json$::jsonb) as r
where not exists (select 1 from recipes x where x.source_url = r.source_url)
returning id, title;
