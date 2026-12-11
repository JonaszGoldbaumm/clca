module MathArray
    use iso_c_binding
    implicit none
contains
! 1D functions

    function r_arr_1d_sum_nobase(arr, n, status) result(res) bind(C)
        integer(c_int), value :: n
        real(c_double), intent(in) :: arr(*)
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = sum(arr(1:n))
        status = 0
    
    end function r_arr_1d_sum_nobase


    function r_arr_1d_sub_nobase(arr, n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double) :: res
        integer :: i

        res = arr(1)
        do i = 2, n
            res = res - arr(i)
        end do
        status = 0
        
    end function r_arr_1d_sub_nobase


    function r_arr_1d_mul_nobase(arr, n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = product(arr(1:n))
        status = 0
        
    end function r_arr_1d_mul_nobase


    function r_arr_1d_div_nobase(arr, n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double) :: res
        integer :: i
    
        res = arr(1)
        do i = 2, n
            if ( arr(i) == 0 ) then
                res = 0
                status = -1
                return
            end if
            res = res / arr(i)
        end do
        status = 0
    end function r_arr_1d_div_nobase


    subroutine r_arr_1d_abs(arr, n, res, status) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(n)
        
        integer :: i

        do i = 1, n
            res(i) = abs(arr(i))
        end do
        status = 0
        
    end subroutine r_arr_1d_abs


    subroutine r_arr_1d_antiabs(arr, n, res, status) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(n)
        
        integer :: i

        do i = 1, n
            res(i) = -abs(arr(i))
        end do
        status = 0
        
    end subroutine r_arr_1d_antiabs


    function r_arr_1d_min(arr, n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = minval(arr(1:n))
        status = 0
        
    end function r_arr_1d_min


    function r_arr_1d_max(arr, n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = maxval(arr(1:n))
        status = 0
    end function r_arr_1d_max


    function r_arr_1d_sqrt_sum(arr, n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double) :: res, s

        s = sum(arr(1:n))
        if (s < 0.0_c_double) then
            res = 0.0_c_double
            status = -1
            return
        end if

        res = sqrt(s)
        status = 0
    end function r_arr_1d_sqrt_sum


    function r_arr_1d_nthroot_sum(arr, n, root_n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_int), value :: root_n
        integer(c_short), intent(out) :: status
        real(c_double) :: res, s

        s = sum(arr(1:n))
        if (s < 0.0_c_double .and. mod(root_n, 2) == 0) then
            res = 0.0_c_double
            status = -1
            return
        end if

        if (s < 0.0_c_double) then
            res = -((-s) ** (1.0_c_double / real(root_n, c_double)))
        else
            res = s ** (1.0_c_double / real(root_n, c_double))
        end if
        status = 0
    end function r_arr_1d_nthroot_sum


    subroutine r_arr_1d_unique(arr, n, res, n_unique, status) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        real(c_double), intent(out) :: res(n)
        integer(c_int), intent(out) :: n_unique
        integer(c_short), intent(out) :: status

        integer :: i, j
        logical :: is_dup

        n_unique = 0
        if (n <= 0) then
            status = -1
            return
        end if

        do i = 1, n
            is_dup = .false.
            do j = 1, n_unique
                if (arr(i) == res(j)) then
                    is_dup = .true.
                    exit
                end if
            end do
            if (.not. is_dup) then
                n_unique = n_unique + 1
                res(n_unique) = arr(i)
            end if
        end do

        status = 0
    end subroutine r_arr_1d_unique


    subroutine r_arr_1d_floor(arr, n, res, status) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        real(c_double), intent(out) :: res(n)
        integer(c_short), intent(out) :: status
        integer :: i

        do i = 1, n
            res(i) = floor(arr(i))
        end do
        status = 0
    end subroutine r_arr_1d_floor


    subroutine r_arr_1d_ceiling(arr, n, res, status) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        real(c_double), intent(out) :: res(n)
        integer(c_short), intent(out) :: status
        integer :: i

        do i = 1, n
            res(i) = ceiling(arr(i))
        end do
        status = 0
    end subroutine r_arr_1d_ceiling

    function r_arr_1d_mean(arr, n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = sum(arr(1:n)) / real(n, c_double)
        status = 0
    end function r_arr_1d_mean

    function r_arr_1d_norm2(arr, n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double) :: res
        integer :: i

        res = 0.0_c_double
        do i = 1, n
            res = hypot(res, arr(i))
        end do
        status = 0
    end function r_arr_1d_norm2

    function r_arr_1d_var_sample(arr, n, status) result(res) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        integer(c_short), intent(out) :: status
        real(c_double) :: res, mean_val, diff
        integer :: i

        mean_val = sum(arr(1:n)) / real(n, c_double)
        res = 0.0_c_double
        do i = 1, n
            diff = arr(i) - mean_val
            res = res + diff * diff
        end do
        res = res / real(n - 1, c_double)
        status = 0
    end function r_arr_1d_var_sample

    subroutine r_arr_1d_clamp_max(arr, n, max_val, res, status) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        real(c_double), value :: max_val
        real(c_double), intent(out) :: res(*)
        integer(c_short), intent(out) :: status
        integer :: i

        do i = 1, n
            res(i) = min(arr(i), max_val)
        end do
        status = 0
    end subroutine r_arr_1d_clamp_max

    subroutine r_arr_1d_clamp_min(arr, n, max_val, res, status) bind(C)
        real(c_double), intent(in) :: arr(*)
        integer(c_int), value :: n
        real(c_double), value :: max_val
        real(c_double), intent(out) :: res(*)
        integer(c_short), intent(out) :: status
        integer :: i

        do i = 1, n
            res(i) = max(arr(i), max_val)
        end do
        status = 0
    end subroutine r_arr_1d_clamp_min

! 2D procedures

    subroutine r_arr_2d_add_cols(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(b)

        integer :: i

        do i = 1, b
            res(i) = sum(arr(1:a, i))
        end do
        status = 0

    end subroutine r_arr_2d_add_cols


    subroutine r_arr_2d_sub_cols(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(b)

        integer :: i, j

        do j = 1, b
            res(j) = arr(1, j)

            do i = 2, a
                res(j) = res(j) - arr(i, j)
            end do
        end do
        status = 0

    end subroutine r_arr_2d_sub_cols


    subroutine r_arr_2d_mul_cols(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(b)
    
        integer :: j

        do j = 1, b
            res(j) = arr(1, j)
            res(j) = res(j) * product(arr(2:a, j))
        end do
        status = 0
    end subroutine r_arr_2d_mul_cols


    subroutine r_arr_2d_div_cols(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(b)
    
        integer :: i, j

        do j = 1, b
            res(j) = arr(1, j)

            do i = 2, a
                if ( arr(i, j) == 0.0 ) then
                    status = -1
                    return
                end if
                res(j) = res(j) / arr(i, j)
            end do
        end do
        status = 0

    end subroutine r_arr_2d_div_cols


    subroutine r_arr_2d_add_rows(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)

        integer :: i

        do i = 1, a
            res(i) = sum(arr(i, 1:b))
        end do
        status = 0

    end subroutine r_arr_2d_add_rows


    subroutine r_arr_2d_sub_rows(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)

        integer :: i, j

        do i = 1, a
            res(i) = arr(i, 1)

            do j = 2, b
                res(i) = res(i) - arr(i, j)
            end do
        end do
        status = 0

    end subroutine r_arr_2d_sub_rows


    subroutine r_arr_2d_mul_rows(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)
    
        integer :: i

        do i = 1, a
            res(i) = product(arr(i, 1:b))
        end do
        status = 0

    end subroutine r_arr_2d_mul_rows

    subroutine r_arr_2d_div_rows(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)
    
        integer :: i, j

        do i = 1, a
            res(i) = arr(i, 1)

            do j = 2, b
                if ( arr(i, j) == 0.0 ) then
                    status = -1
                    return
                end if
                res(i) = res(i) / arr(i, j)
            end do
        end do
        status = 0

    end subroutine r_arr_2d_div_rows
    
    subroutine r_arr_2d_floor(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a, b)

        integer :: i, j
        do i = 1, a
            do j = 1, b
                res(i, j) = floor(arr(i, j))
            end do
        end do
        status = 0
    end subroutine r_arr_2d_floor

    subroutine r_arr_2d_ceiling(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a, b)

        integer :: i, j
        do i = 1, a
            do j = 1, b
                res(i, j) = ceiling(arr(i, j))
            end do
        end do
        status = 0
    end subroutine r_arr_2d_ceiling

    subroutine r_arr_2d_mean_cols(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)
    
        integer :: i
        do i = 1, b
            res(i) = sum(arr(1:a, i)) / real(b, c_double)
        end do
        status = 0
    end subroutine r_arr_2d_mean_cols

    subroutine r_arr_2d_mean_rows(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)
    
        integer :: i
        do i = 1, a
            res(i) = sum(arr(i, 1:b)) / real(a, c_double)
        end do
        status = 0
    end subroutine r_arr_2d_mean_rows

    subroutine r_arr_2d_min_rows(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)

        integer :: i
    
        do i = 1, a
            res(i) = minval(arr(i, 1:b))
        end do
        status = 0
    end subroutine r_arr_2d_min_rows

    subroutine r_arr_2d_min_cols(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)

        integer :: i
    
        do i = 1, b
            res(i) = minval(arr(1:a, i))
        end do
        status = 0
    end subroutine r_arr_2d_min_cols
    
    subroutine r_arr_2d_max_rows(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)

        integer :: i
        
        do i = 1, a
            res(i) = maxval(arr(i, 1:b))
        end do
        status = 0
    end subroutine r_arr_2d_max_rows
    
    subroutine r_arr_2d_max_cols(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double), intent(out) :: res(a)

        integer :: i
        
        do i = 1, b
            res(i) = maxval(arr(1:a, i))
        end do
        status = 0
    end subroutine r_arr_2d_max_cols

    subroutine r_arr_2d_sqrt_sum_rows(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        real(c_double), intent(out) :: res(a)
        integer(c_short), intent(out) :: status

        integer :: i
        real(c_double) :: s

        status = 0
        do i = 1, a
            s = sum(arr(i, 1:b))
            if (s < 0.0_c_double) then
                res(i) = 0.0_c_double
                status = -1
                return
            end if
            res(i) = sqrt(s)
        end do
    end subroutine r_arr_2d_sqrt_sum_rows

    subroutine r_arr_2d_sqrt_sum_cols(arr, a, b, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        real(c_double), intent(out) :: res(b)
        integer(c_short), intent(out) :: status

        integer :: j
        real(c_double) :: s

        status = 0
        do j = 1, b
            s = sum(arr(1:a, j))
            if (s < 0.0_c_double) then
                res(j) = 0.0_c_double
                status = -1
                return
            end if
            res(j) = sqrt(s)
        end do
    end subroutine r_arr_2d_sqrt_sum_cols

    subroutine r_arr_2d_nthroot_sum_rows(arr, a, b, root_n, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_int), value :: root_n
        real(c_double), intent(out) :: res(a)
        integer(c_short), intent(out) :: status

        integer :: i
        real(c_double) :: s, exp_val

        status = 0
        exp_val = 1.0_c_double / real(root_n, c_double)

        do i = 1, a
            s = sum(arr(i, 1:b))
            if (s < 0.0_c_double .and. mod(root_n, 2) == 0) then
                res(i) = 0.0_c_double
                status = -1
                return
            end if

            if (s < 0.0_c_double) then
                res(i) = -((-s) ** exp_val)
            else
                res(i) = s ** exp_val
            end if
        end do
    end subroutine r_arr_2d_nthroot_sum_rows

    subroutine r_arr_2d_nthroot_sum_cols(arr, a, b, root_n, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        integer(c_int), value :: root_n
        real(c_double), intent(out) :: res(b)
        integer(c_short), intent(out) :: status

        integer :: j
        real(c_double) :: s, exp_val

        status = 0
        exp_val = 1.0_c_double / real(root_n, c_double)

        do j = 1, b
            s = sum(arr(1:a, j))
            if (s < 0.0_c_double .and. mod(root_n, 2) == 0) then
                res(j) = 0.0_c_double
                status = -1
                return
            end if

            if (s < 0.0_c_double) then
                res(j) = -((-s) ** exp_val)
            else
                res(j) = s ** exp_val
            end if
        end do
    end subroutine r_arr_2d_nthroot_sum_cols

    subroutine r_arr_2d_clamp_max(arr, a, b, max_val, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        real(c_double), value :: max_val
        real(c_double), intent(out) :: res(a, b)
        integer(c_short), intent(out) :: status

        integer :: i, j

        status = 0

        do j = 1, b
            do i = 1, a
                res(i, j) = min(arr(i, j), max_val)
            end do
        end do
    end subroutine r_arr_2d_clamp_max

    subroutine r_arr_2d_clamp_min(arr, a, b, min_val, res, status) bind(C)
        real(c_double), intent(in) :: arr(a, b)
        integer(c_int), value :: a, b
        real(c_double), value :: min_val
        real(c_double), intent(out) :: res(a, b)
        integer(c_short), intent(out) :: status

        integer :: i, j

        status = 0

        do j = 1, b
            do i = 1, a
                res(i, j) = max(arr(i, j), min_val)
            end do
        end do
    end subroutine r_arr_2d_clamp_min
end module MathArray