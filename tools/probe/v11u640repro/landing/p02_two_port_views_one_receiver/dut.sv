interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 5) (itf.m p, itf.m q); endmodule
module dut (); itf #(8) x (); itf #(12) y (); leaf u (.p(x), .q(y)); endmodule
