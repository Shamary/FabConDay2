-- Create a view that provides risk insight for suppliers.
-- Assumes tables SupplyChain.Suppliers and SupplyChain.SupplierPerformance exist.

CREATE VIEW SupplyChain.vw_SupplierRiskInsights
AS
SELECT
    s.SupplierID,
    s.SupplierName,
    p.OnTimeDeliveryRate,
    p.QualityScore,
    p.RiskScore,
    CASE
        WHEN p.RiskScore >= 40 THEN 'High Risk'
        WHEN p.RiskScore BETWEEN 20 AND 39 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS RiskCategory
FROM SupplyChain.Suppliers AS s
INNER JOIN SupplyChain.SupplierPerformance AS p
    ON s.SupplierID = p.SupplierID;

GO

