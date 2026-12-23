interface itf #(parameter int A = 16, parameter type T = logic) (); T a; logic [A-1:0] b; modport m (input a, b); endinterface
module leaf #(parameter int A = 2 + 3) (itf.m p); endmodule
module dut (); itf #(8, logic [3:0]) arr[2] (); leaf u (.p(arr[0])); endmodule
