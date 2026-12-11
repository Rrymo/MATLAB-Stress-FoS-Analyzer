want to share my programming project for the second stage in the Mechatronics Engineering Department, Al-Khwarizmi College of Engineering – University of Baghdad. 💻⚙️

For this project, I wrote a MATLAB script (stressapp.m) to calculate Normal Stress, Maximum Stress, and the Factor of Safety (FoS) for axial members like crane tie-bars and hanger links used in factories.

How the program works:

The user enters the number of forces, force values (in kN), cross-section shape (circle or rectangular), and dimensions (in mm).

The user chooses the material type (Ductile or Brittle) and enters the Yield Strength and Ultimate Tensile Strength (in MPa).

The program calculates the normal stress at every load, finds the maximum stress, and calculates the Factor of Safety.

Finally, it prints a clear report table showing if each case is SAFE, WARNING (Near Limit), or UNSAFE (Failure Risk).

I tested the code on a real factory crane tie-bar made of ASTM A36 Structural Steel under four different loads, and it successfully detected the overload risk before failure
