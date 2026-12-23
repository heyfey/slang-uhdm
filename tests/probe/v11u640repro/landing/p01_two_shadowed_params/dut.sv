interface itf #(parameter int A = 16, parameter int B = 4) (); logic [A-1:0] a; logic [B-1:0] b; modport m (input a, input b); endinterface
module leaf #(parameter int A = 5, parameter int B = 7) (itf.m p); endmodule
module dut (); itf #(8, 2) arr[2] (); leaf u (.p(arr[0])); endmodule
