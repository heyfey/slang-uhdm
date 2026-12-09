interface itf #(parameter int W = 99) (); logic [W-1:0] a; endinterface
module dut (); localparam int W = 8; itf #(5) u (); endmodule
