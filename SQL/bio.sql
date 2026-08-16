SELECT gene_name FROM genes WHERE chromosome = '17';
SELECT * FROM expression WHERE expression_level > 200;
SELECT genes.gene_name, expression.sample_id, expression.expression_level
FROM expression
JOIN genes ON expression.gene_id = genes.gene_id
ORDER BY expression.expression_level DESC;
SELECT genes.gene_name, AVG(expression.expression_level) AS avg_expression
FROM expression
JOIN genes ON expression.gene_id = genes.gene_id
GROUP BY genes.gene_name;

SELECT genes.gene_id, genes.gene_name, genes.chromosome, variants.variant_type, variants.clinical_significance
FROM variants
JOIN genes ON variants.gene_id = genes.gene_id
WHERE variants.clinical_significance = 'Pathogenic' OR variants.clinical_significance = 'Likely Pathogenic';

SELECT patient_id, age, sex FROM patients WHERE diagnosis = 'Lung Cancer' AND smoker = 'Yes';

SELECT * FROM genes;
SELECT * FROM patients;
SELECT * FROM samples;
SELECT * FROM expression;
SELECT * FROM variants;