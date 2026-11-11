
1.
Know the relationship type of person has with the gym
V1(Email, First_name) :> Person(Person_ID, First_name, Last_name), Person_Client(Person_ID)

Know the a specific gym class what time it started
V2(Class_Name, Schedule_Time, Gym_Id) :> Gym(Gym_ID), Classes(Gym_ID, Class_Name, Schedule_Time)

2.
Classes(FK_GYM_ID) ⊆ Gym(Gym_ID)
Every fitness class must be associated with an existing gym location, so a class cannot exist without a valid gym.

3.

Source 1: Gym

Gym_ID	Name
1	Central Gym
2	Riverside Gym
3	North Gym
Source 2: Classes

Class_ID	FK_GYM_ID	Class_Name
101	1	Yoga
102	3	Spinning
Gym_ID = 1 has a matching identifier in Classes, while Gym_ID = 2 appears only in the first source table and has no explicit match in the second.

Q(Gym_ID) -> Gym(Gym_ID, Name), Classes(Class_ID, Gym_ID, Class_Name)

The join compares:

Gym.Gym_ID = 1 with Classes.FK_GYM_ID = 1 —> match
Gym.Gym_ID = 2 —> no match
Gym.Gym_ID = 3 with Classes.FK_GYM_ID = 3 —> match
Therefore:

[Q = {(1), (3)}]

4.

Gym(Gym_ID) ⊆ Classes(FK_GYM_ID)
This means that every gym must appear in the Classes table.

The source data contains:
Gym:
(1, Central Gym)
(2, Riverside Gym)
(3, North Gym)

Classes:
(101, 1, Yoga)
(102, 3, Spinning)

The identifier 2 appears in Gym but not explicitly in Classes. However, the inclusion dependency guarantees that a related class fact must exist:
Classes(?Class_ID, 2, ?Class_Name)
?Class_ID is an unknown class identifier.
?Class_Name is an unknown class name.
The value 2 is known and must occur in Classes.FK_GYM_ID.

The result answer is : {1, 2, 3}
