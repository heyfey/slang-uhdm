interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 5) (itf.m p); endmodule
module dut (); itf #(8) arr[2] (); leaf #(9) u (.p(arr[0])); leaf #(10) v (.p(arr[1])); endmodule
