//using System;
//using System.Collections.Generic;
//using System.Text;

//namespace clacF.controllers
//{
//    internal class TwoDimensionController : ADimensionController<Operation2DTag>
//    {
//        private static new readonly IReadOnlyList<OperationR> ops = [
//            new("Add up columns", Operation2DTag.Add_cols, 1),
//            new("Add up rows", Operation2DTag.Add_rows, 1),
//            new("Subtract in columns", Operation2DTag.Sub_cols, 1),
//            new("Subtract in rows", Operation2DTag.Sub_rows, 1),
//            new("Multiply in columns", Operation2DTag.Mul_cols, 1),
//            new("Multiply in rows", Operation2DTag.Mul_rows, 1),
//            new("Divide in columns", Operation2DTag.Div_cols, 1),
//            new("Divide in rows", Operation2DTag.Div_rows, 1)
//            ];
//        public override string DimensionName => "2D Array";

//        public override void Initialize()
//        {
//            throw new NotImplementedException();
//        }

//        public override void RefreshAvailability()
//        {
//            throw new NotImplementedException();
//        }

//        public override bool TryExecute(out string? error)
//        {
//            throw new NotImplementedException();
//        }

//        public override void UpdateInputSlotsForSelectedOperation()
//        {
//            throw new NotImplementedException();
//        }

//        protected override void OnFirstInputKeyPress(object? sender, KeyPressEventArgs e)
//        {
//            throw new NotImplementedException();
//        }

//        protected override void PopulateOperationsList()
//        {
//            throw new NotImplementedException();
//        }
//    }
//}
