export const BRANCH_MAP = {
  "1": "Head Office Angono",
  "2": "Pet Plans Guadalupe",
  "3": "Sucat Office"
};

export const ROLE_MAP = {
  "1": "Admin",
  "2": "Tech Support",
  "3": "Employee"
};

// Original flat map for displaying names globally
export const DEPARTMENT_MAP = {
  "1": "MIS",
  "2": "HR",
  "3": "Sales",
  "4": "Finance",
  "5": "E-Commerce",
  "6": "Managers",
  "7": "Okamura",
  "8": "FSD",
  "9": "Refurbishing",
  "10": "MMD",
  "11": "Billing",
  "12": "T&W",
  "13": "Imports",
  "14": "Admin",
  "15": "Purchasing",
  "16" : "SAD" ,
  "17" : "C&C", 
  "18" :"Marketing", 
};

// NEW: The Relationship Mapping
export const BRANCH_TO_DEPT = {
  "1": ["1", "2", "3", "16", "4", "5", "18", "6", ], // Angono IDs
  "2": ["7", "8", "17"],                     // Guadalupe IDs
  "3": ["9", "10", "11", "12", "13", "14", "15", "16"] // Sucat IDs
};