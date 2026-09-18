Submodule ( coeff_data_mod ) coeff_data_smod
!
  Implicit None
!
Contains
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Get_Coeff_Data
!
    Integer(KIND=ikind)                               :: LU, files, organs, genders, energies, comma
    Real(KIND=rkind)                                  :: rtemp, etemp, tol=1.0e-7_rkind
    Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: D_mean, D_std, H_mean, H_std, Y_mean, Y_std
    Character(LEN=1024)                               :: FILE
    Character(LEN=2048)                               :: line
!
! Allocate variables
!
    Allocate ( CD%number_energies (                               CD%get_Number_Particles()                                                  ), source=0_ikind   )
    Allocate ( CD%Energy          ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles()                                                  ), source=0.0_rkind )
!
    If ( Allocated ( D_mean ) ) Deallocate ( D_mean )
    If ( Allocated ( D_std  ) ) Deallocate ( D_std  )
    If ( Allocated ( H_mean ) ) Deallocate ( H_mean )
    If ( Allocated ( H_std  ) ) Deallocate ( H_std  )
    If ( Allocated ( Y_mean ) ) Deallocate ( Y_mean )
    If ( Allocated ( Y_std  ) ) Deallocate ( Y_std  )
    Allocate ( D_mean             ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ), source=0.0_rkind )
    Allocate ( D_std              ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ), source=0.0_rkind )
    Allocate ( H_mean             ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ), source=0.0_rkind )
    Allocate ( H_std              ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ), source=0.0_rkind )
    Allocate ( Y_mean             ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ), source=0.0_rkind )
    Allocate ( Y_std              ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ), source=0.0_rkind )
!
! Loop over all files
!
    Do files = 1, CD%get_Number_Particles()
!
! Set and Open file name
!
       FILE = trim(dir) // trim(Input_File_Name(files)) // '.csv'
       If ( debug ) Then
          Write (*,*) 'reading: ', trim(FILE)
       End If
!
       Open ( newunit=LU, file=FILE, status='old' )
!
! Find and get energy data 
!    skip three lines
!    find the end of the first block of data (rtemp=zero)
!
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
       CD%number_energies(files) = 0_ikind
       Do 
          Read ( unit=LU, fmt='(a)' ) line
          comma = index ( trim(line), ',' )
          If ( comma .gt. 1 ) Then
             CD%number_energies(files) = CD%number_energies(files) + 1_ikind
             Cycle
          Else
             Exit
          End If
       End Do
       If ( debug ) Then
          Write(*,*) 'number energies ', CD%number_energies(files)
       End If
!
! Rewind file
!
       Rewind ( unit=LU )
!
! Read dose data
!    skip 3 lines
!    loop and read the data
!
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
       If ( debug ) Then
          Write (*,*) 'reading D'
       End If
       Do energies = 1, CD%number_energies(files)
          Read ( unit=LU, fmt=* ) CD%Energy(energies,files), rtemp, rtemp, ( ( D_mean(energies,files,organs,genders), D_std(energies,files,organs,genders), genders=1,CD%get_Number_Genders() ), organs=1,CD%get_Number_Organs() )
       End Do
!
! Skip 2 lines
!
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
!
! Read Q(L) data
!    skip 3 lines
!    loop and read the data
!
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
       If ( debug ) Then
          Write(*,*) 'reading H'
       End If
       Do energies = 1, CD%number_energies(files)
          Read ( unit=LU, fmt=* ) etemp, rtemp, rtemp, ( ( H_mean(energies,files,organs,genders), H_std(energies,files,organs,genders), genders=1,CD%get_Number_Genders() ), organs=1,CD%get_Number_Organs() )
          If ( abs(etemp-CD%Energy(energies,files))/CD%Energy(energies,files) .gt. tol ) Then
             Write (*,*) 'Error: energies do not match reading H'
             Write (*,*) '  is, should be, tol: ', etemp, CD%Energy(energies,files), abs(etemp-CD%Energy(energies,files))/CD%Energy(energies,files)
             Error Stop "Program abort in get_coeff_data"
          End If
       End Do
!
! Skip 2 lines
!
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
!
! Read Q(y) data
!    skip 3 lines
!    loop and read the data
!
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
       Read ( unit=LU, fmt=* )
       If ( debug ) Then
          Write (*,*) 'reading Y'
       End If
       Do energies = 1, CD%number_energies(files)
          Read ( unit=LU, fmt=* ) etemp, rtemp, rtemp, ( ( Y_mean(energies,files,organs,genders), Y_std(energies,files,organs,genders), genders=1,CD%get_Number_Genders() ), organs=1,CD%get_Number_Organs() )
          If ( abs(etemp-CD%Energy(energies,files))/CD%Energy(energies,files) .gt. tol ) Then
             Write (*,*) 'Error: energies do not match reading Y'
             Write (*,*) '  is, should be, tol: ', etemp, CD%Energy(energies,files), abs(etemp-CD%Energy(energies,files))/CD%Energy(energies,files)
             Error Stop "Program abort in get_coeff_data"
          End If
       End Do
!
       Close ( unit=LU )
!
    End Do
!
! Initialize mean and std for D, H, and Y with the data above
!
    Call CD%D%set_mean ( array=D_mean, mean_shape=ARRAY_SHAPE )
    Call CD%D%set_std  ( array=D_std )
!
    Call CD%H%set_mean ( array=H_mean, mean_shape=ARRAY_SHAPE )
    Call CD%H%set_std  ( array=H_std )
!
    Call CD%Y%set_mean ( array=Y_mean, mean_shape=ARRAY_SHAPE )
    Call CD%Y%set_std  ( array=Y_std )
!
    Deallocate ( D_Mean, D_Std )
    Deallocate ( H_Mean, H_Std )
    Deallocate ( Y_Mean, Y_Std )
!
  End Procedure Get_Coeff_Data
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
End Submodule coeff_data_smod
