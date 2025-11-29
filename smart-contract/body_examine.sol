// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

/**
 * @title Medical Records
 * @dev Store & retrieve patient details in Medical Records using ERC721
 */
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol";

contract Body_Examine is ERC721Enumerable {
    mapping(uint256 => tests) patienttests;
    mapping(uint256 => scan) scantests;
    mapping(uint256 => system) systemexamine;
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

    struct tests {
        uint256 patient_id;
        string blood_test;
        string urine_test;
        string ecg;
        string mri_scan;
        string ct_scan;
        string xray;
        string lab_test;
    }
    tests t;

    struct scan {
        uint256 patient_id;
        string built;
        string nouirishment;
        string eyes;
        string tongue;
        uint64 pulse;
        uint64 temp;
        string blood_pressure;
        uint64 respiratory_rate;
    }
    scan s;

    struct system {
        uint256 patient_id;
        string cns;
        string cvs;
        string rs;
        string abdomen;
    }
    system sys;

    address owner;

    constructor() ERC721("MedicalCoin", "MEDC") {
        owner = 0x34d8bC94989BbE14BCfd98E0550201ba4970B776; // Doctor's address
    }

    modifier isOwner() {
        require(msg.sender == owner, "Access is not allowed");
        _;
    }

    /** @dev Returns the name of the token */
    function namedecl() public view returns (string memory) {
        return name();
    }

    /** @dev Returns the symbol of the token */
    function symboldecl() public view returns (string memory) {
        return symbol();
    }

    /** @dev Returns the total number of tokens */
    function totalSupplycount() public view returns (uint256) {
        return totalSupply();
    }

    /** @dev Mint token for patient medical record */
    function medical_record(uint256 patient_id) public {
        _mint(msg.sender, patient_id);
        patientlist[patient_id] = p;
    }

    /** @dev Store previous record dates */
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
        return (prr.previous);
    }

    /** @dev Store investigations */
    function investigations(
        uint256 patient_id,
        string memory _blood_test,
        string memory _urine_test,
        string memory _ecg,
        string memory _mri_scan,
        string memory _ct_scan,
        string memory _xray,
        string memory _lab_test
    ) public isOwner {
        t.blood_test = _blood_test;
        t.urine_test = _urine_test;
        t.ecg = _ecg;
        t.mri_scan = _mri_scan;
        t.ct_scan = _ct_scan;
        t.xray = _xray;
        t.lab_test = _lab_test;

        patienttests[patient_id] = t;
    }

    /** @dev Retrieve investigations */
    function get_investigations(
        uint256 patient_id
    )
        public
        view
        returns (
            string memory,
            string memory,
            string memory,
            string memory,
            string memory,
            string memory,
            string memory
        )
    {
        tests memory tt = patienttests[patient_id];
        return (
            tt.blood_test,
            tt.urine_test,
            tt.ecg,
            tt.mri_scan,
            tt.ct_scan,
            tt.xray,
            tt.lab_test
        );
    }

    /** @dev Store general examination */
    function general_examin(
        uint256 patient_id,
        string memory _built,
        string memory _nouirishment,
        string memory _eyes,
        string memory _tongue,
        uint64 _pulse,
        string memory _blood_pressure,
        uint64 _temp,
        uint64 _respiratory_rate
    ) public isOwner {
        s.built = _built;
        s.nouirishment = _nouirishment;
        s.eyes = _eyes;
        s.tongue = _tongue;
        s.pulse = _pulse;
        s.blood_pressure = _blood_pressure;
        s.temp = _temp;
        s.respiratory_rate = _respiratory_rate;

        scantests[patient_id] = s;
    }

    /** @dev Retrieve general examination */
    function get_general_examin(
        uint256 patient_id
    )
        public
        view
        returns (
            string memory,
            string memory,
            string memory,
            string memory,
            uint64,
            string memory,
            uint64,
            uint64
        )
    {
        scan memory ss = scantests[patient_id];
        return (
            ss.built,
            ss.nouirishment,
            ss.eyes,
            ss.tongue,
            ss.pulse,
            ss.blood_pressure,
            ss.temp,
            ss.respiratory_rate
        );
    }

    /** @dev Store systemic examination */
    function sys_examin(
        uint256 patient_id,
        string memory _cvs,
        string memory _cns,
        string memory _rs,
        string memory _abdomen
    ) public isOwner {
        sys.cvs = _cvs;
        sys.cns = _cns;
        sys.rs = _rs;
        sys.abdomen = _abdomen;

        systemexamine[patient_id] = sys;
    }

    /** @dev Retrieve systemic examination */
    function get_sys_examin(
        uint256 patient_id
    )
        public
        view
        returns (string memory, string memory, string memory, string memory)
    {
        system memory sy = systemexamine[patient_id];
        return (sy.cvs, sy.cns, sy.rs, sy.abdomen);
    }
}
