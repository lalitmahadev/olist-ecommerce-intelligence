# olist-ecommerce-intelligence

**Project Overview :**
End - To - End data Engineering , Machine learning , RAG and Agent project using Databricks and the olist Brazilian E-commerce dataset.
The project integrated large- scale data processing, business intelligence, machine learning , retrival-argumented generation(RAG),and an Ai agent to analyze sales performance, customer behavior, and delivery  risk.

**Technology stack :**
* Data engineering  - databricks, pyspark, spark SQL
* Storage - Databricks Volume, delta lake
* Data Architecture - Medallion architecture (Bronze, silver, Gold)
* Machine learning - Python, scikit-learn, ML flow
* RAG - sentence transformation , vector embeddings, similarity search
* LLM - Databricks model serving (meta Llama 3.3 70B)
* Ai agent - python, sql, ml prediction , review search
* visualization - Databricks dashboard
* Version control - Git ,GitHub

  **Architecture :**
  Olist Raw Data - Bronze -> Silver -> Gold
  Gold analytical dataset feed business analytics and ai application
  * Dashboard
  * late - delivery risk prediction
  * customer review RAG system
  * Multi- tool Ai analytics
 
**  Project Modules** :
  1. Data Engineering :
     * Ingested nine olist source datasets.
     * implemented Bronze, Silver and Gold layers.
     * Performed data cleaning and transformation using pyspark.
     * Created analytical fact tables and aggregated business tables.
     * Stores processed using delta lake 
  2. Business Intelligence :
     * Developed a Dashboard covering-
      * Monthly sales and revenue trends.
      * product category performance.
      * customer and seller performance.
      * state level delivery performance
      * Delivery dealys and customer review
    
  3. Machine Learning :
     * Developed a late delivery classification model to identify orders with elevated delivery risk.
      * Feature engineering
      * Model training and eveluation
      * ML flow experiment tracking
      * Unity catalog model registration
      * model inference through python
         
  4. Retrieval - Augmented Generation :
     Developed a sematic searching system over customer review
      * Processed 37,034 review records.
      * Generated 384 - dimensional embedding.
      * use multilingual sentence transformation.
      * implemented similarity - base retrieval
      * connected retrieved reviews to  
