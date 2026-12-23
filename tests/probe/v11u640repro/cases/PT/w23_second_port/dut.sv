interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 2 + 3) (input logic c, itf.m p); endmodule
module dut (); logic c; itf #(8) arr[2] (); leaf u (.c(c), .p(arr[0])); endmodule
