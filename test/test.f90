Program test
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
  Use statistical_math_data_mod
!
  Use coeff_data_mod
!
  Implicit None
!
  Integer(KIND=ikind)                 :: i, energy, particle, organ, gender, LU
  Real(KIND=rkind)                    :: mean_r, std_r
  Character(LEN=1024)                 :: dir
  Character(LEN=64)                   :: rbm = "Red Bone Marrow", thy="Thymus"
  Logical                             :: debug=.true.
  Type ( Command_Line_Argument_Data ) :: CLAD
  Type ( Statistical_Math_Data_3 )    :: T
  Type ( Coeff_Data )                 :: CD
!
  If ( CLAD%Command_Line_Argument ( 1, dir ) ) Then
!
     Write (*,*) '% test <directory where the Sato data is>'
!
  Else
!
     Call CD%Get_Coeff_Data ( dir, debug )
!
! Output
!
     If ( debug ) Then
!
        Write (*,'(a)') 'Creating the file CD_D_EPOG.dat'
        Open ( newunit=LU, file='CD_D_EPOG.dat', status='replace' )
        Do gender = 1, CD%get_Number_Genders()
           Do organ = 1, CD%get_Number_Organs()
              Write (LU,1)
              Do particle = 1, CD%get_Number_Particles()
                 Do energy = 1,CD%get_Number_Energies(particle)
                    Write (LU,2) CD%get_Gender_Name(gender), CD%get_Organ_Name(organ,gender), CD%get_Particle_Name(particle), CD%get_Energy(energy,particle), CD%get_D_Mean(energy,particle,organ,gender), CD%get_D_STD(energy,particle,organ,gender)
                 End Do
              End Do
           End Do
        End Do
        Close ( unit=LU )
!
        Write (*,'(a)') 'Creating the file CD_H_EPOG.dat'
        Open ( newunit=LU, file='CD_H_EPOG.dat', status='replace' )
        Do gender = 1,CD%get_Number_Genders()
           Do organ = 1, CD%get_Number_Organs()
              Write (LU,1)
              Do particle = 1, CD%get_Number_Particles()
                 Do energy = 1, CD%get_Number_Energies(particle)
                    Write (LU,2) CD%get_Gender_Name(gender), CD%get_Organ_Name(organ,gender), CD%get_Particle_Name(particle), CD%get_Energy(energy,particle), CD%get_H_Mean(energy,particle,organ,gender), CD%get_H_STD(energy,particle,organ,gender)
                 End Do
              End Do
           End Do
        End Do
        Close ( unit=LU )
!
        Write (*,'(a)') 'Creating the file CD_Y_EPOG.dat'
        Open ( newunit=LU, file='CD_Y_EPOG.dat', status='replace' )
        Do gender = 1, CD%get_Number_Genders()
           Do organ = 1, CD%get_Number_Organs()
              Write (LU,1)
              Do particle = 1, CD%get_Number_Particles()
                 Do energy = 1, CD%get_Number_Energies(particle)
                    Write (LU,2) CD%get_Gender_Name(gender), CD%get_Organ_Name(organ,gender), CD%get_Particle_Name(particle), CD%get_Energy(energy,particle), CD%get_Y_Mean(energy,particle,organ,gender), CD%get_Y_STD(energy,particle,organ,gender)
                 End Do
              End Do
           End Do
        End Do
        Close ( unit=LU )
!
! Write output
!
        Do i = 1, CD%get_Number_Organs()
           Write (*,'(a,i4,2(1x,a6,1x,a30))') 'ind, gender, Organ, gender Organ = ', i, CD%get_Gender_Name(CD%get_Male_Index()),   CD%get_Organ_Name(i,CD%get_Male_Index()), &
                                                                                        CD%get_Gender_Name(CD%get_Female_Index()), CD%get_Organ_Name(i,CD%get_Female_Index())
        End Do
!
     End If
!
! Energy tests
!
     If ( absolute ( CD%get_Energy(1,                                                          CD%get_Particle_Index(ZAID=00001)), 1.0e-9_rkind ) ) Error Stop "Test 1 Failed at Energy(1,CD%particle_index(ZAID=00001))"
     If ( absolute ( CD%get_Energy(CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001))/2,CD%get_Particle_Index(ZAID=00001)),    3.0_rkind ) ) Error Stop "Test 2 Failed at Energy(CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001))/2,CD%get_Particle_Index(ZAID=00001))"
     If ( absolute ( CD%get_Energy(CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001)),  CD%get_Particle_Index(ZAID=00001)),  1.0e5_rkind ) ) Error Stop "Test 3 Failed at Energy(CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001)),CD%get_Particle_Index(ZAID=00001))"
!
! Dose tests
!
     If ( absolute ( CD%get_D_Mean(1,CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(rbm),CD%get_Male_Index()), 0.5019_rkind ) ) Error Stop "Test 4 Failed at D mean 1,CD%get_Particle_Index(ZAID=00001),CD%organ_index(Red Bone Marrow),Male"
     If ( absolute ( CD%get_D_STD (1,CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(rbm),CD%get_Male_Index()),    0.7_rkind ) ) Error Stop "Test 5 Failed at D std  1,CD%get_Particle_Index(ZAID=00001),CD%organ_index(Red Bone Marrow),Male"
!
     If ( absolute ( CD%get_D_Mean(CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001)),CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(thy),CD%get_Female_Index()), 1654.0_rkind ) ) Error Stop "Test 6 Failed at D mean CD%get_Number_Energies(CD%particle_index(ZAID=00001)),CD%particle_index(ZAID=00001),CD%organ_index(Thymus),Female"
     If ( absolute ( CD%get_D_STD (CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001)),CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(thy),CD%get_Female_Index()),   10.6_rkind ) ) Error Stop "Test 7 Failed at D std  CD%get_Number_Energies(CD%particle_index(ZAID=00001)),CD%particle_index(ZAID=00001),CD%organ_index(Thymus),Female"
!
! Dose equivalent tests
!
     If ( absolute ( CD%get_H_Mean(1,CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(rbm),CD%get_Male_Index()), 0.9585_rkind ) ) Error Stop "Test 8 Failed at H mean 1,CD%particle_index(ZAID=00001),CD%organ_index(Red Bone Marrow),Male"
     If ( absolute ( CD%get_H_STD (1,CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(rbm),CD%get_Male_Index()),    2.0_rkind ) ) Error Stop "Test 9 Failed at H std  1,CD%particle_index(ZAID=00001),CD%organ_index(Red Bone Marrow),Male"
!
     If ( absolute ( CD%get_H_Mean(CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001)),CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(thy),CD%get_Female_Index()), 3183.0_rkind ) ) Error Stop "Test A Failed at H mean CD%get_Number_Energies(CD%particle_index(ZAID=00001)),CD%particle_index(ZAID=00001),CD%organ_index(Thymus),Female"
     If ( absolute ( CD%get_H_STD (CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001)),CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(thy),CD%get_Female_Index()),   21.6_rkind ) ) Error Stop "Test B Failed at H std  CD%get_Number_Energies(CD%particle_index(ZAID=00001)),CD%particle_index(ZAID=00001),CD%organ_index(Thymus),Female"
!
! Lineal Energy
!
     If ( absolute ( CD%get_Y_Mean(1,CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(rbm),CD%get_Male_Index()), 0.7292_rkind ) ) Error Stop "Test C Failed at Y mean 1,CD%particle_index(ZAID=00001),CD%organ_index(Red Bone Marrow),Male"
     If ( absolute ( CD%get_Y_STD (1,CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(rbm),CD%get_Male_Index()),    2.3_rkind ) ) Error Stop "Test D Failed at Y std  1,CD%particle_index(ZAID=00001),CD%organ_index(Red Bone Marrow),Male"
!
     If ( absolute ( CD%get_Y_Mean(CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001)),CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(thy),CD%get_Female_Index()), 2349.0_rkind ) ) Error Stop "Test E Failed at Y mean CD%get_Number_Energies(CD%particle_index(ZAID=00001)),CD%particle_index(ZAID=00001),CD%organ_index(Thymus),Female"
     If ( absolute ( CD%get_Y_STD (CD%get_Number_Energies(CD%get_Particle_Index(ZAID=00001)),CD%get_Particle_Index(ZAID=00001),CD%get_Organ_Index(thy),CD%get_Female_Index()),   24.6_rkind ) ) Error Stop "Test F Failed at Y std  CD%get_Number_Energies(CD%particle_index(ZAID=00001)),CD%particle_index(ZAID=00001),CD%organ_index(Thymus),Female"
!
! Every thing passed
!
     Print *, 'Test passed.'
!
! End of test
!
  End If
!
! Format statements
!           123456 12345678901234567890 1234 12345678901234 12345678901234 12345678901234
1 Format ( 'Gender Sato Organ Name      Part Energy         Coeff Mean     Coeff Std Dev' )
2 Format ( a6,1x,  a20,1x,              a4,1x, 1pe14.7,1x,  1pe14.7,1x,    1pe14.7 )
!
Contains
!
  function absolute ( val, expect ) result ( failed )
!
    implicit none
!
    real(KIND=rkind), Intent(in) :: val, expect
    logical                      :: failed
    real(KIND=rkind)             :: re, tol=1.0e-7
!
    if ( expect .ne. 0.0_rkind ) Then
       re = abs(val-expect)/expect
    else
       re = abs(val-expect)
    end if
!
    if ( re .le. tol ) then
       failed = .false.
    else
       failed = .true.
       print *, 'val   : ', val
       print *, 'expect: ', expect
       if ( expect .ne. 0.0_rkind ) Then
          print *, 'tol   : ', abs(val-expect)/expect
       else
          print *, 'tol   : ', abs(val-expect)
       end if
    end If
!
 end function absolute
!
End Program test
