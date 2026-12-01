package com.recipes.xp3;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/**
 * Made-up recipes, behind the same {@link Source} contract a real site
 * meets, for building and testing the app before one is chosen. Every
 * recipe, author and rating here is invented.
 *
 * A search matches when every word is in a recipe's title or ingredients,
 * best rated first, eight to a page. Some words in the query stand for what
 * a real site can do instead:
 *
 * <ul>
 * <li>"offline", "blocked", "down", "garbled": that Failure.
 * <li>"nothing": no results.
 * <li>"all": every recipe.
 * <li>"many": 30 results (variations of the recipes), for paging.
 * <li>"flaky": every recipe on page 0, then a network failure for page 1.
 * <li>"souffle": a result whose recipe has gone when it is opened.
 * </ul>
 *
 * Pictures are public-domain (CC0) photos, listed in PHOTOS.md, and ship
 * inside the app; Overnight Oats names one that doesn't exist, and
 * the green beans have none, as some recipes on a site will.
 */
public final class Sample implements CollectionSource {

    static final int PAGE = 8;
    static final int MANY = 30;

    private final long delayMs;
    private final List<Recipe> recipes;

    /** `delayMs` is how long each call takes, as a site would. */
    public Sample(long delayMs) {
        this.delayMs = delayMs;
        this.recipes = all();
    }

    @Override
    public String key() {
        return "sample";
    }

    @Override
    public String name() {
        return "Sample";
    }

    @Override
    public Results search(String query, int page) throws Failure, InterruptedException {
        pause();
        String q = Recipe.fold(query);
        if (has(q, "offline")) throw Failure.of(Failure.Kind.NETWORK);
        if (has(q, "blocked")) throw Failure.of(Failure.Kind.BLOCKED);
        if (has(q, "down")) throw Failure.of(Failure.Kind.UNAVAILABLE);
        if (has(q, "garbled")) throw Failure.of(Failure.Kind.UNREADABLE);
        List<Hit> found = new ArrayList<Hit>();
        if (has(q, "nothing")) {
            // Nothing.
        } else if (has(q, "many")) {
            for (int i = 0; i < MANY; i++) found.add(variation(i).hit());
        } else if (has(q, "all") || has(q, "flaky")) {
            if (has(q, "flaky") && page > 0) throw Failure.of(Failure.Kind.NETWORK);
            for (Recipe recipe : ranked()) found.add(recipe.hit());
        } else {
            if (has(q, "souffle")) found.add(new Hit("sample:gone", "Cheese Souffl\u00e9", name(), "45 min", 4.2, 96));
            for (Recipe recipe : ranked()) if (recipe.matches(query)) found.add(recipe.hit());
        }
        int from = Math.min(found.size(), page * PAGE);
        int to = Math.min(found.size(), from + PAGE);
        return new Results(query, page, found.subList(from, to), to < found.size());
    }

    private static final String[][] COLLECTIONS = {
        {"Weeknight Dinners", "curry", "stirfry", "shakshuka", "risotto", "tomatosoup"},
        {"Easy Baking", "bananabread", "cookies", "crumble"},
        {"Weekend Brunch", "pancakes", "shakshuka", "oats"},
        {"Comfort Food", "lasagne", "roastchicken", "chili", "pulledpork", "risotto"},
    };

    @Override
    public Page collections(int page) throws InterruptedException {
        pause();
        List<RecipeCollection> out = new ArrayList<>();
        if (page != 0) return new Page(out, false);
        for (int i = 0; i < COLLECTIONS.length; i++) {
            String[] group = COLLECTIONS[i];
            out.add(new RecipeCollection("sample:collection" + i, group[0], "sample:" + group[1], group.length - 1));
        }
        return new Page(out, false);
    }

    @Override
    public List<Hit> members(String id) throws Failure, InterruptedException {
        pause();
        for (int i = 0; i < COLLECTIONS.length; i++) {
            if (!id.equals("sample:collection" + i)) continue;
            List<Hit> out = new ArrayList<>();
            String[] group = COLLECTIONS[i];
            for (int j = 1; j < group.length; j++) {
                String recipeId = "sample:" + group[j];
                for (Recipe recipe : recipes) if (recipe.id.equals(recipeId)) out.add(recipe.hit());
            }
            return out;
        }
        throw Failure.of(Failure.Kind.GONE);
    }

    @Override
    public byte[] image(String ref) throws Failure, InterruptedException {
        if (delayMs > 0) Thread.sleep(delayMs / 2);
        String name = ref.startsWith("sample:") ? ref.substring("sample:".length()) : "";
        if (!name.matches("[a-z]+")) throw Failure.of(Failure.Kind.GONE);
        java.io.InputStream in = Sample.class.getResourceAsStream("sample/" + name + ".jpg");
        if (in == null) throw Failure.of(Failure.Kind.GONE);
        try {
            java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            for (int n; (n = in.read(buffer)) > 0; ) out.write(buffer, 0, n);
            return out.toByteArray();
        } catch (java.io.IOException e) {
            throw Failure.of(Failure.Kind.UNREADABLE);
        } finally {
            try {
                in.close();
            } catch (java.io.IOException ignored) {
                // Read already.
            }
        }
    }

    @Override
    public Recipe recipe(String id) throws Failure, InterruptedException {
        pause();
        if (id.startsWith("sample:v")) {
            try {
                int n = Integer.parseInt(id.substring("sample:v".length()));
                if (n >= 0 && n < MANY) return variation(n);
            } catch (NumberFormatException ignored) {
                // Falls through to gone.
            }
        }
        for (Recipe recipe : recipes) if (recipe.id.equals(id)) return recipe;
        throw Failure.of(Failure.Kind.GONE);
    }

    /** Whether the folded query has `word` as a word of its own. */
    private static boolean has(String folded, String word) {
        for (String part : folded.split("[^a-z0-9]+")) if (part.equals(word)) return true;
        return false;
    }

    private void pause() throws InterruptedException {
        if (delayMs > 0) Thread.sleep(delayMs);
        if (Thread.interrupted()) throw new InterruptedException();
    }

    private List<Recipe> ranked() {
        List<Recipe> out = new ArrayList<Recipe>(recipes);
        Collections.sort(out, new Comparator<Recipe>() {
            @Override
            public int compare(Recipe a, Recipe b) {
                if (a.ratings != b.ratings) return a.ratings > b.ratings ? -1 : 1;
                return a.title.compareTo(b.title);
            }
        });
        return out;
    }

    /** Result n of "many": a recipe under a numbered title, with its own id. */
    private Recipe variation(int n) {
        Recipe base = recipes.get(n % recipes.size());
        Recipe.Builder b = new Recipe.Builder("sample:v" + n, base.title + " (variation " + (n + 1) + ")", name());
        b.author = base.author;
        b.description = base.description;
        b.serves = base.serves;
        b.yield = base.yield;
        b.time = base.time;
        b.rating = base.rating;
        b.ratings = base.ratings;
        b.image = base.image;
        b.ingredients.addAll(base.ingredients);
        b.steps.addAll(base.steps);
        return b.build();
    }

    // ---- The recipes --------------------------------------------------------

    private static Recipe recipe(String id, String title, String author, int serves, String yield, int minutes,
                                 double rating, int ratings, String description, String[] ingredients, String[] steps) {
        Recipe.Builder b = new Recipe.Builder("sample:" + id, title, "Sample");
        b.author = author;
        b.serves = serves;
        b.yield = yield;
        b.time = JsonLd.duration(minutes);
        b.rating = rating;
        b.ratings = ratings;
        b.image = id.equals("greenbeans") ? "" : id.equals("oats") ? "sample:missing" : "sample:" + id;
        b.description = description;
        b.ingredients.addAll(Arrays.asList(ingredients));
        b.steps.addAll(Arrays.asList(steps));
        return b.build();
    }

    static List<Recipe> all() {
        List<Recipe> out = new ArrayList<Recipe>();
        out.add(recipe("curry", "Weeknight Chicken Curry", "Priya Raman", 4, "", 40, 4.6, 1284,
            "A mild, creamy curry from the cupboard, ready in under an hour.",
            new String[] {
                "2 tbsp vegetable oil", "1 large onion, finely chopped", "3 cloves garlic, crushed",
                "1 tbsp grated fresh ginger", "2 tbsp curry powder", "600 g boneless chicken thighs, cut into chunks",
                "400 ml coconut milk", "1 x 400 g tin chopped tomatoes", "1/2 tsp salt", "Fresh coriander, to serve",
            },
            new String[] {
                "Heat the oil in a large pan over a medium heat and cook the onion for 8 minutes, until soft and golden.",
                "Add the garlic, ginger and curry powder and stir for a minute until fragrant.",
                "Add the chicken and cook for 5 minutes, turning, until sealed all over.",
                "Pour in the coconut milk and tomatoes, add the salt, and simmer for 20 minutes until the chicken is cooked through.",
                "Scatter with coriander and serve with rice.",
            }));
        out.add(recipe("lasagne", "Classic Beef Lasagne", "Marco Bellini", 6, "", 120, 4.8, 3407,
            "Layers of slow-cooked ragu, white sauce and pasta, baked until bubbling.",
            new String[] {
                "1 tbsp olive oil", "1 onion, diced", "2 carrots, diced", "2 sticks celery, diced", "500 g beef mince",
                "2 x 400 g tins chopped tomatoes", "2 tbsp tomato puree", "1 tsp dried oregano", "60 g butter",
                "60 g plain flour", "700 ml milk", "12 dried lasagne sheets", "75 g parmesan, grated",
            },
            new String[] {
                "Heat the oil and soften the onion, carrot and celery for 10 minutes.",
                "Add the mince and brown it, breaking it up as it cooks.",
                "Stir in the tomatoes, puree and oregano and simmer gently for 45 minutes.",
                "For the white sauce, melt the butter, stir in the flour for a minute, then whisk in the milk a little at a time until thick.",
                "Heat the oven to 190\u00b0C (170\u00b0C fan). Layer ragu, pasta and white sauce in a baking dish three times, ending with white sauce.",
                "Top with the parmesan and bake for 40 minutes until golden. Rest for 10 minutes before cutting.",
            }));
        out.add(recipe("bananabread", "Banana Bread", "Ellen Marsh", 0, "Makes 1 loaf", 75, 4.7, 912,
            "The easiest baking there is, for the bananas going spotty in the fruit bowl.",
            new String[] {
                "3 ripe bananas, mashed", "75 g melted butter", "150 g light brown sugar", "1 egg, beaten",
                "1 tsp vanilla extract", "1 tsp bicarbonate of soda", "Pinch of salt", "190 g plain flour",
            },
            new String[] {
                "Heat the oven to 180\u00b0C (160\u00b0C fan) and line a 900 g loaf tin.",
                "Mix the bananas with the butter, then stir in the sugar, egg and vanilla.",
                "Sprinkle over the bicarbonate of soda and salt, then fold in the flour.",
                "Pour into the tin and bake for 1 hour, until a skewer comes out clean.",
                "Cool in the tin for 10 minutes, then on a rack.",
            }));
        out.add(recipe("cookies", "Chewy Chocolate Chip Cookies", "Dana Whitfield", 0, "Makes 24 cookies", 35, 4.5, 2050,
            "Crisp at the edges and soft in the middle: weekend baking at its best.",
            new String[] {
                "225 g unsalted butter, softened", "200 g light brown sugar", "100 g caster sugar", "2 eggs",
                "2 tsp vanilla extract", "350 g plain flour", "1 tsp bicarbonate of soda", "1/2 tsp salt",
                "300 g dark chocolate chips",
            },
            new String[] {
                "Heat the oven to 180\u00b0C (160\u00b0C fan) and line two baking trays.",
                "Beat the butter and both sugars until pale, then beat in the eggs and vanilla.",
                "Mix in the flour, bicarbonate of soda and salt, then the chocolate chips.",
                "Roll into 24 balls and space them well apart on the trays.",
                "Bake for 10 to 12 minutes, until just golden at the edges. Leave on the trays for 5 minutes before moving.",
            }));
        out.add(recipe("tomatosoup", "Tomato and Basil Soup", "Sam Okoro", 4, "", 45, 4.3, 318,
            "Roasted tomatoes make this vegetarian soup taste of late summer all year.",
            new String[] {
                "1 kg ripe tomatoes, halved", "1 red onion, quartered", "4 cloves garlic", "3 tbsp olive oil",
                "500 ml vegetable stock", "A handful of basil leaves", "Salt and pepper",
            },
            new String[] {
                "Heat the oven to 200\u00b0C (180\u00b0C fan). Roast the tomatoes, onion and garlic in the oil for 30 minutes.",
                "Tip everything into a pan with the stock and bring to a simmer.",
                "Add the basil and blend until smooth. Season to taste.",
            }));
        out.add(recipe("pancakes", "Fluffy American Pancakes", "Ellen Marsh", 4, "", 20, 4.6, 1776,
            "Thick, light pancakes for a slow weekend morning.",
            new String[] {
                "1 1/2 cups plain flour", "3 1/2 tsp baking powder", "1 tbsp sugar", "1/4 tsp salt", "1 1/4 cups milk",
                "1 egg", "3 tbsp melted butter, plus more for the pan",
            },
            new String[] {
                "Whisk the flour, baking powder, sugar and salt together in a bowl.",
                "Make a well in the middle and whisk in the milk, egg and butter until smooth.",
                "Heat a buttered frying pan over a medium heat and pour in a ladle of batter for each pancake.",
                "Cook until bubbles appear on top, then flip and cook for a minute more.",
            }));
        out.add(recipe("roastchicken", "Lemon and Garlic Roast Chicken", "Marco Bellini", 6, "", 100, 4.7, 640,
            "A Sunday roast with the lemon and garlic cooked inside the bird.",
            new String[] {
                "1 whole chicken, about 1.8 kg", "1 lemon, halved", "1 head of garlic, halved across", "2 tbsp olive oil",
                "1 tsp sea salt", "A few sprigs of thyme",
            },
            new String[] {
                "Heat the oven to 200\u00b0C (180\u00b0C fan).",
                "Put the lemon, garlic and thyme inside the chicken, rub it with the oil and season with the salt.",
                "Roast for 1 hour 20 minutes, until the juices run clear.",
                "Rest for 15 minutes under foil before carving.",
            }));
        out.add(recipe("stirfry", "Vegetable Stir-Fry with Peanut Sauce", "Lin Chen", 2, "", 25, 4.4, 205,
            "Quick, crunchy, vegetarian, and better than a takeaway.",
            new String[] {
                "2 tbsp smooth peanut butter", "2 tbsp soy sauce", "1 tbsp honey", "1 tbsp rice vinegar",
                "1 tbsp vegetable oil", "1 red pepper, sliced", "150 g broccoli florets", "1 carrot, cut into matchsticks",
                "2 spring onions, sliced", "2 nests egg noodles",
            },
            new String[] {
                "Whisk the peanut butter, soy sauce, honey and vinegar with 3 tbsp warm water.",
                "Cook the noodles as the packet says and drain.",
                "Stir-fry the vegetables in the oil over a high heat for 4 minutes.",
                "Add the noodles and sauce and toss for a minute until glossy.",
            }));
        out.add(recipe("chili", "Beef and Bean Chili", "Dana Whitfield", 8, "", 150, 4.5, 1120,
            "A big pot for a crowd, better still the next day.",
            new String[] {
                "2 tbsp olive oil", "2 onions, chopped", "4 cloves garlic, crushed", "1 kg beef mince",
                "2-3 tsp chili powder", "2 tsp ground cumin", "2 x 400 g tins chopped tomatoes",
                "2 x 400 g tins kidney beans, drained", "300 ml beef stock", "1 tbsp cocoa powder",
            },
            new String[] {
                "Soften the onions in the oil for 10 minutes, then add the garlic.",
                "Brown the mince in batches.",
                "Stir in the spices for a minute, then the tomatoes, beans, stock and cocoa.",
                "Simmer with the lid ajar for 2 hours, stirring now and then, until thick.",
            }));
        out.add(recipe("oats", "Overnight Oats", "", 1, "", 5, 0, 0,
            "Five minutes the night before, breakfast ready in the morning.",
            new String[] {
                "\u00bd cup rolled oats", "\u00bd cup milk", "\u00bc cup Greek yogurt", "1 tsp honey", "A handful of berries",
            },
            new String[] {
                "Stir the oats, milk, yogurt and honey together in a jar.",
                "Cover and leave in the fridge overnight.",
                "Top with the berries in the morning.",
            }));
        out.add(recipe("shakshuka", "Shakshuka", "Sam Okoro", 3, "", 30, 4.6, 488,
            "Eggs poached in a spiced pepper and tomato sauce: a vegetarian brunch in one pan.",
            new String[] {
                "2 tbsp olive oil", "1 onion, sliced", "2 red peppers, sliced", "2 cloves garlic, sliced",
                "1\u00bd tsp ground cumin", "1 tsp smoked paprika", "1 x 400 g tin chopped tomatoes", "6 eggs",
                "Crumbled feta and parsley, to serve",
            },
            new String[] {
                "Cook the onion and peppers in the oil for 10 minutes until soft.",
                "Add the garlic and spices for a minute, then the tomatoes, and simmer for 10 minutes.",
                "Make six hollows in the sauce, crack an egg into each, cover and cook for 6 to 8 minutes.",
                "Scatter with feta and parsley and serve from the pan.",
            }));
        out.add(recipe("risotto", "Mushroom Risotto", "Lin Chen", 4, "", 50, 4.4, 377,
            "Patient stirring, big reward: a vegetarian classic.",
            new String[] {
                "1.2 l hot vegetable stock", "2 tbsp olive oil", "30 g butter", "1 onion, finely chopped",
                "300 g chestnut mushrooms, sliced", "300 g risotto rice", "150 ml dry white wine", "50 g parmesan, grated",
            },
            new String[] {
                "Fry the mushrooms in half the butter until golden; set aside.",
                "Soften the onion in the oil, then stir in the rice for a minute.",
                "Add the wine and let it bubble away.",
                "Add the stock a ladle at a time, stirring, letting each be absorbed before the next, for about 20 minutes.",
                "Stir in the mushrooms, the rest of the butter and the parmesan. Rest for 2 minutes.",
            }));
        out.add(recipe("crumble", "Plum Crumble", "Ellen Marsh", 6, "", 55, 4.8, 733,
            "Sharp plums under a buttery, golden top; the most forgiving baking of all.",
            new String[] {
                "1 kg ripe plums, stoned and quartered", "50 g caster sugar", "1 tsp ground cinnamon",
                "200 g plain flour", "120 g cold butter, diced", "100 g demerara sugar",
            },
            new String[] {
                "Heat the oven to 190\u00b0C (170\u00b0C fan).",
                "Toss the plums with the caster sugar and cinnamon and spread in a baking dish.",
                "Rub the butter into the flour until it looks like breadcrumbs, then stir in the demerara sugar.",
                "Scatter over the plums and bake for 40 minutes until golden and bubbling.",
            }));
        out.add(recipe("pulledpork", "Slow-Cooker Pulled Pork with Smoky Barbecue Sauce and Quick Pickled Red Onions",
            "Dana Whitfield", 10, "", 500, 4.7, 2961,
            "Eight hours in the slow cooker does nearly all the work.",
            new String[] {
                "2 kg boneless pork shoulder", "2 tbsp smoked paprika", "1 tbsp brown sugar", "2 tsp salt",
                "250 ml barbecue sauce", "2 tbsp cider vinegar", "2 red onions, thinly sliced", "100 ml red wine vinegar",
                "1 tsp sugar",
            },
            new String[] {
                "Rub the pork all over with the paprika, brown sugar and salt.",
                "Put it in the slow cooker with the barbecue sauce and cider vinegar and cook on low for 8 hours.",
                "Meanwhile, cover the onions with the red wine vinegar and sugar and leave to pickle.",
                "Shred the pork with two forks and stir it through the juices. Serve in buns with the onions.",
            }));
        out.add(recipe("greenbeans", "Garlic Butter Green Beans", "", 4, "", 15, 3.9, 54,
            "",
            new String[] {"400 g green beans, trimmed", "25 g butter", "2 cloves garlic, sliced", "Squeeze of lemon"},
            new String[] {
                "Boil the beans for 4 minutes, then drain.",
                "Melt the butter with the garlic, add the beans and toss for a minute. Finish with the lemon.",
            }));
        return Collections.unmodifiableList(out);
    }
}
