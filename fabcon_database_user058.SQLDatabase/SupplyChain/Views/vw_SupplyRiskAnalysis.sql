-- Create a view that provides supply risk analysis by combining warehouse stock with supplier performance.
-- Assumes tables SupplyChain.Warehouse, SupplyChain.Suppliers, and SupplyChain.SupplierPerformance exist.

CREATE VIEW SupplyChain.vw_SupplyRiskAnalysis
AS
SELECT
    w.ProductID,
    s.SupplierName,
    w.QuantityOnHand,
    p.RiskScore,
    CASE
        WHEN w.QuantityOnHand < 20
             AND p.RiskScore > 30 THEN 'High Supply Risk'
        WHEN w.QuantityOnHand < 50 THEN 'Potential Risk'
        ELSE 'Stable'
    END AS SupplyRiskLevel
FROM SupplyChain.Warehouse AS w
INNER JOIN SupplyChain.Suppliers AS s
    ON w.SupplierID = s.SupplierID
INNER JOIN SupplyChain.SupplierPerformance AS p
    ON s.SupplierID = p.SupplierID;

GO

