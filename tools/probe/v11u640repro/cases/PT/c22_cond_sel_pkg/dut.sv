package pk; parameter int X = 4; endpackage
interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int N = 5, parameter int M = 6, parameter int A = 1 ? pk::X : 2) (itf.m p); endmodule
module dut (); itf #(8) arr[2] (); leaf u (.p(arr[0])); endmodule
