# eCommerce Semantic Query Demo

A demonstration of how an **Ontology Layer** with OWL reasoning enriches semantic querying beyond what a traditional **Semantic Layer** can provide.

## 🎯 Demo Objective

This prototype demonstrates the key differences between:

1. **Semantic Layer Only**: Query translation with hardcoded business rules
2. **Ontology-Enhanced Layer**: Automatic classification via OWL reasoning and SHACL validation

## 🏗️ Architecture

```
┌─────────────────────────────────────────┐
│         LLM Query Interface             │
│   (Natural Language Understanding)      │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│      ONTOLOGY LAYER (OWL + SHACL)       │
│  - Automatic classification             │
│  - Semantic reasoning                   │
│  - Constraint validation                │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│       SEMANTIC LAYER                    │
│  - Query translation                    │
│  - Business term mapping                │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│      DATA LAYER (Sample Customers)      │
└─────────────────────────────────────────┘
```

## 📋 Prerequisites

- Python 3.9+
- Node.js 18+
- Anthropic API Key (for LLM features)

## 🚀 Setup Instructions

### Backend Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Create virtual environment:
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

4. Set environment variable:
```bash
export ANTHROPIC_API_KEY="your-api-key-here"
# On Windows: set ANTHROPIC_API_KEY=your-api-key-here
```

5. Run the API server:
```bash
cd api
python main.py
```

The API will start on `http://localhost:8000`

### Frontend Setup

1. Navigate to frontend directory (in a new terminal):
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Start development server:
```bash
npm run dev
```

The frontend will start on `http://localhost:5173`

## 🎬 Running the Demo

1. Open your browser to `http://localhost:5173`

2. You'll see a demo scenario: **"VIP Customer Churn Risk Analysis"**

3. Try the suggested query or enter your own:
   - Suggested: "Show me VIP customers who might be at risk of churning"
   - Alternative: "Find high-value customers at risk"
   - Alternative: "Which VIP customers haven't ordered recently?"

4. Click **"Query"** to see the comparison

## 📊 What the Demo Shows

### Sample Data
The demo includes 5 sample customers:

| ID   | Name          | Lifetime Value | Days Since Last Order | Will Be Classified As               |
|------|---------------|----------------|----------------------|-------------------------------------|
| 1001 | Alice Johnson | $15,750        | 120 days             | VIP + AtRisk + HighValueAtRisk     |
| 1002 | Bob Smith     | $12,500        | 95 days              | VIP + AtRisk + HighValueAtRisk     |
| 1003 | Carol White   | $8,900         | 15 days              | (none - below threshold)           |
| 1004 | David Brown   | $22,300        | 7 days               | VIP (active)                       |
| 1005 | Eve Davis     | $11,200        | 105 days             | VIP + AtRisk + HighValueAtRisk     |

### Ontology Classifications

The OWL ontology automatically classifies customers into:

**VIPCustomer**
```turtle
owl:equivalentClass [
  owl:onProperty ecom:hasLifetimeValue ;
  owl:someValuesFrom [
    owl:withRestrictions ([ xsd:minInclusive "10000.00" ])
  ]
]
```

**AtRiskCustomer**
```turtle
owl:equivalentClass [
  owl:onProperty ecom:daysSinceLastOrder ;
  owl:someValuesFrom [
    owl:withRestrictions ([ xsd:minInclusive 90 ])
  ]
]
```

**HighValueAtRiskCustomer**
```turtle
owl:equivalentClass [
  owl:intersectionOf (ecom:VIPCustomer ecom:AtRiskCustomer)
]
```

## 🔍 Key Differences Demonstrated

### 1. Business Rule Management

**Semantic Layer:**
- Rules hardcoded in Python translator
- Requires code changes to modify thresholds
- Business logic scattered across application

**Ontology Layer:**
- Rules defined declaratively in OWL
- Change ontology file, no code changes needed
- Centralized business knowledge

### 2. Classification

**Semantic Layer:**
```python
# Hardcoded conditions
if 'vip' in intent and 'at risk' in intent:
    conditions.append("lifetime_value >= 10000")
    conditions.append("days_since_last_order >= 90")
```

**Ontology Layer:**
```python
# Automatic via OWL reasoner
customers = ontology.find_customers_by_class("HighValueAtRiskCustomer")
# Reasoner automatically infers this class based on OWL restrictions
```

### 3. Complex Reasoning

**Semantic Layer:**
- Cannot handle class intersections
- Must manually combine conditions
- Limited to simple AND/OR logic

**Ontology Layer:**
- Supports OWL class intersections
- Automatic transitive reasoning
- Property chains and inverse properties
- Subsumption hierarchies

### 4. Validation

**Semantic Layer:**
- No semantic validation
- Runtime errors if data is invalid

**Ontology Layer:**
- SHACL constraint validation
- Catches semantic errors before reasoning
- Validates cardinality, datatypes, patterns

## 📁 Project Structure

```
ecommerce-demo/
├── backend/
│   ├── ontology/
│   │   ├── ecommerce-ontology.ttl   # OWL ontology definitions
│   │   └── constraints.ttl          # SHACL validation rules
│   ├── ontology_layer/
│   │   ├── ontology_manager.py      # OWL reasoning engine
│   │   └── validator.py             # SHACL validator
│   ├── semantic_layer/
│   │   ├── query_translator.py      # Both approaches
│   │   └── llm_service.py           # LLM integration
│   └── api/
│       └── main.py                  # FastAPI application
└── frontend/
    └── src/
        ├── components/
        │   ├── ChatInterface.tsx    # Query input
        │   └── QueryComparison.tsx  # Side-by-side comparison
        └── App.tsx                  # Main application
```

## 🧪 Testing the API Directly

You can also test the API endpoints directly:

### Get demo scenario:
```bash
curl http://localhost:8000/demo/scenario
```

### Get all customers with classifications:
```bash
curl http://localhost:8000/customers
```

### Query comparison:
```bash
curl -X POST http://localhost:8000/query/compare \
  -H "Content-Type: application/json" \
  -d '{"query": "Show me VIP customers who might be at risk of churning"}'
```

### Explain a classification:
```bash
curl http://localhost:8000/customers/1001/explain/HighValueAtRiskCustomer
```

## 🎓 Learning Outcomes

After running this demo, you'll understand:

1. **Why ontologies matter**: They provide automatic reasoning that goes beyond simple query translation

2. **OWL reasoning power**: How equivalentClass restrictions automatically classify instances

3. **SHACL validation**: How semantic constraints ensure data quality

4. **Maintainability**: How declarative ontologies are easier to maintain than hardcoded rules

5. **Knowledge representation**: The difference between procedural (code) vs. declarative (ontology) approaches

## 🔧 Customization

### Add New Customer Classifications

Edit `backend/ontology/ecommerce-ontology.ttl`:

```turtle
ecom:PremiumCustomer a owl:Class ;
    rdfs:subClassOf ecom:Customer ;
    owl:equivalentClass [
        a owl:Restriction ;
        owl:onProperty ecom:hasLifetimeValue ;
        owl:someValuesFrom [
            a rdfs:Datatype ;
            owl:onDatatype xsd:decimal ;
            owl:withRestrictions (
                [ xsd:minInclusive "25000.00"^^xsd:decimal ]
            )
        ]
    ] .
```

### Add SHACL Constraints

Edit `backend/ontology/constraints.ttl`:

```turtle
ecom:CustomerEmailShape a sh:NodeShape ;
    sh:targetClass ecom:Customer ;
    sh:property [
        sh:path ecom:email ;
        sh:pattern "^[a-z]+@company\\.com$" ;
        sh:message "Customer email must be company domain"
    ] .
```

## 🐛 Troubleshooting

**Backend won't start:**
- Check Python version: `python --version` (need 3.9+)
- Verify all dependencies installed: `pip list`
- Check if port 8000 is available

**Frontend won't start:**
- Check Node version: `node --version` (need 18+)
- Delete node_modules and reinstall: `rm -rf node_modules && npm install`
- Check if port 5173 is available

**LLM features not working:**
- Verify ANTHROPIC_API_KEY is set
- Check API key is valid
- Demo will work without API key (using fallback)

**No reasoning results:**
- Check ontology file loaded correctly
- Verify sample customers added to graph
- Look at backend logs for reasoning stats

## 📚 Further Reading

- [OWL 2 Web Ontology Language Primer](https://www.w3.org/TR/owl2-primer/)
- [SHACL Shapes Constraint Language](https://www.w3.org/TR/shacl/)
- [RDFLib Documentation](https://rdflib.readthedocs.io/)
- [OWL-RL Reasoner](https://owl-rl.readthedocs.io/)

## 📝 License

MIT License - feel free to use this demo for learning and presentations!
