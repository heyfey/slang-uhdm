interface itf #(parameter int W = 99, parameter int Z = 97) (); logic [W-1:0] a; logic [Z-1:0] z; endinterface
module dut #(parameter int W = 8) (); if (1) begin : g itf #(5, 6) u (); end endmodule
