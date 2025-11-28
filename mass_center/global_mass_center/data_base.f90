module database
        implicit none

        type :: Atom
                real :: mass
                real :: xyz(3)
                character(len=2) :: symbol
        end type Atom

        contains
                function atomic_mass(sym) result(m)
                        character(len=*),intent(in) :: sym
                        real :: m
                        select case (TRIM(sym))
                        case ('H')
                                m=1.008
                        case ('C')
                                m = 12.011
                        case ('N')
                                m=14.007
                        case ('O')
                                m=15.999
                        case ('F')
                                m=18.998
                        case ('P')
                                m=30.974
                        case ('S')
                                m=32.065
                        case ('Cl')
                                m=35.45
                        case default
                                m=0.0
                                write(*,*) 'Element', sym, 'not foun in database'
                        end select
                end function atomic_mass        
end module database
