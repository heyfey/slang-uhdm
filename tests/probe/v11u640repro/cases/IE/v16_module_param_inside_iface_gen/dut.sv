interface itf #(parameter int W = 99) (); if (1) begin : g logic [W-1:0] b; end endinterface
module dut #(parameter int W = 8) (); itf #(3) u (); endmodule
