interface itf #(parameter int W = 99) (); logic [W-1:0] a; modport m (input a); endinterface
module leaf (itf.m p); endmodule
module dut #(parameter int W = 8) (); itf #(5) u (); leaf l (.p(u)); endmodule
