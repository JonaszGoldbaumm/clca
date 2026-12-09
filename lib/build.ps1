$p = $PWD
cd $Script:PSScriptRoot
$srcF = $(gci . -Filter "*.f90")
echo "Found $($srcF.Length) library fortran sources:"
foreach ($file in $srcF) {
    echo ">>$($file.BaseName)"
}
gfortran -c @srcF
$srcC = $(gci . -Filter "*.c")
echo "Found $($srcC.Length) library C sources:"
foreach ($file in $srcC){
    echo ">>$($file.BaseName)"
}
cl -c @srcC
gfortran -shared -o MathBase.dll @srcF

$objF = (gci . -Filter "*.o")
$objC = (gci . -Filter "*.obj")
echo $objF
echo $objC
gfortran -shared -o MathBase.dll @objF @objC
if (!($LastExitCode -eq 0)) {
    echo "Compilation failed with exitcode: $LastExitCode"
    return -1
}
ri *.mod
cd $p