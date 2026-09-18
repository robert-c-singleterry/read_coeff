Submodule ( coeff_data_mod ) coeff_accessor_smod
!
  Implicit None
!
Contains
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Particle_Index
     Use string_data_mod
     Integer(KIND=ikind)  :: i
     Type ( String_Data ) :: SD
     pidx = 0
     If ( Present(ZAID) ) Then
        Do i = 1, CD%get_Number_Particles()
           If ( ZAID .eq. ZAID_num(i) ) Then
              pidx = i
              Exit
           End If
        End Do
     Else If ( Present(FILE) ) Then
        Do i = 1, CD%get_Number_Particles()
           If ( SD%String_Compare ( FILE, Input_File_Name(i) ) ) Then
              pidx = i
              Exit
           End If
        End Do
     Else
        Error Stop "get_Particle_Index: Neither ZAID or FILE was used in particle_index"
     End If
  End Procedure get_Particle_Index
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Organ_Index
     Use string_data_mod
     Integer(KIND=ikind)  :: i, j
     Type ( String_Data ) :: SD
G:   Do j = 1, CD%get_Number_Genders()
        pidx = 0
        Do i = 1, CD%get_Number_Organs()
           If ( SD%String_Compare ( organ, Organs(i,j) ) ) Then
              pidx = i
              Exit G
           End If
        End Do
     End Do G
  End Procedure get_Organ_Index
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Male_Index
     pidx = CD_MALE
  End Procedure get_Male_Index
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Female_Index
     pidx = CD_FEMALE
  End Procedure get_Female_Index
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Particle_Name
     name = Input_File_Name(pidx)
  End Procedure get_Particle_Name
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Organ_Name
     name = trim(Organs(pidx,gen))
  End Procedure get_Organ_Name
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Gender_Name
     name = trim(Gender(pidx))
  End Procedure get_Gender_Name
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Number_Genders
     num = CD_NUMBER_GENDERS
  End Procedure get_Number_Genders
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Number_Organs
     num = CD_NUMBER_ORGANS
  End Procedure get_Number_Organs
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Number_Particles
     num = CD_NUMBER_PARTICLES
  End Procedure get_Number_Particles
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_MAX_Number_Energies
     num = CD_MAX_NUMBER_ENERGIES
  End Procedure get_MAX_Number_Energies
!
  Module Procedure get_Number_Energies
     num = CD%number_energies ( particle )
  End Procedure get_Number_Energies
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Energy_element
     E = CD%Energy ( energy, particle )
  End Procedure get_Energy_element
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_D_Mean_element
     Call CD%D%get_mean ( energy, particle, organ, gender, mean )
  End Procedure get_D_Mean_element
!
  Module Procedure get_D_STD_element
     Call CD%D%get_std ( energy, particle, organ, gender, std )
  End Procedure get_D_STD_element
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_H_Mean_element
     Call CD%H%get_mean ( energy, particle, organ, gender, mean )
  End Procedure get_H_Mean_element
!
  Module Procedure get_H_STD_element
     Call CD%H%get_std ( energy, particle, organ, gender, std )
  End Procedure get_H_STD_element
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Y_Mean_element
     Call CD%Y%get_mean ( energy, particle, organ, gender, mean )
  End Procedure get_Y_Mean_element
!
  Module Procedure get_Y_STD_element
     Call CD%Y%get_std ( energy, particle, organ, gender, std )
  End Procedure get_Y_STD_element
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_D_Mean_array
     Allocate ( mean ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     Call CD%D%get_mean ( mean )
  End Procedure get_D_Mean_array
!
  Module Procedure get_D_STD_array
     Allocate ( std  ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     Call CD%D%get_std ( std )
  End Procedure get_D_STD_array
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_H_Mean_array
     Allocate ( mean ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     Call CD%H%get_mean ( mean )
  End Procedure get_H_Mean_array
!
  Module Procedure get_H_STD_array
     Allocate ( std  ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     Call CD%H%get_std ( std )
  End Procedure get_H_STD_array
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Y_Mean_array
     Allocate ( mean ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     Call CD%Y%get_mean ( mean )
  End Procedure get_Y_Mean_array
!
  Module Procedure get_Y_STD_array
     Allocate ( std  ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     Call CD%Y%get_std ( std )
  End Procedure get_Y_STD_array
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_D
     Integer(KIND=ikind),           Dimension(4)       :: mean_shape
     Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: mean, std  
     Allocate ( mean ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     Allocate ( std  ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     mean_shape =    [ CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ]
     Call CD%D%get_mean ( mean )
     Call CD%D%get_std  ( std  )
     Call data%set_mean ( mean, mean_shape=mean_shape )
     Call data%set_std  ( std                         )
     Deallocate ( mean, std )
  End Procedure get_D
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_H
     Integer(KIND=ikind),           Dimension(4)       :: mean_shape
     Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: mean, std
     Allocate ( mean ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     Allocate ( std  ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     mean_shape =    [ CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ]
     Call CD%H%get_mean ( mean )
     Call CD%H%get_std  ( std  )
     Call data%set_mean ( mean, mean_shape=mean_shape )
     Call data%set_std  ( std                         )
     Deallocate ( mean, std )
  End Procedure get_H
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Y
     Integer(KIND=ikind),           Dimension(4)       :: mean_shape
     Real(KIND=rkind), Allocatable, Dimension(:,:,:,:) :: mean, std
     Allocate ( mean ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     Allocate ( std  ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ) )
     mean_shape =    [ CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(), CD%get_Number_Genders() ]
     Call CD%Y%get_mean ( mean )
     Call CD%Y%get_std  ( std  )
     Call data%set_mean ( mean, mean_shape=mean_shape )
     Call data%set_std  ( std                         )
     Deallocate ( mean, std )
  End Procedure get_Y
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_D_Reduce_E
     data = CD%D%Sum_Reduce_43 ( .true.,  .false., .false., .false. )
  End Procedure get_D_Reduce_E
!
  Module Procedure get_D_Reduce_P
     data = CD%D%Sum_Reduce_43 ( .false., .true.,  .false., .false. )
  End Procedure get_D_Reduce_P
!
  Module Procedure get_D_Reduce_O
     data = CD%D%Sum_Reduce_43 ( .false., .false., .true.,  .false. )
  End Procedure get_D_Reduce_O
!
  Module Procedure get_D_Reduce_G
     data = CD%D%Sum_Reduce_43 ( .false., .false., .false., .true.  )
  End Procedure get_D_Reduce_G
!
  Module Procedure get_D_Reduce_EP
     data = CD%D%Sum_Reduce_42 ( .true.,  .true.,  .false., .false. )
  End Procedure get_D_Reduce_EP
!
  Module Procedure get_D_Reduce_EPO
     data = CD%D%Sum_Reduce_41 ( .true.,  .true.,  .true.,  .false. )
  End Procedure get_D_Reduce_EPO
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_H_Reduce_E
     data = CD%H%Sum_Reduce_43 ( .true.,  .false., .false., .false. )
  End Procedure get_H_Reduce_E
!
  Module Procedure get_H_Reduce_P
     data = CD%H%Sum_Reduce_43 ( .false., .true.,  .false., .false. )
  End Procedure get_H_Reduce_P
!
  Module Procedure get_H_Reduce_O
     data = CD%H%Sum_Reduce_43 ( .false., .false., .true.,  .false. )
  End Procedure get_H_Reduce_O
!
  Module Procedure get_H_Reduce_G
     data = CD%H%Sum_Reduce_43 ( .false., .false., .false., .true.  )
  End Procedure get_H_Reduce_G
!
  Module Procedure get_H_Reduce_EP
     data = CD%H%Sum_Reduce_42 ( .true.,  .true.,  .false., .false. )
  End Procedure get_H_Reduce_EP
!
  Module Procedure get_H_Reduce_EPO
     data = CD%H%Sum_Reduce_41 ( .true.,  .true.,  .true.,  .false. )
  End Procedure get_H_Reduce_EPO
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure get_Y_Reduce_E
     data = CD%Y%Sum_Reduce_43 ( .true.,  .false., .false., .false. )
  End Procedure get_Y_Reduce_E
!
  Module Procedure get_Y_Reduce_P
     data = CD%Y%Sum_Reduce_43 ( .false., .true.,  .false., .false. )
  End Procedure get_Y_Reduce_P
!
  Module Procedure get_Y_Reduce_O
     data = CD%Y%Sum_Reduce_43 ( .false., .false., .true.,  .false. )
  End Procedure get_Y_Reduce_O
!
  Module Procedure get_Y_Reduce_G
     data = CD%Y%Sum_Reduce_43 ( .false., .false., .false., .true.  )
  End Procedure get_Y_Reduce_G
!
  Module Procedure get_Y_Reduce_EP
     data = CD%Y%Sum_Reduce_42 ( .true.,  .true.,  .false., .false. )
  End Procedure get_Y_Reduce_EP
!
  Module Procedure get_Y_Reduce_EPO
     data = CD%Y%Sum_Reduce_41 ( .true.,  .true.,  .true.,  .false. )
  End Procedure get_Y_Reduce_EPO
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
End Submodule coeff_accessor_smod
