program test
    implicit none
    integer :: i, j
    real :: a(3, 3)

	i = 5
	
	call sub_a(i, j)
	
    write(*, *) "Value of i: ", j

end program test

