-- Purpose: Calculate the Gross Margin for the company.
-- This stored procedure calculates the gross margin by subtracting the total cost of goods sold (COGS)
-- from the total revenue and then dividing by total revenue.

-- Create or replace the stored procedure
CREATE OR REPLACE PROCEDURE CalculateGrossMargin()
  RETURNS FLOAT
  LANGUAGE JAVASCRIPT
  EXECUTE AS CALLER
AS
$$
  try {
    // Declare variables
    var totalRevenue = 0;
    var totalCOGS = 0;

    // Query to fetch sales revenue
    var revenueQuery = `
      SELECT revenue
      FROM Sales
      WHERE status = 'Completed';
    `;

    -- Grant SELECT permission on Sales table
    GRANT SELECT ON TABLE Sales TO ROLE analyst_role;

    var revenueStatement = snowflake.createStatement({sqlText: revenueQuery});
    var revenueResultSet = revenueStatement.execute();

    // Loop through the results and calculate total revenue
    while (revenueResultSet.next()) {
      totalRevenue += revenueResultSet.getColumnValue(1);
    }

    // Query to fetch the cost of goods sold (COGS)
    var cogsQuery = `
      SELECT cost
      FROM Expenses
      WHERE category = 'COGS';
    `;

    -- Grant SELECT permission on Expenses table
    GRANT SELECT ON TABLE Expenses TO ROLE analyst_role;

    var cogsStatement = snowflake.createStatement({sqlText: cogsQuery});
    var cogsResultSet = cogsStatement.execute();

    // Loop through the results and calculate total COGS
    while (cogsResultSet.next()) {
      totalCOGS += cogsResultSet.getColumnValue(1);
    }

    // Calculate gross margin
    var grossMargin = (totalRevenue === 0) ? 0 : (totalRevenue - totalCOGS) / totalRevenue;

    return grossMargin;
  } catch (err) {
    // Handle errors gracefully
    return -1; -- Return -1 to indicate an error
  }
$$;

-- Grant execute permissions to a role or user
GRANT EXECUTE ON PROCEDURE CalculateGrossMargin() TO ROLE analyst_role;
