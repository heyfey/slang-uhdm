interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf (itf.m p); parameter int N = 4; localparam int A = N + 1; endmodule
module dut (); itf #(8) arr[2] (); leaf u (.p(arr[0])); endmodule
