interface itf #(parameter int W = 99, parameter int Z = 97) (); logic [W-1:0] a; logic [Z-1:0] z; endinterface
module mid #(parameter int W = 8) (); itf #(.W(W)) u (); endmodule
module dut (); mid #(.W(16)) m1 (); mid #(.W(4)) m2 (); endmodule
