interface itf #(parameter int W = 99) (); logic [W-1:0] a; endinterface
module dut (); for (genvar W = 0; W < 2; W++) begin : g itf u (); end endmodule
