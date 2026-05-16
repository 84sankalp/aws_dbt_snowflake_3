# AWS dBT Snowflake Retail Project

A comprehensive data transformation and analytics project combining AWS infrastructure with dBT (data build tool) and Snowflake data warehouse. This project implements a modern data lakehouse architecture for retail business intelligence.

## 📋 Project Overview

This repository demonstrates a complete end-to-end data pipeline implementing the **medallion architecture** (Bronze → Silver → Gold) for retail analytics. The project leverages:

- **dBT Core** (v1.11.8+) - Data transformation and orchestration
- **Snowflake** - Cloud data warehouse for storage and analytics
- **Python** (3.12+) - Scripting and orchestration
- **AWS** - Infrastructure and data pipeline hosting

### Key Features

✅ **Medallion Architecture** - Bronze (raw), Silver (cleansed), Gold (business-ready) layers  
✅ **Incremental Processing** - Efficient handling of data updates and late-arriving facts  
✅ **Data Validation** - Built-in tests and quality checks  
✅ **Modular Structure** - Organized models, seeds, and analyses  
✅ **Version Control** - Comprehensive Python dependency management with UV  
✅ **Retail Focus** - Optimized for customer, order, and product data flows  

---

## 📁 Project Structure

```
aws_dbt_snowflake_3/
├── main.py                          # Entry point for Python execution
├── pyproject.toml                   # Project metadata and dependencies
├── uv.lock                          # Locked dependency versions
├── .python-version                  # Python version specification (3.12)
├── .gitignore                       # Git ignore rules
│
├── retail_dbt_snowflake/           # dBT Project Directory
│   ├── dbt_project.yml             # dBT project configuration
│   ├── profiles.yml                # Snowflake connection credentials
│   ├── README.md                   # dBT-specific documentation
│   ├── .user.yml                   # User-specific configurations
│   │
│   ├── models/                     # dBT models organized by layer
│   │   ├── staging/                # Staging layer (views)
│   │   ├── bronze/                 # Bronze layer (incremental raw data)
│   │   ├── silver/                 # Silver layer (incremental transformed data)
│   │   └── gold/                   # Gold layer (final business tables)
│   │
│   ├── seeds/                      # Seed data for loading reference tables
│   ├── snapshots/                  # Snapshot configurations for SCD Type 2
│   ├── tests/                      # dBT tests for data quality validation
│   ├── macros/                     # Custom dBT macros and functions
│   └── analyses/                   # Ad-hoc analyses and queries
│
├── source_files/                   # Raw CSV source data files
│   ├── customers.csv               # Master customer data
│   ├── customers_incremental.csv   # New/updated customer records
│   ├── customers_late_arriving_data.csv  # Late-arriving customer facts
│   ├── orders.csv                  # Master order data
│   ├── orders_incremental.csv      # New/updated order records
│   ├── order_items.csv             # Order line items
│   ├── order_items_incremental.csv # New/updated order items
│   ├── products.csv                # Master product data
│   └── products_incremental.csv    # New/updated product records
│
└── logs/                           # Execution and dBT logs
```

---

## 🚀 Quick Start

### Prerequisites

- **Python 3.12+** installed
- **UV package manager** installed ([install guide](https://docs.astral.sh/uv/))
- **Snowflake Account** with appropriate credentials
- **AWS CLI** configured (if deploying to AWS)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/TheCloudDataArch/aws_dbt_snowflake_3.git
   cd aws_dbt_snowflake_3
   ```

2. **Install dependencies using UV:**
   ```bash
   uv sync
   ```

3. **Verify Python version:**
   ```bash
   python --version  # Should be 3.12+
   ```

### Configuration

1. **Update Snowflake Credentials:**
   Edit `retail_dbt_snowflake/profiles.yml` with your Snowflake account details:
   ```yaml
   retail_dbt_snowflake:
     outputs:
       dev:
         account: YOUR_ACCOUNT_ID
         database: retail
         user: YOUR_USERNAME
         password: YOUR_PASSWORD
         role: ACCOUNTADMIN
         warehouse: compute_wh
         schema: default_schema
         threads: 1
     target: dev
   ```

   ⚠️ **Security Warning:** Use environment variables or secret management for credentials:
   ```yaml
   account: "{{ env_var('DBT_SNOWFLAKE_ACCOUNT') }}"
   user: "{{ env_var('DBT_SNOWFLAKE_USER') }}"
   password: "{{ env_var('DBT_SNOWFLAKE_PASSWORD') }}"
   ```

2. **Load source data:**
   Place CSV files from `source_files/` into your Snowflake raw stage.

### Running the Pipeline

**Execute the complete transformation pipeline:**
```bash
cd retail_dbt_snowflake
dbt run
```

**Run data quality tests:**
```bash
dbt test
```

**Generate documentation:**
```bash
dbt docs generate
dbt docs serve
```

**Run the Python entry point:**
```bash
python main.py
```

---

## 📊 Data Architecture

### Medallion Layers

#### **Bronze Layer** (Raw/Landing)
- Raw, unprocessed data from source systems
- Materialization: **Incremental tables**
- Schema: `bronze`
- Purpose: Preserve raw data integrity for audit trails

#### **Silver Layer** (Cleansed/Transformed)
- Cleaned, standardized, and deduplicated data
- Materialization: **Incremental tables**
- Schema: `silver`
- Purpose: Business-ready data with quality validations

#### **Gold Layer** (Business/Analytics)
- Aggregated, joined, and optimized data for analytics
- Materialization: **Final tables**
- Schema: `gold`
- Purpose: Executive dashboards and BI tool consumption

#### **Staging Layer** (Intermediate)
- Temporary transformations and calculations
- Materialization: **Views**
- Schema: `staging`
- Purpose: Modular, reusable transformation logic

### Data Entities

- **Customers** - Customer master data with incremental updates
- **Orders** - Order header information and history
- **Order Items** - Line-level order details and product relationships
- **Products** - Product catalog and properties
- **Late-Arriving Facts** - Handling of data arriving after initial loads

---

## 🔄 Incremental Processing

This project implements **incremental models** for efficient data updates:

```jinja2
{{
  config(
    materialized = 'incremental',
    unique_key = ['customer_id'],
    on_schema_change = 'fail'
  )
}}

SELECT 
    customer_id,
    customer_name,
    load_timestamp
FROM source_data
WHERE load_timestamp >= (SELECT MAX(load_timestamp) FROM {{ this }})
```

**Benefits:**
- ⚡ Faster transformation times
- 💰 Reduced compute costs
- 📈 Scalable for large datasets
- 🔄 Automatic late-arriving data handling

---

## ✅ Data Quality & Testing

dBT tests ensure data integrity across transformations:

```bash
# Run all tests
dbt test

# Run tests for specific model
dbt test -s model_name

# Run tests with detailed output
dbt test --debug
```

**Test Types:**
- **Generic Tests** - Not nulls, unique, referential integrity
- **Custom Tests** - Business logic validation
- **dBT Assertions** - Advanced data quality checks

---

## 📦 Dependencies

### Core Dependencies
- **dbt-core** (≥1.11.8) - dBT framework
- **dbt-snowflake** (≥1.11.4) - Snowflake adapter
- **Python** (3.12+) - Runtime environment

### Management
- **UV** - Fast, reliable Python package manager
- **uv.lock** - Dependency lock file for reproducible builds

**View full dependencies:**
```bash
uv pip list
```

---

## 🛠️ Development Workflow

### Running dBT Commands

```bash
# Run all models
dbt run

# Run models in specific path
dbt run -s path.to.models

# Run with full refresh
dbt run --full-refresh

# Test specific model
dbt test -s model_name

# Generate documentation
dbt docs generate
dbt docs serve  # Opens on http://localhost:8000

# Debug connectivity
dbt debug

# Execute analyses
dbt run-operation macro_name
```

### Best Practices

1. **Use Git branches** for feature development
2. **Write tests** for all new models
3. **Document** models in YAML with descriptions
4. **Review** dbt artifacts before committing
5. **Monitor** execution logs in `logs/` directory

---

## 🔐 Security Considerations

### Credentials Management

⚠️ **Never commit secrets to version control!**

Use environment variables:
```bash
export DBT_SNOWFLAKE_ACCOUNT="account_id"
export DBT_SNOWFLAKE_USER="username"
export DBT_SNOWFLAKE_PASSWORD="password"
```

Or use Snowflake key-pair authentication:
```yaml
private_key_path: ~/.ssh/snowflake_rsa
private_key_passphrase: "{{ env_var('SNOWFLAKE_KEY_PASS') }}"
```

### AWS Integration

If deploying on AWS:
- Use **IAM roles** for authentication
- Enable **CloudTrail** logging
- Implement **VPC endpoints** for Snowflake connectivity
- Use **Secrets Manager** for credential storage

---

## 📈 Performance Optimization

### Snowflake Configuration
- **Warehouse Size**: Adjust based on workload (compute_wh is configurable)
- **Query Acceleration Service**: Enable for large result sets
- **Materialization Strategy**: Use incremental for large fact tables

### dBT Optimization
- **Threads**: Increase for faster model execution
- **Adaptive Parsing**: Enabled by default in dBT 1.3+
- **Partial Parsing**: Reduces parsing time on incremental runs

### Query Optimization
```yaml
# In dbt_project.yml
models:
  retail_dbt_snowflake:
    gold:
      +cluster_by: "date_key"  # For time-series data
```

---

## 🐛 Troubleshooting

### Common Issues

**Issue: "Connection failed to Snowflake"**
```bash
# Verify credentials in profiles.yml
dbt debug
# Check network connectivity and firewall rules
```

**Issue: "Model compilation error"**
```bash
# Clear parsed cache and retry
rm -rf target/
dbt parse
dbt run
```

**Issue: "Late-arriving data not processed"**
- Check timestamp columns in incremental logic
- Review `on_schema_change` configuration
- Verify data ordering in source files

### Logs

Check execution logs in:
- `retail_dbt_snowflake/logs/dbt.log` - dBT execution details
- `logs/` - General pipeline logs

---

## 📚 Resources & Documentation

- **dBT Documentation**: https://docs.getdbt.com/
- **Snowflake dBT Adapter**: https://docs.getdbt.com/reference/warehouse-setups/snowflake-setup
- **Medallion Architecture**: https://www.databricks.com/glossary/medallion-architecture
- **dBT Community**: https://community.getdbt.com/
- **Snowflake Documentation**: https://docs.snowflake.com/

---

## 🤝 Contributing

Contributions are welcome! Please:

1. Create a feature branch: `git checkout -b feature/amazing-feature`
2. Commit changes: `git commit -m 'Add amazing feature'`
3. Push to branch: `git push origin feature/amazing-feature`
4. Open a Pull Request

### Code Standards
- Follow dBT best practices
- Add tests for all new models
- Update documentation
- Maintain consistent naming conventions

---

## 📝 License

This project is open source and available under the MIT License.

---

## 👤 Author

**TheCloudDataArch**  
GitHub: [@TheCloudDataArch](https://github.com/TheCloudDataArch)

---

## 📞 Support

For issues, questions, or suggestions:
- Open a GitHub Issue
- Check existing discussions
- Review dBT documentation
- Consult Snowflake documentation

---

## 🗺️ Roadmap

- [ ] CI/CD pipeline with GitHub Actions
- [ ] Advanced ML feature engineering in Gold layer
- [ ] Real-time data streaming integration
- [ ] dBT Cloud deployment
- [ ] Terraform infrastructure as code
- [ ] Monitoring and alerting setup
- [ ] Performance benchmarking suite

---

**Last Updated**: May 2026  
**Version**: 0.1.0  
**Status**: Active Development
