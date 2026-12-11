using System.Diagnostics;
using System.Runtime.InteropServices;

const double Epsilon = 1e-9;

var runner = new TestRunner();

// basic operations
runner.Test("r_add adds two doubles", () =>
{
    double actual = MathBase.r_add(1.25, 3.24, out short status);
    Assert.Equal(0, status);
    Assert.Near(4.49, actual, Epsilon);
});

runner.Test("r_sub subtracts two doubles", () =>
{
    double actual = MathBase.r_sub(2.0, 2.0, out short status);
    Assert.Equal(0, status);
    Assert.Near(0.0, actual, Epsilon);
});

runner.Test("r_mul multiplies two doubles", () =>
{
    double actual = MathBase.r_mul(5.1, 10.0, out short status);
    Assert.Equal(0, status);
    Assert.Near(51.0, actual, Epsilon);
});

runner.Test("r_div divides non-zero values", () =>
{
    double actual = MathBase.r_div(7.5, 2.5, out short status);
    Assert.Equal(0, status);
    Assert.Near(3.0, actual, Epsilon);
});

runner.Test("r_div returns non-zero status on division by zero", () =>
{
    _ = MathBase.r_div(10.1, 0.0, out short status);
    Assert.NotEqual(0, status);
});

runner.Test("i_mod and i_modulo handle negative divisor", () =>
{
    int modVal = MathBase.i_mod(17, -5, out short modStatus);
    int moduloVal = MathBase.i_modulo(17, -5, out short moduloStatus);

    Assert.Equal(0, modStatus);
    Assert.Equal(0, moduloStatus);
    Assert.Equal(2, modVal);
    Assert.Equal(-3, moduloVal);
});

// 1D array
runner.Test("r_arr_1d_sum_nobase sums 1D array", () =>
{
    double[] input = [1.1, 2.2, 3.0, 4.0, 1251236.1251];
    double actual = MathBase.r_arr_1d_sum_nobase(input, input.Length, out short status);

    Assert.Equal(0, status);
    Assert.Near(1251246.4251, actual, 1e-6);
});

runner.Test("r_arr_1d_abs computes elementwise absolute values", () =>
{
    double[] input = [4.0, -4.0];
    double[] output = new double[input.Length];

    MathBase.r_arr_1d_abs(input, input.Length, output, out short status);

    Assert.Equal(0, status);
    Assert.Near(4.0, output[0], Epsilon);
    Assert.Near(4.0, output[1], Epsilon);
});

// assembly calls
runner.Test("get_rdrand succeeds and returns a value", () =>
{
    bool ok = MathBase.get_rdrand(out ulong val);
    Assert.True(ok);
    _ = val;
});

// 2D array
runner.Test("ToFortranArray and FromFortranArray round-trip column-major layout", () =>
{
    double[,] matrix =
    {
        { 1.0, 2.0, 3.0 },
        { 4.0, 5.5, 6.67 }
    };

    double[] flat = MatrixLayout.ToFortan2D(matrix);
    double[] testFlat = [1.0, 4.0, 2.0, 5.5, 3.0, 6.67];
    Assert.DoubleArrayEqual(testFlat, flat);

    double[,] restored = MatrixLayout.FromFortran2D(flat, 2, 3);
    Assert.Equal(2, restored.GetLength(0));
    Assert.Equal(3, restored.GetLength(1));
    Assert.Near(6.67, restored[1, 2], Epsilon);
});

runner.Test("r_arr_2d_sub_cols subtracts rows per column", () =>
{
    double[,] matrix =
    {
        { 10.0, 20.0, 30.0 },
        { 3.0,  5.0,  8.0 }
    };

    double[] flat = MatrixLayout.ToFortan2D(matrix);
    double[] colResults = new double[3];

    MathBase.r_arr_2d_sub_cols(flat, 2, 3, colResults, out short status);

    Assert.Equal(0, status);
    Assert.Near(7.0, colResults[0], Epsilon);
    Assert.Near(15.0, colResults[1], Epsilon);
    Assert.Near(22.0, colResults[2], Epsilon);
});

int exitCode = runner.Summary();
return exitCode;

/// <summary>
/// Simple test runner class
/// </summary>
sealed class TestRunner
{
    private int _passed;
    private int _failed;

    public void Test(string name, Action action)
    {
        try
        {
            action();
            _passed++;
            Console.ForegroundColor = ConsoleColor.Green;
            Console.WriteLine($"[PASS] {name}");
        }
        catch (Exception ex)
        {
            _failed++;
            Console.ForegroundColor = ConsoleColor.Red;
            Console.WriteLine($"[FAIL] {name}");
            Console.WriteLine($"       {ex.GetType().Name}: {ex.Message}");
        }
        finally
        {
            Console.ResetColor();
        }
    }

    public int Summary()
    {
        Console.WriteLine();
        Console.WriteLine($"Total: {_passed + _failed}, Passed: {_passed}, Failed: {_failed}");
        return _failed == 0 ? 0 : 1;
    }
}

static class Assert
{
    public static void True(bool condition, string? message = null)
    {
        if (!condition)
            throw new AssertionException(message ?? "Expected condition to be true.");
    }

    public static void Equal<T>(T expected, T actual) where T : notnull
    {
        if (!EqualityComparer<T>.Default.Equals(expected, actual))
            throw new AssertionException($"Expected <{expected}> but got <{actual}>.");
    }

    public static void Equal(double[] expected, double[] actual, double tolerance = 1e-9)
    {
        Equal(expected.Length, actual.Length);
        for (int i = 0; i < expected.Length; i++)
        {
            if (Math.Abs(expected[i] - actual[i]) > tolerance)
                throw new AssertionException(
                    $"Mismatch at index {i}: expected <{expected[i]}>, got <{actual[i]}>.");
        }
    }
    public static void DoubleArrayEqual(double[] expected, double[] actual, double tolerance = 1e-9)
    {
        if (expected.Length != actual.Length)
        {
            throw new AssertionException(
                $"Array length mismatch: expected {expected.Length}, got {actual.Length}.");
        }

        for (int i = 0; i < expected.Length; i++)
        {
            double diff = Math.Abs(expected[i] - actual[i]);
            if (double.IsNaN(diff) || diff > tolerance)
            {
                throw new AssertionException(
                    $"Mismatch at index [{i}]: expected <{expected[i]}> (+/- {tolerance}) but got <{actual[i]}>.");
            }
        }
    }
    public static void NotEqual<T>(T unexpected, T actual) where T : notnull
    {
        if (EqualityComparer<T>.Default.Equals(unexpected, actual))
            throw new AssertionException($"Expected value other than <{unexpected}>.");
    }

    public static void Near(double expected, double actual, double tolerance)
    {
        double diff = Math.Abs(expected - actual);
        if (double.IsNaN(diff) || diff > tolerance)
            throw new AssertionException(
                $"Expected <{expected}> (+/- {tolerance}) but got <{actual}> (diff={diff}).");
    }
}

sealed class AssertionException(string message) : Exception(message);


/// <summary>
/// Fotran array-style converter class
/// </summary>
static class MatrixLayout
{
    public static T[] ToFortan2D<T>(T[,] array)
    {
        ArgumentNullException.ThrowIfNull(array);
        int rows = array.GetLength(0);
        int cols = array.GetLength(1);
        T[] result = new T[rows * cols];

        for (int j = 0; j < cols; j++)
        {
            for (int i = 0; i < rows; i++)
            {
                result[i + j * rows] = array[i, j];
            }
        }

        return result;
    }

    public static T[,] FromFortran2D<T>(T[] array, int rows, int cols)
    {
        ArgumentNullException.ThrowIfNull(array);
        if (array.Length != rows * cols)
            throw new ArgumentException("Array dimensions do not match.");

        T[,] result = new T[rows, cols];
        for (int j = 0; j < cols; j++)
        {
            for (int i = 0; i < rows; i++)
            {
                result[i, j] = array[i + j * rows];
            }
        }

        return result;
    }
}

static class MathBase
{
    private const string DllName = "MathBase.dll";

    [DllImport(DllName, EntryPoint = "r_add", CallingConvention = CallingConvention.Cdecl)]
    public static extern double r_add(double a, double b, out short status);

    [DllImport(DllName, EntryPoint = "i_add", CallingConvention = CallingConvention.Cdecl)]
    public static extern int i_add(int a, int b, out short status);

    [DllImport(DllName, EntryPoint = "r_sub", CallingConvention = CallingConvention.Cdecl)]
    public static extern double r_sub(double a, double b, out short status);

    [DllImport(DllName, EntryPoint = "r_mul", CallingConvention = CallingConvention.Cdecl)]
    public static extern double r_mul(double a, double b, out short status);

    [DllImport(DllName, EntryPoint = "r_div", CallingConvention = CallingConvention.Cdecl)]
    public static extern double r_div(double a, double b, out short status);

    [DllImport(DllName, EntryPoint = "i_mod", CallingConvention = CallingConvention.Cdecl)]
    public static extern int i_mod(int a, int b, out short status);

    [DllImport(DllName, EntryPoint = "i_modulo", CallingConvention = CallingConvention.Cdecl)]
    public static extern int i_modulo(int a, int b, out short status);

    [DllImport(DllName, EntryPoint = "r_arr_1d_sum_nobase", CallingConvention = CallingConvention.Cdecl)]
    public static extern double r_arr_1d_sum_nobase([In] double[] array, int n, out short status);

    [DllImport(DllName, EntryPoint = "r_arr_1d_abs", CallingConvention = CallingConvention.Cdecl)]
    public static extern void r_arr_1d_abs([In] double[] array, int n, [Out] double[] res, out short status);

    [DllImport(DllName, EntryPoint = "r_arr_2d_sub_cols", CallingConvention = CallingConvention.Cdecl)]
    public static extern void r_arr_2d_sub_cols([In] double[] arr, int a, int b, [Out] double[] res, out short status);

    [DllImport(DllName, EntryPoint = "get_rdrand", CallingConvention = CallingConvention.Cdecl)]
    public static extern bool get_rdrand(out ulong val);
}