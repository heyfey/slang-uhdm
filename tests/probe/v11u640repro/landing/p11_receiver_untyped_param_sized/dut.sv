interface itf #(parameter A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter A = 8'd5) (itf.m p); endmodule
module dut (); itf #(8) x (); leaf u (.p(x)); endmodule
