program mass_center
        use database
        implicit none
        type(Atom),allocatable :: molecule(:)
        character(len=50) :: filename
        logical :: file_exists
        integer :: check_xyz
        integer :: i,n
        real*8 :: total_mass
        real*8 :: weighted_sum(3),com(3)
        do
        write(*,*) 'Enter the name of the .xyz file'
        read(*,*) filename
        check_xyz=index(filename, '.xyz')
                if (check_xyz == 0) then
                        write(*,*) 'The file must be a .xyz file'
                        cycle
                end if
                inquire(file=filename,exist=file_exists)
                if (file_exists .eqv. .false.) then
                        write(*,*) trim(filename), 'not found'
                else
                        exit
                end if
        end do

        open(unit=13, file=filename,status='old',action='read')
        read(13,*) n
        read(13,*)
        allocate(molecule(n))
        do i=1,n
                read(13,*) molecule(i)%symbol,molecule(i)%xyz
                molecule(i)%mass=atomic_mass(molecule(i)%symbol)
        end do
        close(13)
        total_mass = 0.0
        weighted_sum=0.0
        do i=1,n
                if (molecule(i)%mass .gt. 0) then
                        total_mass=total_mass+molecule(i)%mass
                        weighted_sum=weighted_sum+(molecule(i)%mass*molecule(i)%xyz)
                end if
        end do
        if (total_mass .gt. 0) then
                com=weighted_sum/total_mass
                write(*,*) '- - - - - - - - -'
                write(*,*) 'Total Molecular Mass: ', total_mass
                write(*,*) 'Center of Mass (XYZ):'
                write(*,*) com
                write(*,*) '- - - - - - - -'
        else
                write(*,*) 'Total mass is zero, check your elements'
        end if
        deallocate(molecule)
end program mass_center 
