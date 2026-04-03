# Decription

This project reads the processed Sato coefficients (processed in the project coeff_data) to translate point MC generated fluxes (F4 for MCNP in 1/cm^2) values to Dose (pGy), Q(L) based Dose Equvialents, and Q(y) based Dose Equivalents (pSv) by phantom organ so that Effective Dose and Gray Equivlent can be found at that point.  This project assumes MCNP Monte Carlo results.  However, other MC packages can easily be added.

The data is read into the (Statistical_Math_Data_4) format by <1:cd_max_number_energies,1:cd_number_particles,1:cd_number_organs,1:cd_number_genders>.  These values are in the parameters_mod module from the coeff_data project.

Sato's paper only tracks 32 particles:
 1. neutrons
 2. protons
 3. deutrons
 4. tritons
 5. helions
 6. alphas
 7. Li-7
 8. Be-9
 9. B-11
10. C-12
11. N-14
12. O-16
13. F-19
14. Ne-20
15. Na-23
16. Mg-24
17. Al-27
18. Si-28
19. P-31
20. S-32
21. Cl-35
22. Ar-40
23. K-39
24. Ca-40
25. Sc-45
26. Ti-48
27. V-51
28. Cr-52
29. Mn-55
30. Fe-56
31. Co-59
32. Ni-59

Currently, only these particles are in the MCNP output through the FT# RES card. The number of MCNP energy bins per particle is a function of Sato's data as no interpolations are performed.

These are the male organs read:
 1. Red bone marrow     
 2. Breast              
 3. Colon               
 4. Lungs               
 5. Stomach             
 6. Gonads              
 7. Liver               
 8. Oesophagus          
 9. Thyroid             
10. Urinary bladder     
11. Endosteum           
12. Brain               
13. Salibary            
14. Skin                
15. Remainder tissues   
16. Adrenals            
17. Extrathoracic region
18. Gall bladder        
19. Heart               
20. Kidneys             
21. Lymphatic nodes     
22. Muscle              
23. Oral mucosa         
24. Pancreas            
25. Prostate            
26. Small intestine     
27. Spleen              
28. Thymus              

These are the female organs read:
 1. Red bone marrow     
 2. Breast              
 3. Colon               
 4. Lungs               
 5. Stomach             
 6. Gonads              
 7. Liver               
 8. Oesophagus          
 9. Thyroid             
10. Urinary bladder     
11. Endosteum           
12. Brain               
13. Salibary            
14. Skin                
15. Remainder tissues   
16. Adrenals            
17. Extrathoracic region
18. Gall bladder        
19. Heart               
20. Kidneys             
21. Lymphatic nodes     
22. Muscle              
23. Oral mucosa         
24. Pancreas            
25. Uterus&cervix       
26. Small intestine     
27. Spleen              
28. Thymus              

The Sato particle 4 character names are:
 1. Neut
 2. Prot
 3. Deut
 4. Trit
 5. Heli
 6. Alph
 7. Li07
 8. Be09
 9. B_11
10. C_12
11. N_14
12. O_16
13. F_19
14. Ne20
15. Na23
16. Mg24
17. Al27
18. Si28
19. P_31
20. S_32
21. Cl35
22. Ar40
23. K_39
24. Ca40
25. Sc45
26. Ti48
27. V_51
28. Cr52
29. Mn55
30. Fe56
31. Co59
32. Ni59

All the Sato papers are in the coeff_data project.

# Objects Created

Objects created
- Coeff_Data

Public functions
- get_Particle_Index ( ZAID, FILE )
   * ZAID   - ikind, Optional: the MCNP ZAID (ZZZAAA) of the wanted particle.
   * FILE   - Char(4), Optional: the 4 character particle name from the list above
   * Result - ikind: the index into the particle array of the wanted particle.  If 0, then that particle was not found.
- get_Organ_Index ( organ )
   * organ  - Char(olen): the organ name from the list above
   * Result - ikind: the index of the organ in the list above.  If 0, then that organ was not found.
- get_Male_Index()
   * Result - ikind: the index that represents the male values (1)
- get_Female_Index()
   * Result - ikind: the index that represents the female values (2)
- get_Particle_Name ( pidx )
   * pidx   - ikind: the index of the particle
   * Result - Char(4): the 4 character particle name
- get_Organ_Name ( pidx, gen )
   * pidx   - ikind: the index into the organ name array
   * gen    - ikind: the gender index
   * Result - Char(olen): the name of the organ
- get_Gender_Name ( pidx )
   * pidx   - ikind: the index into the gender array
   * Result - Char(6): the name of the gender (Male or Female)
- get_Number_Genders()
   * Results - ikind: the number of genders in the Sato coefficients (2)
- get_Number_Organs()
   * Results - ikind: the number of organs in the Sato coefficients (28)
- get_Number_Particles()
   * Results - ikind: the number of particles in the Sato coefficients (32)
- get_MAX_Number_Energies()
   * Results - ikind: the maximum number of energies in the Sato coefficients (100)
- get_Number_Energies ( particle )
   * particle - ikind: the index of the particle
   * Results - ikind: the number of energies in the Sato coefficients by particle
- get_Energy ( energy, particle )
   * energy   - ikind: the index into the energy dimension
   * particle - ikind: the index into the poarticle dimension
   * Result   - rkind: the energy in MeV
- get_D_Mean ( energy, particle, organ, gender )
   * energy   - ikind: the index into the energy dimension
   * particle - ikind: the index into the particle dimension
   * organ    - ikind: the index into the organ dimension
   * gender   - ikind: the index into the gender dimension
   * Result   - rkind: the dose mean in pGy*cm^2
- get_D_Mean ( )
   * Result   - rkind,alloc,dimen(:,:,:,:): all the dose mean in pGy*cm^2
- get_D_STD ( energy, particle, organ, gender )
   * energy   - ikind: the index into the energy dimension
   * particle - ikind: the index into the particle dimension
   * organ    - ikind: the index into the organ dimension
   * gender   - ikind: the index into the gender dimension
   * Result   - rkind: the dose standard deviation
- get_D_STD ( )
   * Result   - rkind,alloc,dimen(:,:,:,:): all the dose standard deviation
- get_H_Mean ( energy, particle, organ, gender )
   * energy   - ikind: the index into the energy dimension
   * particle - ikind: the index into the particle dimension
   * organ    - ikind: the index into the organ dimension
   * gender   - ikind: the index into the gender dimension
   * Result   - rkind: the dose equivalent mean in pSv*cm^2 using Q(L)
- get_H_Mean ( )
   * Result   - rkind,alloc,dimen(:,:,:,:): the dose equivalent mean in pSv*cm^2 using Q(L)
- get_H_STD ( energy, particle, organ, gender )
   * energy   - ikind: the index into the energy dimension
   * particle - ikind: the index into the particle dimension
   * organ    - ikind: the index into the organ dimension
   * gender   - ikind: the index into the gender dimension
   * Result   - rkind: the dose equivalent standard deviation
- get_H_STD ( )
   * Result   - rkind,alloc,dimen(:,:,:,:): the dose equivalent standard deviation
- get_Y_Mean ( energy, particle, organ, gender )
   * energy   - ikind: the index into the energy dimension
   * particle - ikind: the index into the particle dimension
   * organ    - ikind: the index into the organ dimension
   * gender   - ikind: the index into the gender dimension
   * Result   - rkind: the dose equivalent mean in pSv*cm^2 using Q(y)
- get_Y_Mean ( )
   * Result   - rkind,alloc,dimen(:,:,:,:): all the dose equivalent mean in pSv*cm^2 using Q(y)
- get_Y_STD ( energy, particle, organ, gender )
   * energy   - ikind: the index into the energy dimension
   * particle - ikind: the index into the particle dimension
   * organ    - ikind: the index into the organ dimension
   * gender   - ikind: the index into the gender dimension
   * Result   - rkind: the dose equivalent standard deviation
- get_Y_STD ( )
   * Result   - rkind,alloc,dimen(:,:,:,:): the dose equivalent standard deviation
- get_D ( )
   * Result   - (Statistical_Math_Data_4): the dose results in a statistical math format
- get_H ( )
   * Result   - (Statistical_Math_Data_4): the dose equivalent using Q(L) results in a statistical math format
- get_Y ( )
   * Result   - (Statistical_Math_Data_4): the dose equivalent using Q(y) results in a statistical math format
- get_D_Reduced_E ( )
   * Result   - (Statistical_Math_Data_3): The summation of D about Energy
- get_H_Reduced_E ( )
   * Result   - (Statistical_Math_Data_3): The summation of H about Energy
- get_Y_Reduced_E ( )
   * Result   - (Statistical_Math_Data_3): The summation of Y about Energy
- get_D_Reduced_P ( )
   * Result   - (Statistical_Math_Data_3): The summation of D about Particles
- get_H_Reduced_P ( )
   * Result   - (Statistical_Math_Data_3): The summation of H about Particles
- get_Y_Reduced_P ( )
   * Result   - (Statistical_Math_Data_3): The summation of Y about Particles
- get_D_Reduced_O ( )
   * Result   - (Statistical_Math_Data_3): The summation of D about Organs
- get_H_Reduced_O ( )
   * Result   - (Statistical_Math_Data_3): The summation of H about Organs
- get_Y_Reduced_O ( )
   * Result   - (Statistical_Math_Data_3): The summation of Y about Organs
- get_D_Reduced_G ( )
   * Result   - (Statistical_Math_Data_3): The summation of D about Gender
- get_H_Reduced_G ( )
   * Result   - (Statistical_Math_Data_3): The summation of H about Gender
- get_Y_Reduced_G ( )
   * Result   - (Statistical_Math_Data_3): The summation of Y about Gender
- get_D_Reduced_EP ( )
   * Result   - (Statistical_Math_Data_2): The summation of D about Energy and Particles
- get_H_Reduced_EP ( )
   * Result   - (Statistical_Math_Data_2): The summation of H about Energy and Particles
- get_Y_Reduced_EP ( )
   * Result   - (Statistical_Math_Data_2): The summation of Y about Energy and Particles
- get_D_Reduced_EPO ( )
   * Result   - (Statistical_Math_Data_1): The summation of D about Energy, Particles, and Organs
- get_H_Reduced_EPO ( )
   * Result   - (Statistical_Math_Data_1): The summation of H about Energy, Particles, and Organs
- get_Y_Reduced_EPO ( )
   * Result   - (Statistical_Math_Data_1): The summation of Y about Energy, Particles, and Organs

Public subroutines
- Get_Coeff_Data ( dir, debug )
   * dir   - Char(*): The directory of the .csv coefficient data (currently resides in the sato_coeff_data project)
   * debug - logical: debug flag, if it is .true., write debug

Public data
- none

# Use

```fortran
Use kind_parameters_mod
Use coeff_data_mod
!
Integer(KIND=ikind) :: energy, particle, organ, gender
Real(KIND=rkind)    :: ans
Character(LEN=1024) :: dir
Logical             :: debug = .false.
Type ( Coeff_Data ) :: CD
!
! get the directory name of where the Sato coefficents are
!
Call CD%Get_Coeff_Data ( dir, debug )
!
energy = 10
particle = CD%get_Particle_Index(ZAID=000001)
ans = CD%Energy(energy,particle)
!
energy = 5
particle = CD%get_Particle_Index ( ZAID=001001 )
organ = CD%get_Organ_Index ( "Red bone marrow" )
gender = CD%get_Male_Index()
!
ans = CD%get_D_Mean ( energy, particle, organ, gender )
ans = CD%get_S_STD  ( energy, particle, organ, gender )
!
ans = CD%get_H_Mean ( energy, particle, organ, gender )
ans = CD%get_H_STD  ( energy, particle, organ, gender )
!
ans = CD%get_Y_Mean ( energy, particle, organ, gender )
ans = CD%get_Y_STD  ( energy, particle, organ, gender )
```

# Called Objects

- kind_parameters_mod
- statistical_math_Data_mod
- string_data_mod

# Testing

No extra testing is needed.

# Left to do

1. enumeration type for indexing
2. make debug in Coeff_Data optional
3. make Get_Coeff_Data a function (used in MANY other projects)
