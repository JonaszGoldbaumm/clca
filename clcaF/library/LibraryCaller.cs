using clacF;
using System;
using System.Collections.Generic;
using System.Net.NetworkInformation;
using System.Runtime.InteropServices;
using System.Text;

namespace library
{
    internal static class UhOh
    {
        internal static void CrashWithNoSurvivorsFromDll(Form self, Exception ex)
        {
            string msg = ex is DllNotFoundException
                ? $"Core library missing:\n{ex.Message}"
                : $"Core library possibly broken:\n{ex.Message}";
            MessageBox.Show(
                self,
                msg,
                "Fatal Library Error",
                MessageBoxButtons.OK,
                MessageBoxIcon.Error);
            Environment.Exit(1);
        }
    }

    internal static class Methods
    {
        internal static double[] ToFotran2DArray(double[,] arr)
        {
            ArgumentNullException.ThrowIfNull(arr);
            int rows = arr.GetLength(0);
            int cols = arr.GetLength(1);
            var res = new double[rows * cols];

            int idx = 0;
            for (int i = 0; i < cols; i++)
            {
                for (int j = 0; j < rows; j++)
                {
                    res[idx++] = arr[j, i];
                }
            }
            return res;
        }
        public static double[,] FromFortran2DArray(double[] flat, uint rows, uint cols)
        {
            ulong expected = (ulong)(rows * cols);
            if((ulong)flat.Length < expected)
            {
                throw new ArgumentException($"Flat memory of length ({flat.Length}) is smaller than expected size of an array!", nameof(flat));
            }
            var res = new double[rows, cols];

            int idx = 0;
            for (int i = 0; i < cols; i++)
            {
                for (int j = 0; j < rows; j++)
                {
                    res[j, i] = flat[idx++];
                }
            }
            return res;
        }
    }

    internal abstract class LibraryCaller;
    internal class AssemblyCaller : LibraryCaller
    {
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "get_rdrand",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern bool GetRandom(out ulong res);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "get_rdseed",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern bool GetSeed(out ulong res);
    }
    internal class ScalarCaller : LibraryCaller
    {
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_add",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Add(double a, double b, out short exitcode);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_sub",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Sub(double a, double b, out short exitcode); 
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_mul",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Mul(double a, double b, out short exitcode); 
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_div",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Div(double a, double b, out short exitcode); 
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_mod",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Mod(double a, double b, out short exitcode); 
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_modulo",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Modulo(double a, double b, out short exitcode); 
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_sqrt",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Sqrt(double a, out short exitcode);
    }
    internal class Array1DCaller : LibraryCaller
    {
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_sum_nobase",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double SumNoBase([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_sub_nobase",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double SubNoBase([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_mul_nobase",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double MulNoBase([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_div_nobase",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double DivNoBase([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_abs",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void Abs([In] double[] array, int n, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_antiabs",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void AntiAbs([In] double[] array, int n, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_min",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Min([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_max",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Max([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_sqrt_sum",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double SqrtOfSum([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_nthroot_sum",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double NthrtofSum([In] double[] array, int n, int root_n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_floor",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void Floor([In] double[] array, int n, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_ceiling",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void Ceiling([In] double[] array, int n, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_mean",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Mean([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_norm2",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern double Norm2([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
                    EntryPoint = "r_arr_1d_var_sample",
                    CallingConvention = CallingConvention.Cdecl)]
        public static extern double VarSample([In] double[] array, int n, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_clamp_max",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void ClampMax([In] double[] array, int n, double clamp, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_1d_clamp_min",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void ClampMin([In] double[] array, int n, double clamp, [Out] double[] res, out short status);
    }
    internal class Array2DCaller : LibraryCaller
    {
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_add_cols",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void SumCols([In] double[] array, int a, int b, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_add_rows",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void SumRows([In] double[] array, int a, int b, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_sub_cols",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void SubCols([In] double[] array, int a, int b, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_sub_rows",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void SubRows([In] double[] array, int a, int b, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_mul_cols",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void MulCols([In] double[] array, int a, int b, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_mul_rows",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void MulRows([In] double[] array, int a, int b, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_div_cols",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void DivCols([In] double[] array, int a, int b, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_div_rows",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void DivRows([In] double[] array, int a, int b, [Out] double[] res, out short status);
        [DllImport($"{Constants.CalculatorDllName}",
    EntryPoint = "r_arr_2d_floor",
    CallingConvention = CallingConvention.Cdecl)]
        public static extern void Floor([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_ceiling",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void Ceiling([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_mean_cols",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void MeanCols([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_mean_rows",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void MeanRows([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_min_rows",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void MinRows([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_min_cols",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void MinCols([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_max_rows",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void MaxRows([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_max_cols",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void MaxCols([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_sqrt_sum_rows",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void SqrtSumRows([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_sqrt_sum_cols",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void SqrtSumCols([In] double[] array, int a, int b, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_nthroot_sum_rows",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void NthRootSumRows([In] double[] array, int a, int b, int rootN, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_nthroot_sum_cols",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void NthRootSumCols([In] double[] array, int a, int b, int rootN, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_clamp_max",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void ClampMax([In] double[] array, int a, int b, double maxVal, [Out] double[] res, out short status);

        [DllImport($"{Constants.CalculatorDllName}",
            EntryPoint = "r_arr_2d_clamp_min",
            CallingConvention = CallingConvention.Cdecl)]
        public static extern void ClampMin([In] double[] array, int a, int b, double minVal, [Out] double[] res, out short status);
    }
}
