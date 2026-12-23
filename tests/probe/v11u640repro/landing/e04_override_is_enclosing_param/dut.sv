interface itf #(parameter int W = 99) (); logic [W-1:0] a; endinterface
module dut #(parameter int W = 8) (); itf #(.W(W)) u (); endmodule
