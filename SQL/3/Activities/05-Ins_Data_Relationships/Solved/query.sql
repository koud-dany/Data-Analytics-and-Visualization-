-- Query children table
SELECT * FROM child;

-- Query parents table
SELECT * FROM parent;

-- Query child_parent table
SELECT * FROM child_parent;

-- Query to display the many-to-many relationships
SELECT child.name as child, child_parent.child_id, parent.name as parent, child_parent.parent_id
FROM child
LEFT JOIN child_parent
ON child_parent.child_id = child.id
LEFT JOIN parent
ON child_parent.parent_id = parent.id;
