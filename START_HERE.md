# 🎯 START HERE

Welcome to the **eCommerce Semantic Query Demo**!

This is a complete working prototype demonstrating why **Ontology Layers** matter in semantic data architectures.

## 🚀 Quick Start (Choose Your Path)

### Path 1: Just Run It (5 minutes)
```bash
./setup.sh          # Install everything
./start-demo.sh     # Start the demo
# Open http://localhost:5173
```

### Path 2: Understand First, Then Run (15 minutes)
1. Read [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md) - Overview
2. Read [ARCHITECTURE.md](ARCHITECTURE.md) - Visual diagrams
3. Run the demo
4. Read [DEMO_GUIDE.md](DEMO_GUIDE.md) - Presentation script

### Path 3: Deep Dive (1 hour)
1. Read [README.md](README.md) - Full documentation
2. Explore the ontology: `backend/ontology/ecommerce-ontology.ttl`
3. Study the code: `backend/ontology_layer/ontology_manager.py`
4. Run and experiment with the demo
5. Modify the ontology and see results change

## 📁 Documentation Map

```
START_HERE.md  ← You are here
│
├─ PROJECT_SUMMARY.md       ★ Best overview
│  └─ What's included, key concepts, quick pitch
│
├─ QUICKSTART.md            ★ For running demo
│  └─ 5-min checklist, troubleshooting
│
├─ DEMO_GUIDE.md            ★ For presenting
│  └─ 15-min script, talking points, Q&A
│
├─ ARCHITECTURE.md          ★ For understanding
│  └─ Visual diagrams, data flows, reasoning examples
│
└─ README.md                ★ Full reference
   └─ Complete setup, API docs, customization
```

## 🎓 What You'll Learn

### In 5 Minutes
- ✅ Ontologies provide **automatic reasoning**, not just translation
- ✅ Business rules defined **declaratively** in OWL, not code
- ✅ **SHACL validation** ensures data quality

### In 15 Minutes
- ✅ How **OWL-RL reasoning** automatically classifies customers
- ✅ **Class intersections** (VIP ⊓ AtRisk = HighValueAtRisk)
- ✅ Why this is **more maintainable** than hardcoded rules

### In 1 Hour
- ✅ Complete **ontology-enhanced architecture**
- ✅ **RDFLib + OWL-RL** implementation details
- ✅ Integration with **LLM query understanding**
- ✅ When ontologies add value vs. when they're overkill

## 🎯 The Demo in 30 Seconds

**Query:** "Show me VIP customers who might be at risk of churning"

**Semantic Layer Approach:**
```python
# Hardcoded rules
WHERE lifetime_value >= 10000 
  AND days_since_last_order >= 90
```
❌ Rules in code, manual conditions, no reasoning

**Ontology Approach:**
```turtle
# Declarative OWL definition
HighValueAtRiskCustomer ≡ VIPCustomer ⊓ AtRiskCustomer
```
✅ Automatic classification, semantic reasoning, SHACL validation

## 📊 Sample Results

The demo classifies 5 customers:
- **3 customers** → Automatically classified as HighValueAtRiskCustomer
- **1 customer** → VIP but not at risk (active)
- **1 customer** → Not VIP (below threshold)

All through **OWL reasoning**, not SQL WHERE clauses!

## 🔧 Setup Requirements

- Python 3.9+ (for backend)
- Node.js 18+ (for frontend)
- Anthropic API Key (optional, demo works without it)

## 📞 Getting Help

### Setup Issues
→ Check [QUICKSTART.md](QUICKSTART.md) troubleshooting section

### Understanding the Code
→ Read [ARCHITECTURE.md](ARCHITECTURE.md) diagrams

### Presenting the Demo
→ Follow [DEMO_GUIDE.md](DEMO_GUIDE.md) script

### API Documentation
→ See [README.md](README.md) API section

## 🎬 Ready to Start?

### For Developers:
```bash
./setup.sh      # One-time setup
./start-demo.sh # Run the demo
```

### For Decision Makers:
1. Watch someone run the demo (5 min)
2. See the comparison table
3. Understand: "Rules in ontology > Rules in code"

### For Researchers:
1. Explore `ecommerce-ontology.ttl`
2. Study the reasoner implementation
3. Experiment with new classifications

## 💡 Key Insight

> **Semantic layers** translate business questions to SQL.
> **Ontology layers** *reason* about your domain.

When you have complex business rules that change frequently, ontologies provide:
- ✅ Automatic classification via OWL reasoning
- ✅ Declarative knowledge representation
- ✅ Semantic validation with SHACL
- ✅ Better maintainability

## 🚀 Let's Go!

**Quickest path to "wow":**
```bash
./setup.sh && ./start-demo.sh
# Then open http://localhost:5173
# Click "Use suggested query" → "Query"
# Compare the two approaches side-by-side
```

**Questions?** Check the relevant documentation file above.

**Ready to present?** Start with [DEMO_GUIDE.md](DEMO_GUIDE.md)

**Want to modify?** See [README.md](README.md) customization section

---

**Built to demonstrate the power of ontologies in semantic architectures** 🎓
