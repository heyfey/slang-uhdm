interface itf #(parameter logic [3:0] W = 9) (); logic [W-1:0] a; endinterface
module dut #(parameter int W = 8) (); itf u (); endmodule
