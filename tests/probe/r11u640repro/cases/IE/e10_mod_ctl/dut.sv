module leaf #(parameter int W = 99) (); logic [W-1:0] a; endmodule
module dut #(parameter int W = 8) (); leaf #(5) u (); endmodule
