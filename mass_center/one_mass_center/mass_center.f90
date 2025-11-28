module read_atom
        implicit none
        type :: Atom
                real :: xyz(3)
                real :: mass
                character(len=2) :: symbol
        end type Atom
end module read_atom
program main
        use read_atom
        implicit none
        type(Atom),allocatable :: molecule(:)
        integer :: i,n
        real*8 :: numerador(3),center_mass(3)
        real*8 :: denominador
        open(unit=13,file='h20.xyz',status='old',action='read')
        read(13,*) n
        read(13,*)
        write(*,*) n
        allocate(molecule(n))
        do i=1,n
                read(13,*) molecule(i)%symbol,molecule(i)%xyz
                select case(molecule(i)%symbol)
                case('O')
                        molecule(i)%mass=15.99
                case('H')
                        molecule(i)%mass=1.008
                end select
        end do
        close(unit=13)
        numerador = 0.0d0
        denominador=0.0d0
        do i=1,n
                numerador=numerador+molecule(i)%mass*molecule(i)%xyz
                denominador = denominador + molecule(i)%mass
        end do

        center_mass=numerador/denominador
        write(*,*) 'The center of mass is: ', center_mass
       deallocate(molecule)
end program main
