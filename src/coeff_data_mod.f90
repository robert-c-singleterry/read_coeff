Module coeff_data_mod
!
!****************************************************************************************************
! Notes: The data in the csv files limits the std to 1 decimal place!!!!
!****************************************************************************************************
!
!****************************************************************************************************
! Units of data:
!   Energy - MeV
!   D - pGy*cm^2  (10^{-12} Gy)
!   H - pSv*cm^2  (Q(L): 10^{-12} Sv)
!   Y - pSv*cm^2  (Q(y): 10^{-12} Sv)
!****************************************************************************************************
!
  Use kind_parameters_mod
  Use statistical_math_data_mod
!
  Implicit None
!
  Private
  Public Coeff_Data
!
!****************************************************************************************************
! Constants needed for the Sato Data and some indexes
!****************************************************************************************************
!
  Integer(KIND=ikind), Parameter :: CD_MALE                 =   1_ikind
  Integer(KIND=ikind), Parameter :: CD_FEMALE               =   2_ikind
  Integer(KIND=ikind), Parameter :: CD_NUMBER_GENDERS       =   2_ikind
  Integer(KIND=ikind), Parameter :: CD_NUMBER_ORGANS        =  28_ikind
  Integer(KIND=ikind), Parameter :: CD_NUMBER_PARTICLES     =  32_ikind
  Integer(KIND=ikind), Parameter :: CD_MAX_NUMBER_ENERGIES  = 100_ikind
  Integer(KIND=ikind), Parameter :: OLEN                    =  64_ikind
  Integer(KIND=ikind), Parameter :: PLEN                    =   4_ikind
!
!****************************************************************************************************
! Data Container
!****************************************************************************************************
!
  Type Coeff_Data
!
     Private
!
     Integer(KIND=ikind), Allocatable, Dimension(:  ) :: number_energies
     Real(KIND=rkind),    Allocatable, Dimension(:,:) :: Energy
     Type ( Statistical_Math_Data_4 )                 :: D, H, Y
!
  Contains
!
     Procedure, Public  :: Get_Coeff_Data
!
     Procedure, Public  :: get_Particle_Index, get_Organ_Index, get_Male_Index, get_Female_Index
     Procedure, Public  :: get_Particle_Name,  get_Organ_Name,  get_Gender_Name
     Procedure, Public  :: get_Number_Genders, get_Number_Organs, get_Number_Particles
     Procedure, Public  :: get_MAX_Number_Energies, get_Number_Energies
!
     Procedure, Private ::               get_Energy_element
     Generic,   Public  :: get_Energy => get_Energy_element
!
     Procedure, Private ::               get_D_Mean_element, get_D_Mean_array
     Generic,   Public  :: get_D_Mean => get_D_Mean_element, get_D_Mean_array
     Procedure, Private ::               get_D_STD_element,  get_D_STD_array
     Generic,   Public  :: get_D_STD  => get_D_STD_element,  get_D_STD_array
!
     Procedure, Private ::               get_H_Mean_element, get_H_Mean_array
     Generic,   Public  :: get_H_Mean => get_H_Mean_element, get_H_Mean_array
     Procedure, Private ::               get_H_STD_element,  get_H_STD_array
     Generic,   Public  :: get_H_STD  => get_H_STD_element,  get_H_STD_array
!
     Procedure, Private ::               get_Y_Mean_element, get_Y_Mean_array
     Generic,   Public  :: get_Y_Mean => get_Y_Mean_element, get_Y_Mean_array
     Procedure, Private ::               get_Y_STD_element,  get_Y_STD_array
     Generic,   Public  :: get_Y_STD  => get_Y_STD_element,  get_Y_STD_array
!
     Procedure, Public  :: get_D
     Procedure, Public  :: get_H
     Procedure, Public  :: get_Y
!
     Procedure, Public  :: get_D_Reduce_E, get_D_Reduce_P, get_D_Reduce_O, get_D_Reduce_G, get_D_Reduce_EP, get_D_Reduce_EPO
     Procedure, Public  :: get_H_Reduce_E, get_H_Reduce_P, get_H_Reduce_O, get_H_Reduce_G, get_H_Reduce_EP, get_H_Reduce_EPO
     Procedure, Public  :: get_Y_Reduce_E, get_Y_Reduce_P, get_Y_Reduce_O, get_Y_Reduce_G, get_Y_Reduce_EP, get_Y_Reduce_EPO
!
  End Type Coeff_Data
!
  Interface
!
!****************************************************************************************************
! Read the Sato coeffs for turning F4 MCNP fluxes (and other MC fluxes) to D (dose), H (dose equivalent), and Y (lineal energy)
!****************************************************************************************************
!
     Module Subroutine Get_Coeff_Data ( CD, dir, debug )
       Implicit None
       Class ( Coeff_Data ), Intent(out) :: CD
       Character(LEN=*),     Intent(in)  :: dir
       Logical,              Intent(in)  :: debug
     End Subroutine Get_Coeff_Data
!
!****************************************************************************************************
! Get array indexes
!****************************************************************************************************
!
    Module Function get_Particle_Index ( CD, ZAID, FILE ) Result ( pidx )
       Implicit None
       Class ( Coeff_Data ),          Intent(in) :: CD
       Integer,             Optional, Intent(in) :: ZAID
       Character(LEN=PLEN), Optional, Intent(in) :: FILE
       Integer(KIND=ikind)                       :: pidx
     End Function get_Particle_Index
!
     Module Function get_Organ_Index ( CD, organ ) Result ( pidx )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Character(LEN=OLEN),  Intent(in) :: organ
       Integer(KIND=ikind)              :: pidx
     End Function get_Organ_Index
!
     Module Function get_Male_Index ( CD ) Result ( pidx )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind)              :: pidx
     End Function get_Male_Index
!
     Module Function get_Female_Index ( CD ) Result ( pidx )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind)              :: pidx
     End Function get_Female_Index
!
!****************************************************************************************************
! Get proper names for each items
!****************************************************************************************************
!
     Module Function get_Particle_Name ( CD, pidx ) Result ( name )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: pidx
       Character(LEN=PLEN)              :: name
     End Function get_Particle_Name
!
     Module Function get_Organ_Name ( CD, pidx, gen ) Result ( name )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: pidx, gen
       Character(LEN=OLEN)              :: name
     End Function get_Organ_Name
!
     Module Function get_Gender_Name ( CD, pidx ) Result ( name )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: pidx
       Character(LEN=6)                 :: name
     End Function get_Gender_Name
!
!****************************************************************************************************
! Get the numbers of items in an array dimension
!****************************************************************************************************
!
     Module Function get_Number_Genders ( CD ) Result ( num )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind)              :: num
     End Function get_Number_Genders
!
     Module Function get_Number_Organs ( CD ) Result ( num )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind)              :: num
     End Function get_Number_Organs
!
     Module Function get_Number_Particles ( CD ) Result ( num )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind)              :: num
     End Function get_Number_Particles
!
!****************************************************************************************************
! Get the number of energies by max and by particle
!****************************************************************************************************
!
     Module Function get_MAX_Number_Energies ( CD ) Result ( num )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind)              :: num
     End Function get_MAX_Number_Energies
!
     Module Function get_Number_Energies ( CD, particle ) Result ( num )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: particle
       Integer(KIND=ikind)              :: num
     End Function get_Number_Energies
!
!****************************************************************************************************
! Get the energy element
!****************************************************************************************************
!
     Module Function get_Energy_element ( CD, energy, particle ) Result ( E )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: energy, particle
       Real(KIND=rkind)                 :: E
     End Function get_Energy_element
!
!****************************************************************************************************
! Get the actual D, H, and Y by element
!****************************************************************************************************
!
     Module Function get_D_Mean_element ( CD, energy, particle, organ, gender ) Result ( mean )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: energy, particle, organ, gender
       Real(KIND=rkind)                 :: mean
     End Function get_D_Mean_element
!
     Module Function get_D_STD_element ( CD, energy, particle, organ, gender ) Result ( std )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: energy, particle, organ, gender
       Real(KIND=rkind)                 :: std
     End Function get_D_STD_element
!
     Module Function get_H_Mean_element ( CD, energy, particle, organ, gender ) Result ( mean )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: energy, particle, organ, gender
       Real(KIND=rkind)                 :: mean
     End Function get_H_Mean_element
!
     Module Function get_H_STD_element ( CD, energy, particle, organ, gender ) Result ( std )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: energy, particle, organ, gender
       Real(KIND=rkind)                 :: std
     End Function get_H_STD_element
!
     Module Function get_Y_Mean_element ( CD, energy, particle, organ, gender ) Result ( mean )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: energy, particle, organ, gender
       Real(KIND=rkind)                 :: mean
     End Function get_Y_Mean_element
!
     Module Function get_Y_STD_element ( CD, energy, particle, organ, gender ) Result ( std )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Integer(KIND=ikind),  Intent(in) :: energy, particle, organ, gender
       Real(KIND=rkind)                 :: std
     End Function get_Y_STD_element
!
!****************************************************************************************************
! Get the actual D, H, and Y by array
!****************************************************************************************************
!
     Module Function get_D_Mean_array ( CD ) Result ( mean )
       Implicit None
       Class ( Coeff_Data ), Intent(in)                  :: CD
       Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: mean
     End Function get_D_Mean_array
!
     Module Function get_D_STD_array ( CD ) Result ( std )
       Implicit None
       Class ( Coeff_Data ), Intent(in)                  :: CD
       Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: std
     End Function get_D_STD_array
!
     Module Function get_H_Mean_array ( CD ) Result ( mean )
       Implicit None
       Class ( Coeff_Data ), Intent(in)                  :: CD
       Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: mean
     End Function get_H_Mean_array
!
     Module Function get_H_STD_array ( CD ) Result ( std )
       Implicit None
       Class ( Coeff_Data ), Intent(in)                  :: CD
       Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: std
     End Function get_H_STD_array
!
     Module Function get_Y_Mean_array ( CD ) Result ( mean )
       Implicit None
       Class ( Coeff_Data ), Intent(in)                  :: CD
       Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: mean
     End Function get_Y_Mean_array
!
     Module Function get_Y_STD_array ( CD ) Result ( std )
       Implicit None
       Class ( Coeff_Data ), Intent(in)                  :: CD
       Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: std
     End Function get_Y_STD_array
!
!****************************************************************************************************
! Get the actual D, H, and Y by statical_math_data_4
!****************************************************************************************************
!
     Module Function get_D ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in)  :: CD
       Type ( Statistical_Math_Data_4 )  :: data
     End Function get_D
!
     Module Function get_H ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in)  :: CD
       Type ( Statistical_Math_Data_4 )  :: data
     End Function get_H
!
     Module Function get_Y ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in)  :: CD
       Type ( Statistical_Math_Data_4 )  :: data
     End Function get_Y
!
!****************************************************************************************************
! Get the D reduce summation
!****************************************************************************************************
!
     Module Function get_D_Reduce_E ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_D_Reduce_E
!
     Module Function get_D_Reduce_P ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_D_Reduce_P
!
     Module Function get_D_Reduce_O ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_D_Reduce_O
!
     Module Function get_D_Reduce_G ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_D_Reduce_G
!
     Module Function get_D_Reduce_EP ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_2 ) :: data
     End Function get_D_Reduce_EP
!
     Module Function get_D_Reduce_EPO ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_1 ) :: data
     End Function get_D_Reduce_EPO
!
!****************************************************************************************************
! Get the H reduce summation
!****************************************************************************************************
!
     Module Function get_H_Reduce_E ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_H_Reduce_E
!
     Module Function get_H_Reduce_P ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_H_Reduce_P
!
     Module Function get_H_Reduce_O ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_H_Reduce_O
!
     Module Function get_H_Reduce_G ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_H_Reduce_G
!
     Module Function get_H_Reduce_EP ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_2 ) :: data
     End Function get_H_Reduce_EP
!
     Module Function get_H_Reduce_EPO ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_1 ) :: data
     End Function get_H_Reduce_EPO
!
!****************************************************************************************************
! Get the Y reduce summation
!****************************************************************************************************
!
     Module Function get_Y_Reduce_E ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_Y_Reduce_E
!
     Module Function get_Y_Reduce_P ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_Y_Reduce_P
!
     Module Function get_Y_Reduce_O ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_Y_Reduce_O
!
     Module Function get_Y_Reduce_G ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_3 ) :: data
     End Function get_Y_Reduce_G
!
     Module Function get_Y_Reduce_EP ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_2 ) :: data
     End Function get_Y_Reduce_EP
!
     Module Function get_Y_Reduce_EPO ( CD ) Result ( data )
       Implicit None
       Class ( Coeff_Data ), Intent(in) :: CD
       Type ( Statistical_Math_Data_1 ) :: data
     End Function get_Y_Reduce_EPO
!
  End Interface
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Integer(KIND=ikind), Parameter, Dimension(*) :: ARRAY_SHAPE = [ CD_MAX_NUMBER_ENERGIES, CD_NUMBER_PARTICLES, CD_NUMBER_ORGANS, CD_NUMBER_GENDERS ]
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Character(LEN=PLEN), Parameter, Dimension(CD_NUMBER_PARTICLES) :: Input_File_Name = [ "Neut", "Prot", "Deut", "Trit", "Heli", "Alph", "Li07", "Be09", "B_11", "C_12", &
                                                                                        "N_14", "O_16", "F_19", "Ne20", "Na23", "Mg24", "Al27", "Si28", "P_31", "S_32", &
                                                                                        "Cl35", "Ar40", "K_39", "Ca40", "Sc45", "Ti48", "V_51", "Cr52", "Mn55", "Fe56", &
                                                                                        "Co59", "Ni59" ]
  Integer(KIND=ikind), Parameter, Dimension(CD_NUMBER_PARTICLES) :: ZAID_num        = [ 00001,  01001,  01002,  01003,  02003,  02004,  03007,  04009,  05011,  06012,  &
                                                                                        07014,  08016,  09019,  10020,  11023,  12024,  13027,  14028,  15031,  16032,  &
                                                                                        17035,  18040,  19039,  20040,  21045,  22048,  23051,  24052,  25055,  26056,  &
                                                                                        27059,  28059 ]
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Character(LEN=OLEN), Parameter, Dimension(0:CD_NUMBER_ORGANS,CD_NUMBER_GENDERS) :: Organs = Reshape ( [ "Lens                ", &    !  0
                                                                                                          "Red bone marrow     ", &    !  1
                                                                                                          "Breast              ", &    !  2
                                                                                                          "Colon               ", &    !  3
                                                                                                          "Lungs               ", &    !  4
                                                                                                          "Stomach             ", &    !  5
                                                                                                          "Gonads              ", &    !  6
                                                                                                          "Liver               ", &    !  7
                                                                                                          "Oesophagus          ", &    !  8
                                                                                                          "Thyroid             ", &    !  9
                                                                                                          "Urinary bladder     ", &    ! 10
                                                                                                          "Endosteum           ", &    ! 11
                                                                                                          "Brain               ", &    ! 12
                                                                                                          "Salibary            ", &    ! 13
                                                                                                          "Skin                ", &    ! 14
                                                                                                          "Remainder tissues   ", &    ! 15
                                                                                                          "Adrenals            ", &    ! 16
                                                                                                          "Extrathoracic region", &    ! 17
                                                                                                          "Gall bladder        ", &    ! 18
                                                                                                          "Heart               ", &    ! 19
                                                                                                          "Kidneys             ", &    ! 20
                                                                                                          "Lymphatic nodes     ", &    ! 21
                                                                                                          "Muscle              ", &    ! 22
                                                                                                          "Oral mucosa         ", &    ! 23
                                                                                                          "Pancreas            ", &    ! 24
                                                                                                          "Prostate            ", &    ! 25
                                                                                                          "Small intestine     ", &    ! 26
                                                                                                          "Spleen              ", &    ! 27
                                                                                                          "Thymus              ", &    ! 28
                                                                                                          "Lens                ", &    !  0
                                                                                                          "Red bone marrow     ", &    !  1
                                                                                                          "Breast              ", &    !  2
                                                                                                          "Colon               ", &    !  3
                                                                                                          "Lungs               ", &    !  4
                                                                                                          "Stomach             ", &    !  5
                                                                                                          "Gonads              ", &    !  6
                                                                                                          "Liver               ", &    !  7
                                                                                                          "Oesophagus          ", &    !  8
                                                                                                          "Thyroid             ", &    !  9
                                                                                                          "Urinary bladder     ", &    ! 10
                                                                                                          "Endosteum           ", &    ! 11
                                                                                                          "Brain               ", &    ! 12
                                                                                                          "Salibary            ", &    ! 13
                                                                                                          "Skin                ", &    ! 14
                                                                                                          "Remainder tissues   ", &    ! 15
                                                                                                          "Adrenals            ", &    ! 16
                                                                                                          "Extrathoracic region", &    ! 17
                                                                                                          "Gall bladder        ", &    ! 18
                                                                                                          "Heart               ", &    ! 19
                                                                                                          "Kidneys             ", &    ! 20
                                                                                                          "Lymphatic nodes     ", &    ! 21
                                                                                                          "Muscle              ", &    ! 22
                                                                                                          "Oral mucosa         ", &    ! 23
                                                                                                          "Pancreas            ", &    ! 24
                                                                                                          "Uterus&cervix       ", &    ! 25
                                                                                                          "Small intestine     ", &    ! 26
                                                                                                          "Spleen              ", &    ! 27
                                                                                                          "Thymus              "  &    ! 28
                                                                                                ], [CD_NUMBER_ORGANS+1,CD_NUMBER_GENDERS] )
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Character(LEN=6),    Parameter, Dimension(CD_NUMBER_GENDERS) :: Gender = [ "Male  ",  "Female" ]
!
End Module coeff_data_mod
