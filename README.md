Welcome to your new dbt project!

# LearnDBT Movie Analytics

A dbt project for transforming and analyzing movie, ratings, tags, genome, and release-date data.

## Project structure

- `models/Staging/` - Source models for raw movie data.
- `models/dim/` - Dimension tables for movies, users, genome tags, and movie-tag relationships.
- `models/fct/` - Fact tables for ratings and genome relevance scores.
- `models/mart/` - Analytical release and ratings models.
- `seeds/` - Country codes and movie release dates.
- `snapshots/` - Historical snapshots of tag data.
- `tests/` - Custom and schema tests.
- `analyses/` - Movie analysis queries.
- `macros/` - Reusable dbt macros.

## Sources

The project reads raw Netflix-style data from the `raw` schema:

- `raw_movies`
- `raw_ratings`
- `raw_tags`
- `raw_genome_tags`
- `raw_genome_scores`
- `raw_links`

## Key models

- `dim_movies` - Standardized movie titles and genre arrays.
- `dim_users` - Distinct users from ratings and tags.
- `dim_genome_tags` - Cleaned genome tag names.
- `fct_rating` - Incremental fact table of user ratings.
- `fct_genome_scores` - Relevance scores for movies and tags.
- `mart_movie_release` - Ratings classified as before or after release.

## Setup

Configure a dbt profile for the target warehouse:

```text
~/.dbt/profiles.yml

**Install dependencies and run the project:**

dbt deps
dbt seed
dbt run
dbt test

Run an individual model:
dbt run --select dim_movies

**Run a Snapshot **
dbt snapshot

**Test in Dbt**
2 types --> Generic and Singular
Schema tests validate null values and relationships. The custom macro no_nulls_in_columns checks whether a model contains null values in any column.

### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices
