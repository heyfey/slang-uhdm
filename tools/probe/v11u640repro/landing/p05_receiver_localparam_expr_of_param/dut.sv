interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int N = 3) (itf.m p); localparam int A = N + 2; endmodule
module dut (); itf #(8) x (); leaf u (.p(x)); endmodule
