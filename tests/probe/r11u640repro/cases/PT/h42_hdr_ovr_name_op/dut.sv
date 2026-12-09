interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 5) (itf.m p); endmodule
module dut #(parameter int Q = 9) (); itf #(8) arr[2] (); leaf #(.A(Q + 1)) u (.p(arr[0])); endmodule
