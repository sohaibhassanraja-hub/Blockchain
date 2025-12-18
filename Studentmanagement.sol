// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentManagement {

    // 1. Define Student struct
    struct Student {
        uint id;
        string name;
        uint age;
        string department;
        bool isAvailable;
    }

    // Mapping to store students using id
    mapping(uint => Student) private studentData;

    // Add a new student's data
    function addStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {
        require(!studentData[_id].isAvailable, "Student already exists");

        studentData[_id] = Student(
            _id,
            _name,
            _age,
            _department,
            true
        );
    }

    // Update an existing student's data
    function updateStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {
        require(studentData[_id].isAvailable, "Student does not exist");

        studentData[_id].name = _name;
        studentData[_id].age = _age;
        studentData[_id].department = _department;
    }

    // Retrieve a student's data by id
    function getStudent(uint _id)
        public
        view
        returns (uint, string memory, uint, string memory)
    {
        require(studentData[_id].isAvailable, "Student does not exist");

        Student memory s = studentData[_id];
        return (s.id, s.name, s.age, s.department);
    }
}
