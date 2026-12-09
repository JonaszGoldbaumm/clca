module MathBase
    use iso_c_binding
    implicit none
    
contains

    function r_add(a, b, status) result(res) bind(C)
        REAL(c_double), value :: a, b
        integer(c_short), intent(out) :: status
        REAL(c_double) :: res
     
        res = a + b     
        status = 0   
    end function r_add


    function i_add(a, b, status) result(res) bind(C)
        INTEGER(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        integer(c_int) :: res
    
        res = a + b
        status = 0
    end function i_add


    function r_sub(a, b, status) result(res) bind(C)
        real(c_double), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double) :: res
    
        res = a - b
        status = 0
    end function r_sub


    function i_sub(a, b, status) result(res) bind(C)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        integer(c_int) :: res
    
        res = a - b
        status = 0
    end function i_sub


    function r_mul(a, b, status) result(res) bind(C)
        real(c_double), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double) :: res
    
        res = a * b
        status = 0
    end function r_mul


    function i_mul(a, b, status) result(res) bind(C)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        integer(c_int) :: res
    
        res = a * b
        status = 0
    end function i_mul


    function r_div(a, b, status) result(res) bind(C)
        real(c_double), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double) :: res
        if ( b == 0 ) then
            res = 0
            status = -1
            return
        end if
        res = a / b
        status = 0
    end function r_div


    function i_div(a, b, status) result(res) bind(C)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        integer(c_int) :: res
        if ( b == 0.0 ) then
            res = 0
            status = -1
            return
        end if

        res = a / b
        status = 0
    end function i_div

    function r_mod(a, b, status) result(res) bind(C)
        real(c_double), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double) :: res
    
        res = mod(a, b)
        status = 0
    end function 

    function i_mod(a, b, status) result(res) bind(C)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        integer(c_int) :: res
    
        res = mod(a, b)
        status = 0
    end function i_mod

    function r_modulo(a, b, status) result(res) bind(C)
        real(c_double), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double) :: res
    
        res = modulo(a, b)
        status = 0
    end function r_modulo

    function i_modulo(a, b, status) result(res) bind(C)
        integer(c_int), value :: a, b
        integer(c_short), intent(out) :: status
        integer(c_int) :: res
    
        res = modulo(a, b)
        status = 0
    end function i_modulo

    function r_sqrt(a, status) result(res) bind(C)
        real(c_double), value :: a 
        integer(c_short), intent(out) :: status
        real(c_double) :: res
        
        if ( a < 0 ) then
            res = -1
            status = -1
            return
        end if
        res = sqrt(a)
        status = 0
    end function r_sqrt

    function r_nthroot(a, b, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_int), value :: b
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        if(a < 0.0_c_double .and. mod(b, 2) == 0) then
            res = 0.0_c_double
            status = -1
            return
        end if
        if (b == 0 .or. (a == 0.0_c_double .and. b < 0)) then
            res = 0.0_c_double
            status = -1
            return
        end if
        if(a < 0.0_c_double) then
            res = -((-a) ** (1.0_c_double / real(b, c_double)))
        else
            res = a ** (1.0_c_double / real(b, c_double))
        end if
        status = 0
    end function r_nthroot

    function r_ln(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short) :: status
        real(c_double) :: res
    
        if(a <= 0.0_c_double) then
            res = 0.0_c_double
            status = -1
            return 
        end if

        res = log(a)
        status = 0
    end function r_ln

    function r_logx(a, b, status) result(res) bind(C)
        real(c_double), value :: a, b
        integer(c_short), intent(out) :: status
        real(c_double) :: res
    
        if(a <= 0.0_c_double .or. b <= 0.0_c_double .or. b == 1.0_c_double) then
            res = 0.0_c_double
            status = -1
            return
        else if(b == 10) then
            res = log10(a)
            status = 0
            return
        end if
        res = log(a)/log(b)
        status = 0
    end function r_logx
    
    function r_abs(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res
    
        res = abs(a)
        status = 0
    end function r_abs

    function r_ceiling(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        integer(c_int) :: res
    
        res = ceiling(a)
        status = 0
    end function r_ceiling

    function r_floor(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        integer(c_int) :: res
    
        res = floor(a)
        status = 0
    end function r_floor

    function r_rpr(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res
    
        if(a == 0.0_c_double) then
            res = 0.0_c_double
            status = -1
            return
        end if
        res = 1/a
        status = 0
    end function r_rpr

    function r_sgn(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        logical(c_bool) :: res
    
        if(a == 0.0_c_double) then
            res = .FALSE.
            status = -1
            return
        else if (a > 0.0_c_double) then
            res = .TRUE.
            status = 0
            return
        else 
            res = .false.
            status = 0
            return
        end if
    end function r_sgn

    function r_sqr(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = a ** 2
        status = 0
    end function r_sqr

    function r_qbe(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = a ** 3
        status = 0
    end function r_qbe

    function r_exp(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = exp(a)
        status = 0
    end function r_exp

    function r_sin(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = sin(a)
        status = 0
    end function r_sin

    function r_cos(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = cos(a)
        status = 0
    end function r_cos

    function r_tan(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = tan(a)
        status = 0
    end function r_tan

    function r_arcsin(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = asin(a)
        status = 0
    end function r_arcsin

    function r_arccos(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = acos(a)
        status = 0
    end function r_arccos

    function r_arctan(a, status) result(res) bind(C)
        real(c_double), value :: a
        integer(c_short), intent(out) :: status
        real(c_double) :: res

        res = atan(a)
        status = 0
    end function r_arctan
end module MathBase