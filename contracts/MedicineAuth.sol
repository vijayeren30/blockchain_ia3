// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title MedicineAuth
 * @dev A simple contract to register and verify medicine batches on the blockchain.
 */
contract MedicineAuth {

    // Defines the structure for a medicine batch
    struct Medicine {
        string name;
        string id;
        string manufacturer;
        uint256 expiry;
        bool isRegistered; // Flag to check if the medicine is genuinely registered
    }

    // A mapping from the batch ID (a string) to the Medicine struct
    mapping(string => Medicine) public medicines;

    /**
     * @dev Registers a new medicine batch to the blockchain.
     * @param _name The official name of the medicine.
     * @param _id The unique batch ID.
     * @param _manufacturer The name of the manufacturer.
     * @param _expiry The UNIX timestamp of the expiry date.
     */
    function registerMedicine(
        string memory _name,
        string memory _id,
        string memory _manufacturer,
        uint256 _expiry
    ) public {
        // Ensure the batch ID hasn't been registered already (optional check)
        require(!medicines[_id].isRegistered, "Batch ID already registered.");

        // Store the new medicine details in the mapping
        medicines[_id] = Medicine(_name, _id, _manufacturer, _expiry, true);
    }

    /**
     * @dev Verifies a medicine batch by its ID.
     * @param _id The batch ID to verify.
     * @return A boolean (true if registered), the name, and the manufacturer.
     */
    function verifyMedicine(string memory _id)
        public
        view
        returns (bool, string memory, string memory)
    {
        // Retrieve the medicine from storage
        Medicine storage med = medicines[_id];

        // Check the 'isRegistered' flag
        if (med.isRegistered) {
            // Found: Return true and the data
            return (true, med.name, med.manufacturer);
        } else {
            // Not Found: Return false and empty strings
            return (false, "", "");
        }
    }
}
