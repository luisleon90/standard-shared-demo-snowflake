--generate model
-- build model, rename a few columns
---- then add audit columns 
-----then build documentation / tests --> make edits

{{ add_default_columns() }}

--email should not be unique

-- add 'within Salesforce' to timestamp fields