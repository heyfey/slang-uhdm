package pk; parameter int W = 8; endpackage
interface itf #(parameter int W = 99, parameter int Z = 97) (); logic [W-1:0] a; logic [Z-1:0] z; endinterface
module dut (); import pk::*; itf #(5) u (); endmodule
