# eCommerce Semantic Query Demo - Project Summary

## 📦 What's Included

This is a **complete, working prototype** demonstrating the architectural and functional differences between:
- **Semantic Layer Only**: Traditional query translation approach
- **Ontology-Enhanced Layer**: OWL reasoning + semantic validation

## 🎯 Core Demonstration

**User Query:** "Show me VIP customers who might be at risk of churning"

**What You'll See:**
1. **LLM Understanding**: Claude interprets the natural language query
2. **Side-by-Side Comparison**: Two different approaches to solving the same problem
3. **Reasoning Visualization**: How OWL automatically classifies customers
4. **Key Differences**: Clear architectural comparison table

## 📂 Project Structure

```
ecommerce-demo/
├── README.md              # Full setup and usage guide
├── QUICKSTART.md          # 5-minute setup checklist
├── DEMO_GUIDE.md          # 15-minute presentation script
├── ARCHITECTURE.md        # Visual diagrams and flows
├── start-demo.sh          # One-command startup script
│
├── backend/               # Python FastAPI
│   ├── ontology/
│   │   ├── ecommerce-ontology.ttl    # OWL class definitions
│   │   └── constraints.ttl           # SHACL validation rules
│   ├── ontology_layer/
│   │   ├── ontology_manager.py       # RDFLib + OWL-RL reasoning
│   │   └── validator.py              # SHACL constraint checking
│   ├── semantic_layer/
│   │   ├── query_translator.py       # Both approaches implemented
│   │   └── llm_service.py            # Claude API integration
│   └── api/
│       └── main.py                   # FastAPI application
│
└── frontend/              # React + TypeScript
    └── src/
        ├── components/
        │   ├── ChatInterface.tsx     # Query input
        │   └── QueryComparison.tsx   # Side-by-side results
        ├── types/index.ts            # TypeScript definitions
        └── App.tsx                   # Main application
```

## 🔑 Key Files to Understand

### 1. Ontology Definition (`backend/ontology/ecommerce-ontology.ttl`)
The heart of the demo - defines customer classifications using OWL:

```turtle
ecom:VIPCustomer owl:equivalentClass [
    owl:onProperty ecom:hasLifetimeValue ;
    owl:someValuesFrom [ xsd:minInclusive 10000.00 ]
]

ecom:HighValueAtRiskCustomer owl:equivalentClass [
    owl:intersectionOf (ecom:VIPCustomer ecom:AtRiskCustomer)
]
```

**Key Insight:** These rules are *declarative* - the reasoner automatically classifies customers.

### 2. Ontology Manager (`backend/ontology_layer/ontology_manager.py`)
Implements OWL reasoning:
- Loads ontology into RDFLib graph
- Adds customer instances
- Applies OWL-RL reasoner
- Returns inferred classifications

**Key Methods:**
- `add_customer_instance()` - Add data to graph
- `apply_reasoning()` - Run OWL reasoner
- `find_customers_by_class()` - Query by inferred class

### 3. Query Translators (`backend/semantic_layer/query_translator.py`)
Two implementations showing the difference:

**SemanticQueryTranslator:**
- Hardcoded business rules
- Manual SQL condition building
- No automatic classification

**OntologyEnhancedTranslator:**
- Uses ontology for classification
- Automatic reasoning
- Semantic validation

### 4. Query Comparison Component (`frontend/src/components/QueryComparison.tsx`)
Visualization showing both approaches side-by-side with:
- Generated SQL
- Business logic location
- Advantages/limitations
- Reasoning statistics

## 💡 What Makes This Demo Effective

### 1. Concrete Example
- Real eCommerce use case everyone understands
- Sample data with realistic values
- Clear business problem (customer churn)

### 2. Visual Comparison
- Side-by-side results
- Color-coded differences
- Interactive demo

### 3. Multiple Layers of Understanding
- **Surface Level:** See the query work
- **Mid Level:** Understand the SQL generated
- **Deep Level:** Examine the OWL definitions

### 4. Complete Story
- Problem statement (scattered business rules)
- Solution (declarative ontology)
- Proof (working demo)
- Explanation (why it matters)

## 🎓 Learning Outcomes

After exploring this demo, you'll understand:

### Conceptual
- ✅ Difference between translation (semantic layer) and reasoning (ontology)
- ✅ What OWL `equivalentClass` does
- ✅ How automatic classification works
- ✅ Why declarative knowledge beats procedural code

### Technical
- ✅ How to use RDFLib and OWL-RL
- ✅ SHACL constraint validation
- ✅ Integrating ontologies with REST APIs
- ✅ LLM-powered query understanding

### Architectural
- ✅ When to use ontologies vs. semantic layers
- ✅ Hybrid architecture design
- ✅ Maintaining business rules separately from code
- ✅ Scaling knowledge representation

## 🚀 Quick Start

```bash
# Backend
cd backend
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
cd api && python main.py

# Frontend (new terminal)
cd frontend
npm install
npm run dev

# Open browser to http://localhost:5173
```

## 📊 Sample Data

5 customers demonstrate different classifications:

| Customer | LTV      | Inactive Days | Classifications                  |
|----------|----------|---------------|----------------------------------|
| Alice    | $15,750  | 120          | VIP + AtRisk + HighValueAtRisk  |
| Bob      | $12,500  | 95           | VIP + AtRisk + HighValueAtRisk  |
| Carol    | $8,900   | 15           | (none - below thresholds)       |
| David    | $22,300  | 7            | VIP (active)                    |
| Eve      | $11,200  | 105          | VIP + AtRisk + HighValueAtRisk  |

## 🎤 Elevator Pitch

> "Traditional semantic layers translate business questions into SQL. But they require business rules to be hardcoded in application logic. This demo shows how an ontology layer with OWL reasoning provides *automatic classification* - you define rules once in a declarative ontology, and the reasoner figures out which customers are VIP, at-risk, or both. Change the rules? Just edit the ontology file, no code deployment needed."

## 🔄 Extending the Demo

### Add New Classifications
Edit `ecommerce-ontology.ttl`:
```turtle
ecom:SuperVIPCustomer owl:equivalentClass [
    owl:onProperty ecom:hasLifetimeValue ;
    owl:someValuesFrom [ xsd:minInclusive 25000.00 ]
]
```

### Add Constraints
Edit `constraints.ttl`:
```turtle
ecom:EmailValidation a sh:NodeShape ;
    sh:targetClass ecom:Customer ;
    sh:property [
        sh:path ecom:email ;
        sh:pattern "^[a-z]+@company\\.com$"
    ] .
```

### Add More Customers
In `backend/api/main.py`, update `SAMPLE_CUSTOMERS` array.

## 📚 Documentation Index

- **README.md** - Complete setup and usage guide
- **QUICKSTART.md** - 5-minute setup checklist
- **DEMO_GUIDE.md** - 15-minute presentation script with talking points
- **ARCHITECTURE.md** - Visual diagrams showing data flow and reasoning

## 🎯 Success Metrics

Demo is successful if audience can:
1. Explain the difference between semantic layer and ontology layer
2. Understand how OWL reasoning provides automatic classification
3. Recognize when ontologies add value (complex domains, changing rules)
4. See the maintainability benefits of declarative knowledge

## 🔗 Next Steps

**For Learning:**
- Explore the ontology file in Protégé
- Modify classification rules and see results
- Add new customer types
- Study the reasoner output

**For Implementation:**
- Start with one complex business rule
- Build ontology incrementally
- Integrate with existing systems
- Consider specialized reasoners (Pellet, HermiT) for production

**For Deeper Knowledge:**
- OWL 2 Web Ontology Language Primer
- SHACL Shapes Constraint Language
- Semantic Web technologies
- Knowledge graph architectures

## 🙏 Credits

Built to demonstrate the power of ontologies in modern data architectures.

Technologies used:
- **Backend**: Python, FastAPI, RDFLib, OWL-RL, PySHACL
- **Frontend**: React, TypeScript, Vite
- **AI**: Claude (Anthropic) for query understanding
- **Standards**: OWL 2, SHACL, RDF, Turtle

---

**Ready to see ontologies in action? Start with QUICKSTART.md!**
