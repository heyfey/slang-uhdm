interface itf #(parameter W = 9) (); logic [W-1:0] a; endinterface
module dut #(parameter W = 3) (); itf u (); endmodule
