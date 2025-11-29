// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

/**
 * @title Medical Records
 * @dev Store & retrieve patient details using ERC721Enumerable
 */

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol";

contract Records is ERC721Enumerable {
    mapping(uint256 => insurance) insurancelist;
    mapping(uint256 => history) patienthistory;
    mapping(uint256 => past) pasthistory;
    mapping(uint256 => diag) diagnosis;
    mapping(uint256 => treat) treatment;
    mapping(uint256 => prev) prevdates;
    mapping(uint256 => patient) patientlist;

    struct patient {
        uint256 patient_id;
    }
    patient p;

    struct prev {
        uint256 patient_id;
        string previous;
    }
    prev pr;

    struct insurance {
        uint256 patient_id;
        string applicable;
        uint64 policy_no;
        string insurer;
        string policy_type;
        string policy_limit;
    }
    insurance i;

    struct history {
        uint256 patient_id;
        string complaints;
        string duration;
    }
    history hi;

    struct past {
        uint256 patient_id;
        string family_history;
        string personal_history;
        string drug_history;
    }
    past pa;

    struct diag {
        uint256 patient_id;
        string diag_summary;
        string prescription;
    }
    diag d;

    struct treat {
        string treatment;
        string date_treatment;
        uint256 doctor_id;
        uint256 hospital_id;
        string discharge;
        string follow_up;
    }
    treat tr;

    address owner;

    /** 
     * @dev Constructor: create token & assign doctor as owner 
     */
    constructor() ERC721("AmritaMedicalCoin", "AMC") {
        owner = 0x34d8bC94989BbE14BCfd98E0550201ba4970B776; // Doctor's address
    }

    /** Modifier to restrict access only to doctor */
    modifier isOwner() {
        require(msg.sender == owner, "Access is not allowed");
        _;
    }

    /** @dev Display token name */
    function namedecl() public view returns (string memory) {
        return name();
    }

    /** @dev Display token symbol */
    function symboldecl() public view returns (string memory) {
        return symbol();
    }

    /** @dev Display total tokens */
    function totalSupplycount() public view returns (uint256) {
        return totalSupply();
    }

    /** @dev Mint token for patient medical record */
    function medical_record(uint256 patient_id) public {
        _mint(msg.sender, patient_id);
        patientlist[patient_id] = p;
    }

    /** @dev Store previous record update dates */
    function previous_dates(
        uint256 patient_id,
        string memory _previous
    ) public isOwner {
        pr.previous = _previous;
        prevdates[patient_id] = pr;
    }

    /** @dev Retrieve previous record dates */
    function get_previous_dates(
        uint256 patient_id
    ) public view returns (string memory) {
        prev memory prr = prevdates[patient_id];
        return prr.previous;
    }

    /** @dev Store insurance details */
    function insurance_details(
        uint256 patient_id,
        string memory _applicable,
        uint64 _policy_no,
        string memory _insurer,
        string memory _policy_type,
        string memory _policy_limit
    ) public isOwner {
        i.applicable = _applicable;
        i.policy_no = _policy_no;
        i.insurer = _insurer;
        i.policy_type = _policy_type;
        i.policy_limit = _policy_limit;

        insurancelist[patient_id] = i;
    }

    /** @dev Retrieve insurance details */
    function get_insurance(
        uint256 patient_id
    )
        public
        view
        returns (
            string memory,
            uint64,
            string memory,
            string memory,
            string memory
        )
    {
        insurance memory ii = insurancelist[patient_id];
        return (
            ii.applicable,
            ii.policy_no,
            ii.insurer,
            ii.policy_type,
            ii.policy_limit
        );
    }

    /** @dev Store present illness */
    function present_illness(
        uint256 patient_id,
        string memory _complaints,
        string memory _duration
    ) public isOwner {
        hi.complaints = _complaints;
        hi.duration = _duration;

        patienthistory[patient_id] = hi;
    }

    /** @dev Retrieve present illness */
    function get_present_illness(
        uint256 patient_id
    ) public view returns (string memory, string memory) {
        history memory hii = patienthistory[patient_id];
        return (hii.complaints, hii.duration);
    }

    /** @dev Store past illness */
    function past_illness(
        uint256 patient_id,
        string memory _family_history,
        string memory _personal_history,
        string memory _drug_history
    ) public isOwner {
        pa.family_history = _family_history;
        pa.personal_history = _personal_history;
        pa.drug_history = _drug_history;

        pasthistory[patient_id] = pa;
    }

    /** @dev Retrieve past illness */
    function get_past_illness(
        uint256 patient_id
    ) public view returns (string memory, string memory, string memory) {
        past memory paa = pasthistory[patient_id];
        return (paa.family_history, paa.personal_history, paa.drug_history);
    }

    /** @dev Store functional diagnosis */
    function func_diagnosis(
        uint256 patient_id,
        string memory _diag_summary,
        string memory _prescription
    ) public isOwner {
        d.diag_summary = _diag_summary;
        d.prescription = _prescription;
        diagnosis[patient_id] = d;
    }

    /** @dev Retrieve functional diagnosis */
    function get_func_diagnosis(
        uint256 patient_id
    ) public view returns (string memory, string memory) {
        diag memory dd = diagnosis[patient_id];
        return (dd.diag_summary, dd.prescription);
    }

    /** @dev Store treatment summary */
    function treatment_summary(
        uint256 patient_id,
        string memory _treatment,
        string memory _date_treatment,
        uint256 _doctor_id,
        uint256 _hospital_id,
        string memory _discharge,
        string memory _follow_up
    ) public isOwner {
        tr.treatment = _treatment;
        tr.date_treatment = _date_treatment;
        tr.doctor_id = _doctor_id;
        tr.hospital_id = _hospital_id;
        tr.discharge = _discharge;
        tr.follow_up = _follow_up;

        treatment[patient_id] = tr;
    }

    /** @dev Retrieve treatment summary */
    function get_treatment_summary(
        uint256 patient_id
    )
        public
        view
        returns (
            string memory,
            string memory,
            uint256,
            uint256,
            string memory,
            string memory
        )
    {
        treat memory trr = treatment[patient_id];
        return (
            trr.treatment,
            trr.date_treatment,
            trr.doctor_id,
            trr.hospital_id,
            trr.discharge,
            trr.follow_up
        );
    }
}
