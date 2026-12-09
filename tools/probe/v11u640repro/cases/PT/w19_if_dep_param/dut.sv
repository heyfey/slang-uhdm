interface itf #(parameter int B = 3, parameter int A = B * 4) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 2 + 3) (itf.m p); endmodule
module dut (); itf #(8) arr[2] (); leaf u (.p(arr[0])); endmodule
