# Development Notes & Technical Decisions

## Architecture Philosophy

### Simplicity First
I wanted to keep this as simple as possible in terms of having a single process to boot up. However, I generally prefer to work with a modern frontend library (e.g., React) and typically favor a separation of concerns between client-side and backend services.

### Frontend Approach
- Kept things fairly vanilla Rails with ERB templates
- Used Claude's `frontend-design` skill with Tailwind CSS for view generation
- Generated decent-looking views, though some anti-patterns emerged (see Known Issues below)
- Wrote all application logic (models/controllers/specs) manually

## Data Modeling Reflections

### Current Approach: Race ↔ LaneAssignment ↔ Participant
The current modeling may be oversimplified, creating tight coupling between `Race` and `LaneAssignment` models, particularly around validation logic (e.g., "race should have at least two competitors").

### Alternative Approaches Considered
1. **Separate Competitor Model**: Introduce a dedicated model to handle race participation and lane assignments
2. **Extended Participant Model**: Add a race foreign key directly to participants
3. **Race Entries Model**: Create an intermediate model between races and participants

Both alternatives might have simplified the validation logic and reduced model coupling.

## Known Issues & Technical Debt

### View Layer Anti-patterns
- **N+1 Queries**: Some views still make unnecessary database queries
- **Inline ERB Logic**: Some Template variables are inlined in some places (mostly due to claude gone wild)
- **Remaining Issues**: Still present in `views/results/new.html.erb`

## Testing Strategy
- RSpec test suite
- Model validations thoroughly tested
- Business rule validation (ties, position gaps, etc.)
 
## Future Improvements
1. **Frontend Modernization**: Consider a modern UI library for quality of life (im not sure im fully sold on using erb and "hotwire" way of things)
2. **API-First Architecture**: Separate frontend and backend services
3. **Data Model Refinement**: Evaluate competitor/entry model alternatives
4. **Performance Optimization**: Address remaining N+1 queries
