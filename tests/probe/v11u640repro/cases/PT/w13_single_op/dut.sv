interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int N = 4, parameter int A = N + 1) (itf.m p); endmodule
module dut (); itf #(8) i0 (); leaf u (.p(i0)); endmodule
