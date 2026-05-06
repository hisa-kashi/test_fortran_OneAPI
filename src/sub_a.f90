subroutine sub_a(i, j)
    implicit none
    integer, intent(in) :: i
    integer, intent(out) :: j
    real :: a(3, 3)

    j = 10 + i

end subroutine sub_a

