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

SELECT patient_id, age, sex FROM patients WHERE diagnosis = 'Lung Cancer' AND smoker = 'Yes';