interface itf #(parameter int A = 16, parameter int B = 32) (); logic [A-1:0] a; logic [B-1:0] b; modport m (input a, b); endinterface
module leaf #(parameter int B = 7, parameter int A = 5) (itf.m p); endmodule
module dut (); itf #(8, 9) arr[2] (); leaf u (.p(arr[0])); endmodule
